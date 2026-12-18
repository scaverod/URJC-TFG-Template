---
name: revisar-memoria
description: Revisa la memoria del TFG como lo haría el tutor antes del depósito (normativa ETSII, contenido técnico y redacción) con tres subagentes y genera informes en revision/. Úsala cuando pidan revisar, corregir o dar el visto bueno a la memoria.
---

# Revisar la memoria del TFG

1. Lee `ia/revisar-memoria.md`: contiene las tres listas de comprobación, el
   formato de los informes y las reglas.
2. Haz el paso 0 (compilar con `make`, ejecutar
   `python3 herramientas/comprobar_memoria.py`, leer `normativa/` y la rúbrica).
3. Lanza **tres subagentes en paralelo** con la herramienta Agent, uno por
   revisor (normativa y forma; contenido técnico y estructura; redacción y
   lenguaje). Pasa a cada uno su lista completa del fichero, la línea del TFG,
   los avisos del script y las rutas de la memoria y de la normativa. Pídeles
   que devuelvan el informe en el formato de tabla indicado.
4. Guarda los informes en `revision/` y escribe `revision/resumen.md`.
5. Añade la fila correspondiente a la tabla `tab:registro-ia` de
   `appendices/declaracion-uso-ia.tex`.
6. Resume al estudiante las diez correcciones prioritarias.
