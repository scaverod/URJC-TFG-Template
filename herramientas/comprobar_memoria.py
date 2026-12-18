#!/usr/bin/env python3
"""Comprobaciones automáticas de la memoria del TFG.

Uso:
    python3 herramientas/comprobar_memoria.py            # analiza report.tex
    python3 herramientas/comprobar_memoria.py otro.tex   # otro documento principal

Revisa lo que se puede comprobar sin leer el texto:
  1. Figuras, tablas, listados, algoritmos y apéndices que no se referencian
     en el texto (las referencias dentro de las cajas de guía no cuentan).
  2. Figuras y tablas sin etiqueta (\\label) y figuras sin indicar su origen
     («Elaboración propia», «Adaptada de», «Obtenida de», «Fuente»).
  3. Títulos seguidos de otro título sin un párrafo de presentación entre ellos.
  4. Expresiones en primera persona del singular.
  5. Marcas pendientes (\\pendiente, TODO, TBD, XXX).

No sustituye a una revisión humana ni a la del tutor: es una lista de avisos.
Sigue todos los \\input del documento principal, incluidas las dos líneas de
TFG de la plantilla; borra los capítulos que no uses para evitar avisos falsos.
"""
import re
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
CAJAS = ["guia", "ejemplo", "consejo", "cuidado", "normativa",
         "investigacion", "iagen", "datos"]
TIPOS = {"fig": "Figura", "tab": "Tabla", "lst": "Listado",
         "alg": "Algoritmo", "ap": "Apéndice"}
TITULO = re.compile(r"\\(chapter|section|subsection|subsubsection)\*?\{")


def sin_comentarios(linea):
    return re.sub(r"(?<!\\)%.*", "", linea)


def ficheros(principal, vistos=None):
    """Devuelve la lista de ficheros .tex alcanzables con \\input/\\include."""
    vistos = vistos if vistos is not None else []
    ruta = principal if principal.suffix == ".tex" else principal.with_suffix(".tex")
    if not ruta.exists() or ruta in vistos:
        return vistos
    vistos.append(ruta)
    for linea in ruta.read_text(encoding="utf-8").splitlines():
        for m in re.finditer(r"\\(?:input|include)\{([^}]+)\}", sin_comentarios(linea)):
            destino = RAIZ / m.group(1)
            if destino.suffix != ".tex":
                destino = destino.with_suffix(".tex")
            if "figures/" in str(destino):   # diagramas TikZ: no son texto
                continue
            ficheros(destino, vistos)
    return vistos


def quitar_cajas(texto):
    """Sustituye el contenido de las cajas de guía por líneas vacías
    (conserva la numeración de líneas)."""
    for caja in CAJAS:
        patron = re.compile(r"\\begin\{%s\}.*?\\end\{%s\}" % (caja, caja), re.S)
        texto = patron.sub(lambda m: "\n" * m.group(0).count("\n"), texto)
    # listados de código: su contenido no es texto de la memoria
    texto = re.sub(r"\\begin\{lstlisting\}.*?\\end\{lstlisting\}",
                   lambda m: "\n" * m.group(0).count("\n"), texto, flags=re.S)
    return texto


def main():
    principal = RAIZ / (sys.argv[1] if len(sys.argv) > 1 else "report.tex")
    # Los apéndices de guía y los agradecimientos no forman parte del texto
    # que se evalúa (los primeros desaparecen con guia=false)
    rutas = [r for r in ficheros(principal)
             if "appendices/guia" not in r.as_posix() and r.name != "agradecimientos.tex"]
    textos = {}
    for r in rutas:
        bruto = "\n".join(sin_comentarios(l) for l in r.read_text(encoding="utf-8").splitlines())
        textos[r] = quitar_cajas(bruto)

    avisos = []

    def aviso(ruta, n, msg):
        avisos.append(f"{ruta.relative_to(RAIZ)}:{n}: {msg}")

    etiquetas, referencias = {}, set()
    for r, t in textos.items():
        for i, linea in enumerate(t.splitlines(), 1):
            for m in re.finditer(r"\\label\{([^}]+)\}", linea):
                etiquetas.setdefault(m.group(1), (r, i))
            for m in re.finditer(r"\\(?:ref|autoref|cref|Cref|pageref|nameref|hyperref\[)\{?([^}\]]+)", linea):
                for clave in m.group(1).split(","):
                    referencias.add(clave.strip())
            for m in re.finditer(r"label=\{?([a-z]+:[^,}\]]+)", linea):   # lstlisting
                etiquetas.setdefault(m.group(1), (r, i))

    # 1. Elementos sin referenciar
    for clave, (r, n) in sorted(etiquetas.items(), key=lambda x: (str(x[1][0]), x[1][1])):
        tipo = clave.split(":")[0]
        if tipo in TIPOS and clave not in referencias:
            aviso(r, n, f"{TIPOS[tipo]} '{clave}' no se cita en el texto")

    for r, t in textos.items():
        lineas = t.splitlines()
        # 2. Figuras y tablas
        for m in re.finditer(r"\\begin\{(figure|table)\}(.*?)\\end\{\1\}", t, re.S):
            n = t[:m.start()].count("\n") + 1
            cuerpo = m.group(2)
            if "\\label" not in cuerpo:
                aviso(r, n, f"{m.group(1)} sin \\label: no se puede citar")
            if m.group(1) == "figure":
                caps = re.findall(r"\\caption\{(.*)", cuerpo)
                if caps and not re.search(r"Elaboración propia|Adaptad[ao] de|Obtenid[ao] de|Fuente", caps[-1]):
                    aviso(r, n, "figura sin indicar su origen en el pie (Elaboración propia, Adaptada de…)")
        # 3. Títulos seguidos sin párrafo de presentación
        ultimo = None
        for i, linea in enumerate(lineas, 1):
            limpia = linea.strip()
            if TITULO.match(limpia):
                if ultimo is not None:
                    aviso(r, i, f"título sin párrafo de presentación desde la línea {ultimo}")
                ultimo = i
            elif limpia and not re.fullmatch(r"\\label\{[^}]*\}|\\(clearpage|newpage|appendix)", limpia):
                ultimo = None
        # 4. Primera persona del singular
        for i, linea in enumerate(lineas, 1):
            if re.search(r"\b(he|hice|decidí|elegí|implementé|desarrollé|mi|mis|me)\s+\w+", linea) \
                    and not linea.strip().startswith("\\") \
                    and not re.search(r"\bquiero\b|\\fichaHU", linea):   # historias de usuario
                frag = re.search(r"\b(he|hice|decidí|elegí|implementé|desarrollé|mi|mis|me)\s+\w+", linea).group(0)
                aviso(r, i, f"posible primera persona del singular: «{frag}» (usa la forma impersonal)")
        # 5. Pendientes
        for i, linea in enumerate(lineas, 1):
            if re.search(r"\\pendiente|\bTODO\b|\bTBD\b|\bXXX\b", linea):
                aviso(r, i, "marca de contenido pendiente")

    if avisos:
        print(f"{len(avisos)} avisos en {len(rutas)} ficheros:\n")
        print("\n".join(avisos))
    else:
        print(f"Sin avisos en {len(rutas)} ficheros.")
    return 1 if avisos else 0


if __name__ == "__main__":
    sys.exit(main())
