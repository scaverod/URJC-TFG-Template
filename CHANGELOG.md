# Historial de versiones

La versión de la plantilla aparece en la caja «Cómo funciona esta plantilla» de la
memoria con guía, en los metadatos del PDF y en `\versionplantilla`
(`urjc-report.cls`).

## 1.0 (18 de diciembre de 2026)

Primera versión publicada de la plantilla didáctica.

### Memoria de ejemplo y guía
- La memoria es a la vez guía y TFG de ejemplo: cajas de ayuda (qué contar, ejemplo, consejo, errores frecuentes, normativa, investigación, datos e IA generativa) que desaparecen con `guia=false`.
- Tres líneas de TFG combinables: **desarrollo** de cualquier producto software, **investigación** (con memoria de ejemplo propia) y **datos/ETL**.
- Estructura pensada para el límite de 40–60 páginas: pocas secciones y párrafo de presentación tras cada título.
- Metodologías comparadas (cascada, iterativa e incremental, prototipos, Kanban, Scrum) y cómo adaptar Scrum a un TFG; en investigación, metodología de desarrollo de software y método científico.
- Historias de usuario con criterios de aceptación, casos de uso, arquitectura C4, Gantt y *burndown* en TikZ, gráficas desde CSV y ejemplo de subfiguras.
- Apéndices de guía: hoja de ruta de la normativa ETSII, líneas de TFG, uso responsable de la IA generativa, cómo escribir, cómo preparar la defensa y manual de LaTeX.
- Apéndice de declaración y registro de uso de IA generativa.

### Clase `urjc-report`
- Portada oficial de la ETSII (Anexo I), licencia Creative Commons (Anexo IV) y contador de páginas del cuerpo.
- `\tutor{}{}` y `\cotutor{}{}` según la normativa (máximo dos).
- Opciones `genero-autor`, `genero-tutor` y `genero-cotutor` (`masculino`, `femenino` o `neutro`).

### Herramientas
- `make`: compila las tres variantes en una carpeta temporal (compatible con OneDrive) y deja los PDF en `pdf/`.
- `herramientas/comprobar_memoria.py`: elementos sin citar, figuras sin origen, títulos seguidos, primera persona.
- Instrucciones para asistentes de IA (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, Copilot) y revisor de la memoria con tres revisores (`ia/revisar-memoria.md`).
- Normativa, bibliografía comentada (más de 80 referencias) e índice de TFG de referencia.
