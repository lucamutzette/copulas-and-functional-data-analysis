# Licencias y atribución de los datos

Los conjuntos de datos de este directorio proceden del UCI Machine Learning Repository y están disponibles bajo la licencia [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/). [Texto legal de la licencia](https://creativecommons.org/licenses/by/4.0/legalcode).

Se permite compartir y adaptar los datos, incluso con fines comerciales, de acuerdo con las condiciones de la licencia: atribución adecuada, enlace a la licencia e indicación de las modificaciones realizadas. No se sugiere que los autores originales respalden este proyecto.

## Wine Quality

**Referencia del conjunto de datos:** Cortez, P., Cerdeira, A., Almeida, F., Matos, T. y Reis, J. (2009). *Wine Quality* [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C56S3T.

- [Fuente original y declaración de licencia](https://archive.ics.uci.edu/dataset/186/wine+quality).
- [Artículo original](https://doi.org/10.1016/j.dss.2009.05.016).

| Archivo | Procedencia o modificaciones |
| --- | --- |
| `winequality-red.csv` | Datos de vino tinto procedentes de UCI; 1.599 registros. |
| `winequality.names` | Documentación original que acompaña al conjunto de datos. Se conservan las atribuciones incluidas en el archivo. |
| `winequality-red-clean.csv` | Adaptación del conjunto de vino tinto: eliminación de 240 filas completamente duplicadas considerando las 12 columnas, normalización de los nombres de las columnas al importar en R y exportación de 1.359 registros. |

## Seoul Bike Sharing Demand

**Referencia del conjunto de datos:** *Seoul Bike Sharing Demand* [Dataset]. (2020). UCI Machine Learning Repository. https://doi.org/10.24432/C5F62R.

- [Fuente original y declaración de licencia](https://archive.ics.uci.edu/dataset/560/seoul+bike+sharing+demand).

| Archivo | Procedencia o modificaciones |
| --- | --- |
| `SeoulBikeData.csv` | Datos horarios procedentes de UCI; 8.760 registros. |
| `seoul_curvas_352x24.csv` | Adaptación: selección de 352 días con servicio plenamente operativo y reorganización de los alquileres horarios en perfiles diarios de 24 valores, más la fecha. |
| `seoul_metadatos_352.csv` | Adaptación: extracción de fecha, estación y festivo, cálculo del indicador de fin de semana y del total diario para los mismos 352 días. |

Las adaptaciones se atribuyen a Luca Mutzette, Marco Sotgiu y Michele Sciarra (2026) y se distribuyen bajo CC BY 4.0. La reserva de derechos del archivo [LICENSE](../LICENSE) no restringe los derechos otorgados por CC BY 4.0 sobre los datos ni sus adaptaciones aquí identificadas.
