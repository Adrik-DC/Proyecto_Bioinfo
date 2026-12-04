# Proyecto_Bioinf

# Análisis Filogenético de ADN Mitocondrial Antiguo en México (Macrohaplogrupos A2, B2, C1 y D1)

Reconstrucción filogenética y análisis de diversidad materna de mitogenomas completos (~16.5 kb) pertenecientes a poblaciones prehispánicas de México. Este repositorio contiene el flujo de trabajo bioinformático, scripts de procesamiento y el reporte reproducible desarrollado en Quarto y R.

## 👥 Equipo (Equipo 1)
* Adrik Daniel Cornejo Molina
* Rodrigo Lopez Tesillo
* Camila Torres Rojas

## 🎯 Objetivo del Proyecto
Evaluar la estructura filogenética, el parentesco y la diversidad interna de los cuatro macrohaplogrupos mitocondriales fundadores de América (**A2, B2, C1 y D1**) en muestras prehispánicas de México, con el fin de explorar patrones demográficos, expansiones locales y dinámicas de flujo génico materno previas al contacto europeo.

## 🧬 Fuentes de Datos
Se analizaron ~500 secuencias completas de ADN mitocondrial antiguo provenientes de México, obtenidas de GenBank a partir de dos estudios de referencia:
* **Kumar et al. (2011):** *Large scale mitochondrial sequencing in Mexican Americans suggests a reappraisal of Native American origins* (`DOI: 10.1186/1471-2148-11-293`) — subconjunto correspondiente a México.
* **Flores-Huacuja et al.:** *Demographic History of Indigenous Populations in Mexico Explored Through Whole Mitogenome Analysis* (`DOI: 10.1093/gbe/evag102`).
* **Grupo externo (Outgroup):** Secuencia de referencia humana rCRS (`NC_012920.1`).

## ⚙️ Flujo de Trabajo y Herramientas
El pipeline automatizado procesa secuencias crudas desde NCBI hasta la visualización filogenética:

1. **Descarga de secuencias:** `Entrez Direct` (`efetch`) para obtención programática en formato FASTA desde GenBank.
2. **Clasificación de haplogrupos:** `Haplogrep3 v3.3.2` (`phylotree-rcrs@17.3`) para asignación de sub-linajes tolerante a sitios faltantes típicos de aDNA.
3. **Filtrado y consolidación:** Scripts en `Bash` y `GNU awk` para separar y concatenar archivos Multi-FASTA por macrohaplogrupo junto con el outgroup (`rCRS`).
4. **Alineamiento múltiple (MSA):** `MAFFT v7.526` (`--auto`).
5. **Inferencia filogenética:** `RAxML-NG v1.2.2` bajo el modelo evolutivo **GTR+G** con **1,000 réplicas de bootstrap**.
6. **Análisis estadístico y visualización:** `R` (`tidyverse`, `ggplot2`, `ggtree`, `DiagrammeR`) y `Quarto` para generación de gráficos vectoriales y reporte HTML.

## 📊 Principales Hallazgos
* **Predominio de A2 y B2:** Los linajes **A2** y **B2** ($n=152$) concentran la mayor abundancia y diversificación en la muestra, seguidos por **C1** ($n=99$) y **D1** ($n=38$), un perfil consistente con poblaciones mesoamericanas.
* **Expansión demográfica rápida:** Las cuatro filogenias exhiben una topología en forma de "peine" (múltiples ramas cortas emergiendo casi simultáneamente desde la base), reflejando un crecimiento poblacional acelerado tras el poblamiento inicial.
* **Clados locales definidos y posibles sub-linajes nuevos:** Se identificaron expansiones locales bien soportadas (como **B2t**, **B2+16278**, **C1d1** y **C1c5**), así como agrupamientos de muestras clasificadas únicamente a nivel basal que sugieren mutaciones privadas compartidas aún no descritas.
* **Dinámica poblacional:** La distribución de los sub-haplogrupos evidencia que las poblaciones prehispánicas mantuvieron procesos activos de intercambio génico y movilidad materna.

## 📁 Estructura del Repositorio
* `*.qmd` / `docs/`: Código fuente del reporte en Quarto y versión compilada en HTML.
* `figuras/`: Árboles filogenéticos resultantes para los macrohaplogrupos **A2, B2, C1 y D1** ([ver figuras](https://github.com/Adrik-DC/Proyecto_Bioinfo/tree/main/figuras)).
* `scripts/`: Bash, numerados en el orden en que se corren
* `tablas/`: Las tablas generadas

## 🚀 Próximos Pasos
* **Curación de metadatos:** Integrar coordenadas geográficas exactas, sitios arqueológicos y dataciones para asociar los clados con regiones y periodos específicos.
* **Ampliación de muestreo antiguo:** Incorporar más mitogenomas prehispánicos (especialmente para aumentar resolución en linajes como **D1**).
* **Comparación con poblaciones contemporáneas:** Incluir secuencias de poblaciones indígenas y mestizas actuales para evaluar la continuidad genética materna y el impacto demográfico posterior al contacto europeo.[cite: 5]
