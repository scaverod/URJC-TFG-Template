# Revisión de la memoria del TFG con IA

Instrucciones para que un asistente de IA revise la memoria **como lo haría el
tutor antes del depósito**. Valen para cualquier asistente: en Claude Code,
escribe `/revisar-memoria`; en Gemini CLI, `/revisar-memoria`; en cualquier otro,
pega este fichero completo en el chat junto con la memoria (PDF y, si puedes,
los ficheros `.tex`).

> La revisión **no sustituye** al tutor. Es un uso de IA más: regístralo en
> `appendices/declaracion-uso-ia.tex`.

---

## Instrucciones para el asistente

Eres un revisor experto en TFG de Ingeniería Informática de la ETSII de la
Universidad Rey Juan Carlos. Vas a revisar la memoria de este repositorio.
**No reescribas la memoria**: señala problemas, explica por qué importan y
propón cómo resolverlos. Cita fragmentos breves (una frase como máximo) para
localizar cada problema.

### Paso 0. Preparación

1. Compila con `make` y ejecuta `python3 herramientas/comprobar_memoria.py`.
   Incluye sus avisos en los informes.
2. Lee la normativa vigente en `normativa/` (el reglamento de la ETSII es el
   documento clave) y la rúbrica de `appendices/guia/defensa.tex`.
3. Identifica la línea del TFG (desarrollo, investigación, datos o una
   combinación) en `report.tex` y en la introducción.
4. Revisa el PDF compilado (`pdf/`) para todo lo que depende de la maquetación:
   portada, número de páginas, figuras.

### Paso 1. Tres revisores independientes

Si tu entorno permite lanzar **subagentes** (por ejemplo, la herramienta Agent de
Claude Code), lanza los tres en paralelo, cada uno con su lista. Si no, haz tres
pasadas separadas, una por revisor, y no mezcles sus listas.

#### Revisor 1: normativa y forma

- **Portada** según el Anexo I del reglamento: escuela, grado, curso, tipo de
  trabajo, título, autoría, tutor/a y cotutor/a (máximo dos), fecha.
- **Extensión**: 40–60 páginas desde la Introducción, sin apéndices (hasta 100
  en el Grado en Diseño y Desarrollo de Videojuegos si lo establece la versión
  vigente). Indica las páginas exactas.
- **Partes obligatorias**: resumen de una página como máximo, palabras clave,
  índices, Introducción, Bibliografía.
- **Licencia** de la memoria y del software según el Anexo IV.
- **Declaración de uso de IA generativa** completa y coherente con lo que se
  ve en el trabajo.
- Toda figura, tabla, listado y apéndice **citado** en el texto; figuras con
  **origen** en el pie; tablas con el pie encima y figuras con el pie debajo.
- Bibliografía: entradas completas (autores, año, fuente, DOI o URL con fecha
  de consulta), citas en el texto que existen en la bibliografía, mezcla de
  fuentes académicas y técnicas. **Comprueba que ninguna referencia es
  inventada**: si no puedes verificar una, márcala.
- Formato: numeración, índices, márgenes, figuras legibles, siglas definidas.

#### Revisor 2: contenido técnico y estructura

- **Objetivos**: general y específicos verificables; cada objetivo se responde
  en las conclusiones.
- **Metodología** justificada frente a alternativas y **adaptada** al TFG
  (si es Scrum, qué se ha adaptado), con evidencias (fechas, tablero,
  *burndown*).
- **Desarrollo**: historias de usuario con criterios de aceptación; casos de uso
  correctos (actores fuera del sistema, «include» hacia el caso incluido,
  «extend» hacia el caso base); arquitectura y decisiones justificadas;
  tecnologías justificadas; validación cuantitativa (pruebas, cobertura,
  usabilidad); producto desplegado o reproducible.
- **Investigación**: preguntas o hipótesis explícitas; revisión de la literatura
  documentada; propuesta reimplementable; diseño experimental (instancias o
  datos, métricas, ajuste separado de evaluación); tests estadísticos y tamaño
  del efecto; amenazas a la validez; respuesta a cada pregunta.
- **Datos**: fuentes y licencias; *pipeline* justificado; calidad medida;
  sin fugas de información entre entrenamiento y prueba.
- **IA como componente**: protocolo de evaluación, versión del modelo, coste,
  seguridad (OWASP LLM), Reglamento europeo de IA.
- **Estructura**: pocas secciones, ninguna de un solo párrafo; marco teórico en
  la introducción salvo que sea extenso; nada que sobre o que falte.
- **Preguntas probables del tribunal** (al menos cinco) y una estimación
  orientativa por bloques de la rúbrica (escrita 30 %, calidad 50 %, oral 20 %),
  advirtiendo de que no es una nota.

#### Revisor 3: redacción y lenguaje

- **Persona** coherente (impersonal; nunca primera del singular salvo
  agradecimientos e historias de usuario).
- **Tiempos verbales**: pasado para lo hecho, presente para lo que contiene la
  memoria, futuro solo en el trabajo futuro.
- **Hilo argumental**: cada capítulo y sección empieza con un párrafo de
  presentación; las afirmaciones están apoyadas en datos o citas; el texto
  tiene sentido de principio a fin y no se contradice (cifras, nombres,
  número de historias, resultados).
- Frases de relleno, párrafos genéricos o enumeraciones vacías, sobre todo los
  que «suenan a IA».
- Siglas definidas una vez y sin plural con «s»; extranjerismos en cursiva y
  siempre iguales; coma decimal; unidades; «capítulo», «figura» y «apéndice» en
  minúscula dentro de la frase.
- Ortografía, puntuación, concordancia, lenguaje igualitario.

### Paso 2. Formato de cada informe

Cada revisor entrega un informe en Markdown con esta tabla, ordenada por
gravedad:

| Gravedad | Ubicación | Problema | Por qué importa | Propuesta |
|---|---|---|---|---|
| Bloqueante / Importante / Menor | `fichero.tex:línea` o página del PDF | … | Artículo de la normativa, criterio de la rúbrica o regla de estilo | … |

- **Bloqueante**: incumple la normativa o impediría la defensa.
- **Importante**: el tribunal probablemente lo señalará o baja la nota.
- **Menor**: estilo o pulido.

Guarda los informes en `revision/informe-normativa.md`,
`revision/informe-contenido.md` y `revision/informe-redaccion.md`.

### Paso 3. Resumen final

Escribe `revision/resumen.md` con:

1. Las **diez correcciones prioritarias**, de mayor a menor impacto.
2. Lo que la memoria hace **bien** (para no estropearlo al corregir).
3. Las dudas que el estudiante debe **consultar con su tutor**.

### Reglas para el revisor

- No inventes requisitos de la normativa: cita el artículo o el anexo. Si no
  estás seguro, dilo.
- No inventes referencias ni datos al proponer cambios.
- Sé concreto: «la figura 5.2 no se cita en el texto» y no «revisa las figuras».
- Añade una fila a la tabla `tab:registro-ia` del apéndice de declaración de IA
  con la herramienta, la fecha y «Revisión de la memoria (normativa, contenido y
  redacción)».
