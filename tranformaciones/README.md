# 🔄 Transformaciones ETL - Pentaho Data Integration (Kettle)

Este directorio contiene todas las transformaciones (`.ktr`) de Pentaho Data Integration (PDI/Kettle) organizadas por propósito y capa de arquitectura del data warehouse.

## 📁 Estructura de Directorios

```
tranformaciones/
├── carga_dsa/          # Transformaciones para Data Staging Area
├── edw/               # Transformaciones para Enterprise Data Warehouse
├── dumies/            # Transformaciones para datos de prueba/dummy
└── README.md          # Este archivo
```

## 🏗️ Arquitectura ETL

### Flujo de Datos
```
Fuentes → DSA → EDW → Data Marts
   ↓      ↓     ↓        ↓
 .csv   .ktr  .ktr    .sql
 .xlsx  dsa/  edw/   análisis
 .ods
```

## 📊 Carga DSA (Data Staging Area)

### 🎯 Transformación Principal

| Archivo | Descripción | Función |
|---------|-------------|---------|
| `carga_dsa.ktr` | **Transformación maestra** | Orquesta todas las cargas individuales del DSA |

### 📋 Transformaciones por Fuente

| Transformación | Tabla Destino | Fuente | Descripción |
|----------------|---------------|--------|-------------|
| `dsa_estudiante.ktr` | `dsa.estudiante` | `estudiante.csv` | Estudiantes con datos demográficos |
| `dsa_graduados.ktr` | `dsa.graduados` | `graduados.xlsx` | Registro de graduados |
| `dsa_matricula_aprb_repr.ktr` | `dsa.matricula_evaluacion` | `matricula_aprb_repr.csv` | Matrículas y evaluaciones |
| `dsa_facultades.ktr` | `dsa.facultades` | `facultades.csv` | Catálogo de facultades |
| `dsa_escuelas.ktr` | `dsa.escuelas` | `escuelas.csv` | Catálogo de escuelas |
| `dsa_carreras.ktr` | `dsa.carreras` | `carreras.ods` | Catálogo de carreras |
| `dsa_materia.ktr` | `dsa.materia` | `materia.xls` | Catálogo de materias |
| `dsa_proyectos.ktr` | `dsa.proyectos` | `proyectos.xls` | Proyectos de titulación |
| `dsa_titulo_carrera.ktr` | `dsa.titulo_carrera` | `titulo_carrera.ods` | Títulos académicos |
| `dsa_periodos.ktr` | `dsa.periodos` | `periodos.csv` | Períodos académicos |
| `dsa_sexo.ktr` | `dsa.sexo` | `sexo.csv` | Catálogo de sexo |
| `dsa_ciudades.ktr` | `dsa.ciudades` | `ciudades.csv` | Catálogo de ciudades |
| `dsa_provincias.ktr` | `dsa.provincias` | `provincias.csv` | Catálogo de provincias |

### 🌍 Fuentes Externas

| Transformación | Propósito |
|----------------|-----------|
| `carga_fuente_extranjeros.ktr` | Carga División Política Administrativa para estudiantes extranjeros |
| `cadga_dsa_pda_ec.ktr` | Carga específica de DPA Ecuador |

## 🏢 Carga EDW (Enterprise Data Warehouse)

### 📊 Dimensiones SCD (Slowly Changing Dimensions)

Todas las transformaciones implementan **Type 2 SCD** con versionado histórico:

| Transformación | Tabla EDW | Tipo SCD | Descripción |
|----------------|-----------|----------|-------------|
| `scd_d_estudiante.ktr` | `edw.d_estudiantes` | SCD Type 2 | Historial de cambios en datos de estudiantes |
| `scd_d_materia.ktr` | `edw.d_materia` | SCD Type 2 | Historial de materias académicas |
| `scd_d_periodo_acad.ktr` | `edw.d_periodo_acad` | SCD Type 2 | Historial de períodos académicos |
| `scd_d_proyecto.ktr` | `edw.d_proyecto` | SCD Type 2 | Historial de proyectos de titulación |
| `scd_d_titulo.ktr` | `edw.d_titulo` | SCD Type 2 | Historial de títulos académicos |
| `scd_d_ubi_acad.ktr` | `edw.d_ubi_acad` | SCD Type 2 | Historial de ubicaciones académicas |
| `scd_d_ubi_geo.ktr` | `edw.d_ubi_geo` | SCD Type 2 | Historial de ubicaciones geográficas |

### ⏰ Dimensiones Especiales

| Transformación | Descripción |
|----------------|-------------|
| `d_tiempo.ktr` | Genera dimensión de tiempo con fechas, períodos y jerarquías temporales |

### 📈 Tablas de Hechos

| Transformación | Tabla EDW | Descripción |
|----------------|-----------|-------------|
| `h_graduados.ktr` | `edw.h_graduados` | Hechos de graduaciones con métricas agregadas |
| `h_matricula_evaluacion.ktr` | `edw.h_matricula_evaluacion` | Hechos de matrículas y evaluaciones académicas |

## 🧪 Datos de Prueba (Dummies)

### Transformaciones de Datos de Testing

| Transformación | Propósito |
|----------------|-----------|
| `dumie_d_estudiante.ktr` | Genera registros dummy para pruebas de estudiantes |
| `dumie_d_materia.ktr` | Genera registros dummy para pruebas de materias |
| `dumie_d_periodo_acad.ktr` | Genera registros dummy para pruebas de períodos |
| `dumie_d_proyecto.ktr` | Genera registros dummy para pruebas de proyectos |
| `dumie_d_tiempo.ktr` | Genera registros dummy para pruebas de tiempo |
| `dumie_d_titulo.ktr` | Genera registros dummy para pruebas de títulos |
| `dumie_d_ubi_acad.ktr` | Genera registros dummy para pruebas de ubicación académica |
| `dumie_d_ubi_geo.ktr` | Genera registros dummy para pruebas de ubicación geográfica |

## 🚀 Orden de Ejecución Recomendado

### 1️⃣ Carga del Data Staging Area
```bash
# Ejecutar desde Spoon o línea de comandos
pan.sh -file=carga_dsa/carga_dsa.ktr -level=Basic
```

### 2️⃣ Carga de Dimensiones EDW (en orden de dependencias)
```bash
# 1. Dimensiones independientes
pan.sh -file=edw/d_tiempo.ktr -level=Basic
pan.sh -file=edw/scd_d_ubi_geo.ktr -level=Basic
pan.sh -file=edw/scd_d_ubi_acad.ktr -level=Basic
pan.sh -file=edw/scd_d_materia.ktr -level=Basic
pan.sh -file=edw/scd_d_periodo_acad.ktr -level=Basic
pan.sh -file=edw/scd_d_proyecto.ktr -level=Basic
pan.sh -file=edw/scd_d_titulo.ktr -level=Basic

# 2. Dimensiones dependientes
pan.sh -file=edw/scd_d_estudiante.ktr -level=Basic
```

### 3️⃣ Carga de Tablas de Hechos
```bash
# Ejecutar después de todas las dimensiones
pan.sh -file=edw/h_graduados.ktr -level=Basic
pan.sh -file=edw/h_matricula_evaluacion.ktr -level=Basic
```

### 4️⃣ Datos de Prueba (Opcional)
```bash
# Solo para entornos de desarrollo/testing
pan.sh -file=dumies/dumie_d_*.ktr -level=Basic
```

## ⚙️ Características Técnicas de las Transformaciones

### 🔄 SCD Type 2 Implementation

Todas las dimensiones implementan:
- **date_from**: Fecha de inicio de validez del registro
- **date_to**: Fecha de fin de validez del registro
- **version**: Número de versión del registro
- **etl_fecha_carga**: Timestamp de carga ETL

### 📋 Campos de Control ETL

Cada transformación incluye:
- **Logging completo**: Registro de performance y errores
- **Manejo de errores**: Steps de error handling
- **Validación de datos**: Data quality checks
- **Transformaciones de datos**: Limpieza y estandarización

### 🎯 Steps Comunes Utilizados

| Tipo de Step | Función |
|--------------|---------|
| **Text File Input** | Lectura de archivos CSV |
| **Excel Input** | Lectura de archivos Excel/ODS |
| **Table Input** | Lectura desde base de datos |
| **Table Output** | Escritura a base de datos |
| **Dimension Lookup/Update** | Implementación SCD |
| **Add Sequence** | Generación de keys secuenciales |
| **Calculator** | Cálculos y transformaciones |
| **Select Values** | Selección y mapeo de campos |
| **Filter Rows** | Filtrado de datos |
| **Sort Rows** | Ordenamiento para SCD |

## 🔧 Configuración y Requisitos

### Conexiones de Base de Datos Requeridas
- **DSA_Connection**: Conexión al esquema DSA (PostgreSQL)
- **EDW_Connection**: Conexión al esquema EDW (PostgreSQL)

### Variables de Entorno
```bash
# Rutas de archivos fuente
FUENTES_PATH=D:/bigdata/fuentes/
FUENTES_EXT_PATH=D:/bigdata/fuentes externas/

# Conexiones de base de datos
DSA_HOST=localhost
DSA_PORT=5432
DSA_DATABASE=bigdata_dsa
EDW_HOST=localhost
EDW_PORT=5432
EDW_DATABASE=bigdata_edw
```

### Memoria y Performance
```bash
# Configuración recomendada para Spoon/Pan
-Xms1024m -Xmx4096m -XX:MaxPermSize=256m
```

## 📊 Monitoreo y Logs

### Logs de Transformación
- **Trans Log**: Registro de ejecución general
- **Perf Log**: Métricas de performance por step
- **Step Log**: Logs detallados por step individual

### Métricas Clave
- **Lines Read**: Registros leídos
- **Lines Written**: Registros escritos
- **Lines Updated**: Registros actualizados
- **Lines Rejected**: Registros rechazados
- **Errors**: Cantidad de errores

## 🐛 Troubleshooting

### Problemas Comunes

1. **Error de conexión DB**
   - Verificar credenciales en conexiones
   - Confirmar que esquemas DSA/EDW existen

2. **Archivos no encontrados**
   - Verificar rutas en variables de entorno
   - Confirmar que archivos fuente existen

3. **Errores de SCD**
   - Verificar que tablas dimensión tienen estructura correcta
   - Confirmar campos de control SCD (date_from, date_to, version)

4. **Performance lenta**
   - Incrementar memoria heap (-Xmx)
   - Verificar índices en tablas de destino
   - Optimizar sorts y lookups

---

**Nota**: Todas las transformaciones están optimizadas para PostgreSQL y utilizan características específicas de Kettle/PDI 8.x o superior.