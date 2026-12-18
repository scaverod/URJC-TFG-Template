# Plantilla LaTeX y guía para el TFG en la URJC

[![Compilar](https://github.com/scaverod/URJC-TFG-Template/actions/workflows/compilar.yml/badge.svg)](https://github.com/scaverod/URJC-TFG-Template/actions/workflows/compilar.yml)

Plantilla **no oficial** para la memoria de Trabajos Fin de Grado (TFG) y Fin de
Máster (TFM) de la Universidad Rey Juan Carlos, pensada sobre todo para la
**Escuela Técnica Superior de Ingeniería Informática (ETSII)**.

No es solo un formato: la memoria de ejemplo es **a la vez una guía y un TFG
completo**. Cada capítulo explica qué hay que contar, qué exige la normativa y qué
errores señalan los tribunales, y a continuación lo muestra con el ejemplo de un
TFG ficticio. Cuando terminas, un interruptor quita todas las ayudas y deja la
memoria lista para entregar.

![Misma página con la guía activada y desactivada](docs/img/guia-vs-final.png)

## Qué incluye

- **Tres líneas de TFG**, combinables entre sí:
  - **Desarrollo**: cualquier producto software (aplicación web, móvil o de escritorio, videojuego, API, herramienta, sistema con IA generativa…). Estructura habitual: análisis con historias de usuario y casos de uso, diseño e implementación, validación.
  - **Investigación**: cualquier trabajo que genere conocimiento y lo contraste empíricamente (algoritmos, modelos de aprendizaje automático, estudios empíricos de ingeniería del software…). Estructura con hipótesis, propuesta, experimentación y tests estadísticos.
  - **Datos**: extracción, transformación y limpieza de datos (ETL). No tiene memoria propia: se combina con cualquiera de las otras dos, y unas cajas específicas indican qué añadir en cada capítulo.

  Las dos primeras tienen una memoria de ejemplo completa. Son solo una muestra concreta de cada línea: *Brújula*, una web con un asistente basado en LLM, y un algoritmo de optimización con datos y gráficas generados desde CSV.
- **Cajas didácticas** que desaparecen con `guia=false`: qué contar, ejemplo, consejo, errores frecuentes, normativa, adaptación para investigación, para datos y uso de IA generativa.
- **Apéndices de guía**: hoja de ruta del TFG en la ETSII (de la elección del tema a la nota), líneas de TFG y cómo combinarlas, uso responsable de la IA generativa, cómo escribir, **cómo preparar la defensa** (con la rúbrica del tribunal) y manual de LaTeX.
- **Apéndice de declaración de uso de IA generativa** con su registro detallado, como pide el borrador de normativa de la ETSII y como hacen otras universidades (anexo obligatorio en la UC3M).
- Portada oficial de la ETSII (Anexo I), resumen en español e inglés, glosario y siglas, licencia Creative Commons configurable (Anexo IV) y contador automático de páginas.
- **Diagramas como código** (TikZ/pgfplots): editables, versionables y nítidos a cualquier tamaño.
- **Bibliografía comentada** con más de 80 referencias seleccionadas: metodologías, requisitos, arquitectura, seguridad, IA generativa, investigación empírica y estadística ([`recursos/`](recursos/README.md)).
- **Normativa** de la ETSII y de la URJC ([`normativa/`](normativa/README.md)) e índice comentado de **TFG reales** que sirven de referencia ([`ejemplos/`](ejemplos/README.md)).
- Compilación automática en **GitHub Actions**: cada *release* publica los PDF de ejemplo.

![Algunas páginas de la memoria de ejemplo](docs/img/paginas.png)

## Empezar

### Overleaf

1. Descarga el repositorio como ZIP (*Code → Download ZIP*).
2. En Overleaf: *New Project → Upload Project* y sube el ZIP.
3. En *Menu → Settings*, elige el compilador **XeLaTeX** y el documento principal `report.tex`.

### En tu ordenador

Necesitas una distribución de TeX reciente (TeX Live, MacTeX o MiKTeX) con
`latexmk`, `biber` y `makeglossaries`.

```bash
make                 # memoria con guía, línea de desarrollo  → pdf/memoria-guia-desarrollo.pdf
make investigacion   # memoria con guía, línea de investigación → pdf/memoria-guia-investigacion.pdf
make final           # memoria sin las cajas de guía           → pdf/memoria-ejemplo-sin-guia.pdf
make todo            # las tres
make limpiar         # borra pdf/ y cualquier resto de compilación
```

`make` compila en una carpeta temporal del sistema y la borra al terminar: en el
proyecto solo quedan los PDF de `pdf/`. Así se evita además un problema real: las
carpetas sincronizadas con **OneDrive**, iCloud o Dropbox pueden dejar vacío el
fichero `.aux` mientras LaTeX lo escribe, y la compilación falla sin un error claro.
En macOS, TeX Live se instala con `brew install texlive`.

Sin `make`: `latexmk report.tex` (la configuración está en `latexmkrc`).

### Los dos interruptores

En `report.tex`:

```latex
\providecommand{\modoGuia}{true}          % false: quita todas las cajas de ayuda
\providecommand{\modalidadTFG}{desarrollo} % o investigacion (la línea de datos se combina con ambas)
```

`variante-sin-guia.tex` y `variante-investigacion.tex` compilan las otras
combinaciones sin tocar `report.tex`. Cuando empieces tu TFG, elige la modalidad,
borra los capítulos que no uses y sustituye el texto de ejemplo por el tuyo.

## Opciones de la clase

```latex
\documentclass[school=etsii, type=tfg, degree=GIS, autor=autora, tutor=tutor, cotutor=cotutora,
               academicyear=2026/2027, licencia=by-sa, guia=true]{urjc-report}
```

| Opción | Valores |
|---|---|
| `school` | `etsii` (para otra escuela, añade su bloque en `urjc-report.cls`) |
| `type` | `tfg`, `tfm` |
| `degree` | código del grado (`GIS`, `GII`, `GIC`, `GDDV`…); la lista completa está en el apéndice «Escuelas y titulaciones» |
| `autor`, `tutor`, `cotutor` | `autor`/`autora`, `tutor`/`tutora`, `cotutor`/`cotutora`: la palabra que aparece en la portada (`cotutor` solo si hay cotutor/a) |
| `licencia` | `by`, `by-sa`, `by-nd`, `by-nc`, `by-nc-sa`, `by-nc-nd` o `ninguna` |
| `guia` | `true`, `false` |

### Tutor/a y cotutor/a

La normativa de la ETSII (art. 7) permite un máximo de dos tutores: el tutor/a, que actúa como director del trabajo, y opcionalmente un cotutor/a. En `report.tex`:

```latex
\tutor{Nombre Apellidos}{Apellidos, Nombre}
\cotutor{Nombre Apellidos}{Apellidos, Nombre}   % opcional
```

Con cotutor/a, la portada oficial muestra «Tutores» y la página de créditos los dos nombres.

## Estructura

```
report.tex                  Documento principal: datos del TFG y orden de capítulos
urjc-report.cls             La clase: formato, portada, cajas de guía, utilidades
frontmatter/                Resumen y abstract, agradecimientos, glosario y siglas
chapters/                   Capítulos de la modalidad de desarrollo
chapters/investigacion/     Capítulos de la modalidad de investigación
appendices/                 Apéndices de la memoria (historias de usuario, despliegue, registro de IA…)
appendices/guia/            Apéndices de guía (solo con guia=true)
figures/diagramas/          Diagramas TikZ (casos de uso, C4, Gantt, burndown…)
figures/capturas/           Capturas de pantalla del ejemplo
figures/datos/              CSV de los experimentos y el script que los genera
references.bib              Bibliografía (comentada en recursos/README.md)
normativa/                  Reglamentos de la ETSII y de la URJC
recursos/                   Lecturas recomendadas por tema
ejemplos/                   Índice de TFG reales de referencia
```

## Antes de usarla

- **La normativa cambia casi cada curso.** La guía resume la vigente a finales de 2026; comprueba siempre la versión publicada en la web de la ETSII y, ante cualquier duda, pregunta a tu tutor.
- Los datos del ejemplo (cifras, nombres, capturas, resultados) son **ilustrativos**. No los cites como reales.
- La plantilla no sustituye a tu tutor: acordad con él o ella la estructura, el alcance y el uso de la IA generativa.

## Créditos y licencia

Basada en la [plantilla de la UPM](https://github.com/blazaid/UPM-Report-Template)
(`blazaid`) y adaptada a la URJC. Mantenida por Sergio Cavero (ETSII, URJC).
Se distribuye con licencia
[Creative Commons BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/).
Los documentos de `normativa/` pertenecen a sus autores y se incluyen
como copia de consulta.

¿Has encontrado un error o tienes una mejora? Abre un
[*issue*](https://github.com/scaverod/URJC-TFG-Template/issues) o un *pull request*.
