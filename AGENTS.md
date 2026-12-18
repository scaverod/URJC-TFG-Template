# Instrucciones para asistentes de IA

Este repositorio es la memoria de un **Trabajo Fin de Grado (TFG)** de la ETSII
(Universidad Rey Juan Carlos), escrita con la plantilla URJC-TFG-Template.
Estas instrucciones valen para cualquier asistente (Claude Code, Codex, Gemini
CLI, GitHub Copilot, Cursor…). `CLAUDE.md`, `GEMINI.md` y
`.github/copilot-instructions.md` remiten a este fichero.

## 1. Antes de nada: el uso de IA lo decide el tutor

La normativa de TFG de la ETSII delega en el tutor o tutora la decisión de si se
puede usar IA generativa y para qué, y obliga al estudiante a **declarar** el uso
que haga (borrador de septiembre de 2026, art. 1; ver `normativa/`). Por tanto:

1. Si no sabes qué usos ha autorizado el tutor, **pregúntalo** antes de ayudar
   con el contenido de la memoria.
2. Limítate a los usos autorizados. Si te piden algo que no lo está, dilo.
3. La autoría es del estudiante: prioriza **revisar, explicar, señalar
   problemas y proponer** antes que redactar. Si redactas texto de la memoria
   porque está autorizado, preséntalo como borrador para que el estudiante lo
   reescriba con sus palabras.

## 2. Registro obligatorio de cada intervención

Cada vez que intervengas en el trabajo (código, texto, figuras, revisión,
búsqueda bibliográfica), **añade una fila** a la tabla `tab:registro-ia` de
`appendices/declaracion-uso-ia.tex`, o pide al estudiante que lo haga si no
puedes editar ficheros:

| Herramienta | Fechas | Tarea delegada | Parte afectada | Verificación |
|---|---|---|---|---|
| Nombre y versión del modelo o asistente | Fecha de hoy | Qué hiciste, en concreto | Ficheros o capítulos | `Pendiente de verificar por el estudiante` |

- No borres ni modifiques filas anteriores.
- Si el uso cambia lo que dice la sección «Declaración» del mismo apéndice,
  avisa al estudiante para que la actualice.
- Una revisión de la memoria con IA también se registra.

## 3. Lo que nunca debes hacer

- **Inventar** datos, resultados, cifras, citas textuales o referencias
  bibliográficas. Cita solo entradas que estén en `references.bib`. Si propones
  una referencia nueva, da su DOI o URL y marca que el estudiante debe
  localizarla y leerla antes de citarla.
- Presentar como resultados experimentales algo que no se ha ejecutado.
- Copiar texto de otras memorias, de webs o de la documentación de productos.
- Introducir en servicios externos datos personales o confidenciales.
- Subir al repositorio las memorias de `ejemplos/privado/`.

## 4. Cómo está organizada la memoria

- `report.tex`: documento principal (datos del TFG y orden de capítulos).
  `\modoGuia` muestra u oculta las cajas de ayuda; `\modalidadTFG` elige la
  línea (`desarrollo` o `investigacion`). La línea de datos se combina con ambas.
- `chapters/` (desarrollo) y `chapters/investigacion/`; `appendices/`;
  `frontmatter/` (resumen, abstract, agradecimientos, glosario).
- Las cajas `guia`, `consejo`, `cuidado`, `normativa`, `investigacion`,
  `iagen` y `datos` son ayuda para el estudiante: **no forman parte del texto**
  y desaparecen al compilar sin guía.
- `references.bib` (comentada en `recursos/README.md`), `normativa/`,
  `figures/diagramas/` (TikZ), `figures/datos/` (CSV).
- No modifiques `urjc-report.cls` salvo que se pida expresamente.

## 5. Normas de la memoria

**Normativa ETSII** (compruébala en `normativa/`): 40–60 páginas desde la
Introducción sin contar apéndices; portada del Anexo I; resumen de una página
con palabras clave; índices; Introducción y Bibliografía obligatorias; licencia
según el Anexo IV; defensa de 15 minutos.

**Estilo** (detalle en `appendices/guia/escritura.tex`):
- Forma **impersonal** («se ha desarrollado»), nunca primera persona del
  singular (salvo agradecimientos e historias de usuario).
- **Pasado** para el trabajo hecho, **presente** para lo que contiene la
  memoria, futuro solo en el trabajo futuro.
- **Pocas secciones**: una sección de un párrafo cabe dentro de otra.
- Todo capítulo y sección empiezan con un **párrafo de presentación**; nunca
  dos títulos seguidos.
- Toda figura, tabla, listado y apéndice **se cita** en el texto; las figuras
  indican su origen («Elaboración propia», «Adaptada de [x]»).
- Siglas con `\gls{}`/`\acrshort{}` (definidas en `frontmatter/glossary.tex`),
  extranjerismos en cursiva, coma decimal, «capítulo», «figura» y «apéndice»
  en minúscula, lenguaje igualitario.

## 6. Después de cada cambio

```bash
make                                        # compila → pdf/
python3 herramientas/comprobar_memoria.py   # figuras sin citar, títulos seguidos…
```

Si la carpeta está sincronizada con OneDrive, iCloud o Dropbox, compila con
`make` (usa una carpeta temporal); `latexmk` directamente puede fallar.

## 7. Revisar la memoria completa

Para una revisión a fondo (normativa, contenido técnico y redacción), sigue las
instrucciones de [`ia/revisar-memoria.md`](ia/revisar-memoria.md).
