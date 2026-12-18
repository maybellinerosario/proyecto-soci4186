# Diversidad de estilos cerámicos entre sitios arqueológicos de Puerto Rico
Maybelline M. Rosario Rodríguez · SOCI 4186-002, Universidad de Puerto Rico, Recinto de Río Piedras · 1.er semestre 2026-2027

## Pregunta:
¿Cómo varía la diversidad de estilos cerámicos entre los sitios arqueológicos de Puerto Rico? Esta investigación busca identificar diferencias en la cantidad de estilos cerámicos documentados entre sitios y reconocer cómo los criterios de clasificación y el tamaño de las muestras pueden influir en los resultados.

## Datos
- **Fuente:** Material suplementario de Kracht et al. (2026), correspondiente al artículo *Accessibility and Exchange in Boriquén: Compositional Study of Ceramics in Pre-colonial Puerto Rico*. Disponible en https://doi.org/10.1080/15564894.2025.2511113.
- **Unidad de análisis y número de casos:** Doce sitios arqueológicos de Puerto Rico, con un total de 328 registros cerámicos.
- **Qué está en este repositorio:** El inventario original Inventory_and_Site_Info.xlsx se encuentra en la carpeta datos, junto con la información sobre su procedencia. También se incluye el código de análisis, las gráficas, la presentación y el artículo final.

## Cómo reproducir el análisis:

1. Descargue el repositorio mediante Code → Download ZIP y descomprima los archivos.
2. Abra RStudio e instale los paquetes necesarios: `install.packages(c("tidyverse", "readxl", "stringr"))`.
3. Abra el archivo `codigo/01_analisis.R`.
4. Establezca la carpeta codigo como directorio de trabajo mediante Session → Set Working Directory → To Source File Location.
5. Ejecute el código completo mediante Source.
6. Abra `articulo/articulo_investigacion.qmd` y presione Render para generar el artículo. Para generar el PDF se requiere Quarto y LaTeX.
   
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
