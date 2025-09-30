# 📊 Big Data Analytics - Sistema de Información Académica

## 📋 Descripción del Proyecto

Este proyecto implementa un sistema completo de análisis de big data para información académica universitaria, incluyendo un Enterprise Data Warehouse (EDW) con arquitectura ROLAP (Relational Online Analytical Processing) para el análisis de datos de estudiantes, matrículas, graduaciones y evaluaciones académicas.

## 🏗️ Arquitectura del Sistema

### 📁 Estructura del Proyecto

```
bigdata/
├── documentacion/          # Documentación técnica y análisis
├── fuentes/               # Archivos de datos fuente
├── fuentes externas/      # Fuentes de datos externos
├── jobs/                  # Jobs ETL de Kettle/PDI
├── powerbi/              # Reportes y dashboards de Power BI
├── sql/                  # Scripts SQL del EDW
├── knime/		 #perfilado de datos
├── .gitignore           # Archivos ignorados por Git
└── README.md            # Este archivo
```

## 🗃️ Modelo de Datos

### Dimensiones (Tablas de Dimensión)

- **`d_estudiantes`**: Información demográfica de estudiantes
- **`d_materia`**: Catálogo de materias académicas
- **`d_periodo_acad`**: Períodos académicos (semestres, trimestres)
- **`d_proyecto`**: Proyectos de titulación/tesis
- **`d_tiempo`**: Dimensión temporal (años, semestres, meses)
- **`d_titulo`**: Títulos y carreras académicas
- **`d_ubi_acad`**: Ubicación académica (facultades, escuelas, carreras)
- **`d_ubi_geo`**: Ubicación geográfica (países, provincias, cantones)

### Hechos (Tablas de Hechos)

- **`h_graduados`**: Registro de graduaciones por título y proyecto
- **`h_matricula_evaluacion`**: Matrículas y evaluaciones de estudiantes

## 📊 Fuentes de Datos

### Archivos Principales

| Archivo | Formato | Descripción |
|---------|---------|-------------|
| `estudiante.csv` | CSV | Datos demográficos de estudiantes |
| `matricula_aprb_repr.csv` | CSV | Matrículas, aprobaciones y reprobaciones |
| `graduados.xlsx` | Excel | Registro de graduados |
| `carreras.ods` | ODS | Catálogo de carreras |
| `facultades.csv` | CSV | Información de facultades |
| `escuelas.csv` | CSV | Información de escuelas |
| `materias.xls` | Excel | Catálogo de materias |
| `proyectos.xls` | Excel | Proyectos de titulación |
| `ciudades.csv` | CSV | Catálogo de ciudades |
| `provincias.csv` | CSV | Catálogo de provincias |
| `periodos.csv` | CSV | Períodos académicos |

### Fuentes Externas

- **`dpa_extrageros.xlsx`**: División Política Administrativa para extranjeros

## 🔄 Procesos ETL

### Jobs de Kettle/PDI

| Job | Descripción |
|-----|-------------|
| `carga_edw_global.kjb` | Proceso maestro de carga completa del EDW |
| `carga_edw_h_graduados.kjb` | Carga de hechos de graduados |
| `carga_edw_h_matricula_evaluacion.kjb` | Carga de hechos de matrículas y evaluaciones |
| `carga_dsa_job.kjb` | Carga del Data Staging Area |
| `carga_dsa_h_graduados_job.kjb` | Carga DSA específica para graduados |
| `carga_dsa_h_matricula_evaluacion_job.kjb` | Carga DSA para matrículas |
| `carga_edw_dumies.kjb` | Carga de registros dummy para pruebas |

## 💻 Tecnologías Utilizadas

- **Base de Datos**: PostgreSQL
- **ETL**: Pentaho Data Integration (Kettle)
- **Perfilado de Datos**: KNIME Analytics Platform
- **Visualización**: Microsoft Power BI
- **Análisis**: SQL
- **Control de Versiones**: Git

## 📈 Reportes y Análisis

### Dashboards de Power BI

| Archivo | Descripción |
|---------|-------------|
| `analisis edw.pbix` | Dashboard principal del EDW |
| `graficos bi.pbix` | Gráficos de inteligencia de negocios |
| `cant estud x pais con barras y filtros.pbix` | Análisis de estudiantes por país |
| `visualizacion matriz - estudiantes por canton.pbix` | Matriz de estudiantes por cantón |
| `3 reqs usando medidas.pbix` | Reportes con medidas personalizadas |
| `implementado medidas - scripts.pbix` | Scripts y medidas implementadas |

### Análisis SQL

Los scripts SQL incluyen:
- Creación del esquema EDW completo
- Consultas OLAP con CUBE y GROUPING
- KPIs de estudiantes por sexo, país y provincia
- Análisis dimensional de graduados y matrículas

## 🚀 Instalación y Configuración

### Prerrequisitos

1. **PostgreSQL** (versión 12 o superior)
2. **Pentaho Data Integration** (PDI/Kettle)
3. **KNIME Analytics Platform** (para perfilado de datos)
4. **Microsoft Power BI Desktop**
5. **Git** para control de versiones

### Configuración de Base de Datos

1. Crear base de datos PostgreSQL:
```sql
CREATE DATABASE bigdata_edw;
```

2. Ejecutar script de creación del EDW:
```sql
\i sql/edw_rolap.sql
```

### Ejecución de ETL

1. Abrir Pentaho Data Integration (Spoon)
2. Cargar y ejecutar el job principal:
   - `jobs/carga_edw_global.kjb`

3. Para cargas específicas, ejecutar jobs individuales según necesidad

### Configuración de KNIME

1. Instalar KNIME Analytics Platform
2. Configurar conexiones a fuentes de datos
3. Ejecutar workflows de perfilado de datos
4. Consultar documentación específica en `documentacion/Perfilado fuentes de datos knime.pdf`

### Configuración de Power BI

1. Abrir Power BI Desktop
2. Conectar a la base de datos PostgreSQL
3. Cargar los archivos `.pbix` de la carpeta `powerbi/`

## 🔍 Perfilado de Datos con KNIME

### Análisis de Calidad de Datos

KNIME Analytics Platform se utiliza para:

- **Perfilado automático** de todas las fuentes de datos
- **Detección de anomalías** y valores atípicos
- **Análisis de completitud** y consistencia de datos
- **Identificación de patrones** en los datos académicos
- **Validación de reglas de negocio** antes del proceso ETL
- **Generación de reportes** de calidad de datos

### Workflows de KNIME

- Análisis estadístico descriptivo de estudiantes
- Perfilado de datos geográficos y demográficos
- Validación de integridad referencial
- Detección de duplicados y registros huérfanos

*Consulta `documentacion/Perfilado fuentes de datos knime.pdf` para detalles técnicos específicos.*

## 📊 Casos de Uso y KPIs

### Principales Métricas

- **Graduaciones por período académico**
- **Distribución de estudiantes por ubicación geográfica**
- **Análisis de rendimiento académico por materia**
- **Tendencias de matrícula por carrera y facultad**
- **Indicadores de retención estudiantil**

### Consultas Ejemplo

```sql
-- Estudiantes por sexo y país
SELECT 
    d_ubi_geo.pais,
    d_estudiantes.sexo,
    COUNT(*) as cantidad_estudiantes
FROM edw.d_estudiantes
JOIN edw.d_ubi_geo ON d_estudiantes.id_ubi_geo = d_ubi_geo.id_ubi_geo
GROUP BY CUBE (d_ubi_geo.pais, d_estudiantes.sexo);
```

## 🔧 Mantenimiento

### Actualizaciones Regulares

1. **Diarias**: Actualización de datos de matrículas y evaluaciones
2. **Semanales**: Carga de nuevos estudiantes y proyectos
3. **Mensuales**: Actualización completa de dimensiones
4. **Semestrales**: Carga de graduados y actualización de períodos académicos

### Respaldos

- Configurar respaldos automáticos de la base de datos
- Versionar cambios en jobs ETL
- Mantener copias de seguridad de reportes Power BI

## 📚 Documentación Adicional

Consulta la carpeta `documentacion/` para información detallada sobre:
- Análisis con SQL
- Informes con Herramientas BI
- Perfilado de fuentes de datos con KNIME
- Carga de dimensiones y tablas de hechos
- EDW ROLAP


## 📄 Licencia

Este proyecto es de uso académico y educativo.

Si crees que algo no esta bien, deja un comentario