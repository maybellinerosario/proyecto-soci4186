# Diversidad de estilos cerámicos entre sitios arqueológicos de Puerto Rico
Maybelline M. Rosario Rodríguez · SOCI 4186-002, Universidad de Puerto Rico, Recinto de Río Piedras · 1.er semestre 2026-2027

## Pregunta:
¿Cómo varía la diversidad de estilos cerámicos entre los sitios arqueológicos de Puerto Rico? Esta investigación busca identificar diferencias en la cantidad de estilos cerámicos documentados entre sitios y reconocer cómo los criterios de clasificación y el tamaño de las muestras pueden influir en los resultados.

## Datos
- **Fuente:** Material suplementario de Kracht et al. (2026), correspondiente al artículo *Accessibility and Exchange in Boriquén: Compositional Study of Ceramics in Pre-colonial Puerto Rico*. Disponible en https://doi.org/10.1080/15564894.2025.2511113.
- **Unidad de análisis y número de casos:** Doce sitios arqueológicos de Puerto Rico, con un total de 328 registros cerámicos.
- **Qué está en este repositorio:** Código de limpieza y análisis, gráficas, presentación y artículo final. El inventario original puede obtenerse mediante el material suplementario de la publicación. No se redistribuye el archivo original mientras se verifican sus condiciones de reutilización.

## Cómo reproducir el análisis:
1. Descargue el repositorio mediante Code → Download ZIP y descomprima los archivos.
2. Obtenga el archivo Inventory_and_Site_Info.xlsx del material suplementario de Kracht et al. (2026) y colóquelo dentro de la carpeta articulo.
3. Abra RStudio e instale los paquetes necesarios: `install.packages(c("tidyverse", "readxl", "stringr"))`.
4. Establezca la carpeta articulo como directorio de trabajo.
5. Abra el archivo `codigo/01_analisis.R` y ejecute el código completo mediante Source.
6. Abra `articulo/articulo_investigacion.qmd` y utilice Render para generar el artículo. Se requiere Quarto y una instalación de LaTeX para generar el PDF.

## Hallazgos
- Hacienda Grande y Toita presentaron la mayor diversidad de estilos cerámicos documentados, con cinco estilos diferentes cada uno. Borinquén, Esperanza y Sardinero presentaron un solo estilo.
- De los 328 registros analizados, 247 (75.3 %) contaban con una clasificación estilística definida y 81 (24.7 %) permanecieron sin clasificar.
- La correlación de Spearman fue de -0.7406, lo que indica una asociación negativa entre la cantidad de registros clasificados y la diversidad observada en los sitios estudiados.
- Los resultados destacan la importancia de considerar los criterios de clasificación y las características de las muestras al interpretar la diversidad de estilos cerámicos.

## Contenido:
- README.md: descripción del proyecto.
- datos/: instrucciones para obtener los datos originales.
- codigo/: código de limpieza y análisis en R.
- figuras/: gráfica de barras y gráfica circular.
- TP5_MaybellineRosario.pdf: presentación del proyecto.
- articulo/: artículo final en formato QMD y PDF, referencias bibliográficas y archivos complementarios.

## Uso de MEL:
-	Utilicé ChatGPT (diciembre de 2026) para ayuda con la elaboración del código de las gráficas y en una parte de la interpretación de datos finales. 

## Licencia
Los textos, el código y las figuras originales se presentan con fines académicos. No se ha establecido una licencia específica para su reutilización. Los datos de terceros están sujetos a las condiciones de licencia de la publicación original de Kracht et al. (2026).
