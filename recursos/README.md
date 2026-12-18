# Recursos para hacer un buen TFG

Lecturas recomendadas, organizadas por tema. **Todas están ya en
[`references.bib`](../references.bib)** con su clave entre corchetes: cítalas
directamente con `\cite{clave}`. Las marcadas con 🔓 son de acceso abierto.

> Solo se enlazan documentos: los libros y las normas ISO tienen derechos de
> autor y no se pueden redistribuir. Busca los libros en la biblioteca de la URJC.

## 1. Escribir y defender

| Recurso | Para qué sirve |
|---|---|
| Zobel, *Writing for Computer Science* (2014) `[zobel2014writing]` | El manual clásico de escritura en informática: estructura, estilo, figuras, ética. |
| Booth et al., *The Craft of Research* (2024) `[booth2024craft]` | Cómo pasar de un tema a una pregunta y construir un argumento. Ideal para la motivación y los objetivos. |
| Shaw, *Writing Good Software Engineering Research Papers* (ICSE 2003) `[shaw2003writing]` | Qué tipo de pregunta, resultado y validación tiene tu trabajo. |
| Alley, *The Craft of Scientific Presentations* (2013) `[alley2013craft]` | Diapositivas con titular-frase y evidencia visual (*assertion-evidence*). |

## 2. Metodología y requisitos

| Recurso | Para qué sirve |
|---|---|
| 🔓 [The Scrum Guide 2020](https://scrumguides.org/docs/scrumguide/v2020/2020-Scrum-Guide-US.pdf) `[schwaber2020scrum]` (CC BY-SA) | La referencia oficial de Scrum. Cítala en lugar de copiar la teoría. |
| Anderson, *Kanban* (2010) `[anderson2010kanban]` | Kanban como alternativa o complemento a Scrum. |
| Cohn, *User Stories Applied* (2004) `[cohn2004user]` · Wake, INVEST `[wake2003invest]` | Cómo escribir buenas historias de usuario. |
| Cockburn, *Writing Effective Use Cases* (2000) `[cockburn2000writing]` · Fowler, *UML Distilled* `[fowler2003uml]` | Casos de uso y UML bien hechos. |
| ISO/IEC/IEEE 29148 `[iso29148_2018]` · ISO/IEC 25010:2023 `[iso25010_2023]` | Requisitos y modelo de calidad (para clasificar los requisitos no funcionales). |
| Sommerville, *Software Engineering* (2016) `[sommerville2016software]` | Manual general de ingeniería del software. |

## 3. Arquitectura, calidad, despliegue

| Recurso | Para qué sirve |
|---|---|
| 🔓 [Modelo C4](https://c4model.com/) `[brown_c4model]` · Nygard, ADR `[nygard2011adr]` | Diagramas de arquitectura por niveles y registro de decisiones. |
| Humble y Farley, *Continuous Delivery* `[humble2010continuous]` · Forsgren et al., *Accelerate* `[forsgren2018accelerate]` | Integración y despliegue continuos; métricas DORA. |
| 🔓 [WCAG 2.2](https://www.w3.org/TR/WCAG22/) `[w3c2023wcag22]` · EN 301 549 `[etsi2021en301549]` | Accesibilidad web. |
| 🔓 [OWASP Top 10:2025](https://owasp.org/Top10/2025/) `[owasp2025top10]` · 🔓 [OWASP Top 10 for LLM](https://genai.owasp.org/llm-top-10/) `[owasp2025llm]` (CC BY-SA) | Seguridad web y de aplicaciones con LLM. |
| 🔓 [RGPD](https://eur-lex.europa.eu/legal-content/ES/TXT/PDF/?uri=CELEX:32016R0679) `[rgpd2016]` · 🔓 [LOPDGDD](https://www.boe.es/buscar/pdf/2018/BOE-A-2018-16673-consolidado.pdf) `[lopdgdd2018]` | Protección de datos. |

## 4. IA generativa: uso responsable y sistemas con LLM

| Recurso | Para qué sirve |
|---|---|
| Crue, *La IA generativa en la docencia universitaria* (2024) `[crue2024iag]` | Oportunidades, riesgos y recomendaciones generales para las universidades españolas (no regula el TFG). |
| 🔓 [UC3M, presentación del TFG en la EPS 2026-27](https://www.uc3m.es/secretaria-virtual/media/secretaria-virtual/doc/archivo/doc_presentacion-tfg-2627/presentacion_tfg_eps_2026-27.pdf) `[uc3m2026presentaciontfg]` · 🔓 [UAM, formulario de declaración](https://www.uam.es/educacion/media/doc/1607061509646/formulariodeclaracion-uso-ia-tfguam.pdf) `[uam2025declaracionia]` | Ejemplos de declaración obligatoria de uso de IA en el TFG (anexo en la UC3M, formulario en la UAM). |
| 🔓 [ALLEA, Código europeo de integridad en la investigación (2023)](https://allea.org/wp-content/uploads/2023/06/European-Code-of-Conduct-Revised-Edition-2023.pdf) `[allea2023code]` (CC BY) | Integridad académica, incluido el uso de IA. |
| 🔓 [Comisión Europea, *Living guidelines on GenAI in research* (4.ª versión, 2026)](https://research-and-innovation.ec.europa.eu/document/download/2b6cf7e5-36ac-41cb-aab5-0d32050143dc_en) `[ec2025living]` | Pautas europeas de uso responsable. |
| Suchikova et al., GAIDeT (2025) `[suchikova2025gaidet]` | Taxonomía para declarar qué tareas se delegaron en la IA. |
| 🔓 [Reglamento europeo de IA](https://eur-lex.europa.eu/legal-content/ES/TXT/PDF/?uri=OJ:L_202401689) `[euaiact2024]` | Clasificación por riesgo y obligaciones de transparencia. |
| Lewis et al., RAG (NeurIPS 2020) `[lewis2020rag]` · Es et al., RAGAS (2024) `[es2024ragas]` | Generación aumentada por recuperación y su evaluación. |
| Zheng et al., *LLM-as-a-Judge* (2023) `[zheng2023judging]` · Liang et al., HELM `[liang2023helm]` | Evaluar modelos y respuestas. |
| Sallou et al. (ICSE-NIER 2024) `[sallou2024breaking]` · 🔓 [Wagner et al.](https://arxiv.org/pdf/2411.07668) `[wagner2025towards]` · 🔓 [Baltes et al. / llm-guidelines.org](https://llm-guidelines.org) `[baltes2025guidelines]` | Amenazas a la validez y guías para trabajos con LLM en ingeniería del software. |
| 🔓 [Hou et al., LLM4SE (TOSEM 2024)](https://arxiv.org/pdf/2308.10620) `[hou2024llm4se]` | Revisión sistemática de LLM en ingeniería del software: punto de partida para el estado del arte. |
| Mitchell et al., *Model Cards* `[mitchell2019model]` · 🔓 [Gebru et al., *Datasheets for Datasets*](https://arxiv.org/abs/1803.09010) `[gebru2021datasheets]` | Documentar modelos y datos. |

## 5. TFG de investigación

| Recurso | Para qué sirve |
|---|---|
| Hevner et al. (2004) `[hevner2004design]` · Peffers et al. (2007) `[peffers2007design]` · Wieringa (2014) `[wieringa2014design]` | *Design Science Research*: construir y evaluar artefactos. |
| Wohlin et al., *Experimentation in Software Engineering* (2024) `[wohlin2024experimentation]` | Diseño de experimentos y amenazas a la validez. |
| Runeson y Höst (2009) `[runeson2009guidelines]` | Estudios de caso. |
| Kitchenham y Charters (2007) `[kitchenham2007guidelines]` · Petersen et al. (2015) `[petersen2015guidelines]` · Wohlin (2014) `[wohlin2014snowballing]` | Revisiones sistemáticas, mapeos y *snowballing*. |
| 🔓 [ACM SIGSOFT Empirical Standards](https://arxiv.org/pdf/2010.03525) `[ralph2021empirical]` | Listas de comprobación por tipo de estudio. |
| 🔓 [Demšar (JMLR 2006)](https://jmlr.org/papers/volume7/demsar06a/demsar06a.pdf) `[demsar2006statistical]` · García et al. (2009) `[garcia2009study]` · Derrac et al. (2011) `[derrac2011practical]` | Tests estadísticos no paramétricos para comparar algoritmos. |
| Arcuri y Briand (2014) `[arcuri2014hitchhiker]` · Vargha y Delaney (2000) `[vargha2000critique]` | Algoritmos aleatorizados y tamaño del efecto. |
| Feo y Resende (1995) `[feo1995grasp]` · Mladenović y Hansen (1997) `[mladenovic1997vns]` · López-Ibáñez et al., irace (2016) `[lopezibanez2016irace]` | Metaheurísticas y ajuste automático de parámetros. |
| 🔓 [Kapoor y Narayanan, *Leakage* (2023)](https://pmc.ncbi.nlm.nih.gov/articles/PMC10499856/) `[kapoor2023leakage]` · 🔓 [Pineau et al. (JMLR 2021)](https://jmlr.org/papers/volume22/20-303/20-303.pdf) `[pineau2021improving]` | Errores típicos y reproducibilidad en aprendizaje automático. |
| ACM, *Artifact Review and Badging* `[acm2020badging]` | Reproducibilidad: publicar código y datos. |

## 6. Datos: extracción, transformación y limpieza

| Recurso | Para qué sirve |
|---|---|
| Reis y Housley, *Fundamentals of Data Engineering* (2022) `[reis2022fundamentals]` | Visión moderna de la ingeniería de datos: ciclo de vida, orquestación, calidad. |
| Kimball y Caserta, *The Data Warehouse ETL Toolkit* (2004) `[kimball2004etl]` | El clásico de los procesos ETL y el modelado en estrella. |
| 🔓 [Wickham, *Tidy Data* (JSS 2014)](https://www.jstatsoft.org/article/view/v059i10) `[wickham2014tidy]` | Cómo estructurar datos limpios para analizarlos. |
| Chapman et al., CRISP-DM 1.0 (2000) `[chapman2000crisp]` | Proceso estándar para proyectos de datos. |
| ISO/IEC 25012 `[iso25012_2008]` | Modelo de calidad de datos (completitud, exactitud, coherencia, actualidad…). |
| 🔓 [Wilkinson et al., principios FAIR (2016)](https://www.nature.com/articles/sdata201618) `[wilkinson2016fair]` · 🔓 [Gebru et al., *Datasheets for Datasets*](https://arxiv.org/abs/1803.09010) `[gebru2021datasheets]` | Publicar y documentar conjuntos de datos. |
| 🔓 [datos.gob.es](https://datos.gob.es) · [data.europa.eu](https://data.europa.eu) | Catálogos de datos abiertos con licencia reutilizable. |

## 7. Sostenibilidad

| Recurso | Para qué sirve |
|---|---|
| 🔓 [Agenda 2030 (ONU)](https://sdgs.un.org/2030agenda) `[un2015agenda2030]` · 🔓 [RD 822/2021](https://www.boe.es/buscar/pdf/2021/BOE-A-2021-15781-consolidado.pdf) `[rd822_2021]` | Los ODS y su presencia en los planes de estudio. |
| 🔓 [Lannelongue et al., *Green Algorithms* (2021)](https://pmc.ncbi.nlm.nih.gov/articles/PMC8224424/) `[lannelongue2021green]` · ISO/IEC 21031 `[iso21031_2024]` | Estimar la huella de carbono del software y del cómputo. |

## 8. Herramientas útiles

- **Gestión de referencias**: [Zotero](https://www.zotero.org) (con Better BibTeX) o [JabRef](https://www.jabref.org).
- **Diagramas**: TikZ (como en esta plantilla), [PlantUML](https://plantuml.com), [Mermaid](https://mermaid.js.org), [draw.io](https://www.drawio.com) (exporta a PDF o SVG).
- **Tablas en LaTeX**: [Tables Generator](https://www.tablesgenerator.com) (elige el estilo *booktabs*).
- **Ortografía y dudas del español**: [Diccionario panhispánico de dudas](https://www.rae.es/dpd/) y [FundéuRAE](https://www.fundeu.es).
