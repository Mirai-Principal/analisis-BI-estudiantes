# 🔍 KNIME Analytics Platform - Perfilado y Análisis de Calidad de Datos

Este directorio contiene todos los workflows de KNIME Analytics Platform para el perfilado automático, análisis de calidad y validación de las fuentes de datos del sistema académico.

## 📋 Descripción General

Los workflows de KNIME proporcionan análisis estadístico descriptivo, detección de anomalías, validación de integridad y generación de reportes de calidad de datos antes de los procesos ETL principales.

## 📁 Catálogo de Workflows

### 🎯 Workflow Principal de Perfilado

| Workflow | Descripción | Fuente de Datos | Última Modificación |
|----------|-------------|-----------------|-------------------|
| `flujo_perfilado_estudiante/` | **Workflow maestro** - Perfilado completo de datos de estudiantes con limpieza y validación | `estudiante.csv` + PostgreSQL | 2024-01-03 |

### 📊 Workflows de Perfilado por Entidad

| Workflow | Descripción | Fuente de Datos | Estado |
|----------|-------------|-----------------|--------|
| `perfilado_carreras/` | Análisis de calidad de catálogo de carreras académicas | Base de datos (tabla carreras) | ✅ Configurado |
| `graduados/` | Perfilado de datos de graduados y validación de integridad | `graduados.xlsx` | ✅ Configurado |
| `matricula_aprb_repr/` | Análisis de matrículas, aprobaciones y reprobaciones | `matricula_aprb_repr.csv` | ✅ Configurado |
| `materias/` | Perfilado de catálogo de materias académicas | `materia.xls` | ✅ Configurado |
| `facultades/` | Análisis de estructura de facultades | `facultades.csv` | ✅ Configurado |
| `escuelas/` | Perfilado de catálogo de escuelas | `escuelas.csv` | ✅ Configurado |
| `periodos/` | Análisis de períodos académicos | `periodos.csv` | ✅ Configurado |

### 🌍 Workflows de Datos Geográficos

| Workflow | Descripción | Fuente de Datos | Estado |
|----------|-------------|-----------------|--------|
| `d_ubi_geo/` | Perfilado completo de ubicaciones geográficas (países, provincias, cantones) | Dimensión geográfica EDW | ✅ Configurado |
| `ciudades/` | Análisis de catálogo de ciudades | `ciudades.csv` | ✅ Configurado |
| `provincias/` | Perfilado de catálogo de provincias | `provincias.csv` | ✅ Configurado |

## 🏗️ Arquitectura de Workflows

### Estructura Típica de Workflow KNIME

```
PostgreSQL Connector
    ↓
DB Query Reader / File Reader
    ↓
String Manipulation (Multi Column)
    ↓
String Replacer (Limpieza)
    ↓
Missing Value (Tratamiento de nulos)
    ↓
Statistics (Análisis descriptivo)
    ↓
DB Writer (Resultados)
```

### Nodos Comunes Utilizados

| Tipo de Nodo | Función | Uso en Workflows |
|--------------|---------|------------------|
| **PostgreSQL Connector** | Conexión a base de datos | Todos los workflows DB |
| **DB Query Reader** | Lectura desde BD | Workflows de dimensiones |
| **File Reader** | Lectura de archivos CSV/Excel | Workflows de fuentes |
| **Statistics** | Análisis estadístico descriptivo | Todos los workflows |
| **String Manipulation** | Transformación de strings | Limpieza de datos |
| **String Replacer** | Reemplazo de patrones | Estandarización |
| **Missing Value** | Tratamiento de valores nulos | Control de calidad |
| **DB Writer** | Escritura a base de datos | Persistencia de resultados |

## 🖥️ Ejecución desde KNIME Analytics Platform

### 🎯 Workflow Principal (Recomendado)

**Para análisis completo de estudiantes:**

1. **Abrir KNIME Analytics Platform**
2. **Importar workspace** → `File` → `Import KNIME Workflow...`
3. **Seleccionar carpeta** → `D:\bigdata\knime\flujo_perfilado_estudiante\`
4. **Configurar conexión PostgreSQL**:
   - Hacer doble clic en nodo "PostgreSQL Connector"
   - Configurar: Host, Port, Database name, Credentials
5. **Ejecutar workflow** → Clic derecho → `Execute`
6. **Revisar resultados** en nodos Statistics

### 📊 Ejecución de Workflows Específicos

#### 1️⃣ Para Datos de Graduados

1. **Abrir workflow** `graduados/`
2. **Verificar archivo** `graduados.xlsx` en `D:\bigdata\fuentes\`
3. **Configurar File Reader** si es necesario
4. **Ejecutar workflow**
5. **Revisar estadísticas** generadas

#### 2️⃣ Para Análisis de Carreras

1. **Abrir workflow** `perfilado_carreras/`
2. **Configurar conexión** PostgreSQL
3. **Verificar query SQL** en DB Query Reader
4. **Ejecutar workflow**
5. **Revisar resultados** de limpieza y estadísticas

#### 3️⃣ Para Datos Geográficos

1. **Abrir workflow** `d_ubi_geo/`
2. **Verificar conexión** a dimensión geográfica EDW
3. **Ejecutar análisis** completo
4. **Generar reportes** de calidad

## 📊 Tipos de Análisis Realizados

### 🔍 Análisis Estadístico Descriptivo

Cada workflow genera:

| Métrica | Descripción | Aplicación |
|---------|-------------|------------|
| **Count** | Número total de registros | Verificación de completitud |
| **Missing** | Valores nulos/faltantes | Control de calidad |
| **Unique** | Valores únicos | Validación de duplicados |
| **Min/Max** | Valores mínimo y máximo | Detección de outliers |
| **Mean/Median** | Medidas de tendencia central | Análisis numérico |
| **Std Dev** | Desviación estándar | Variabilidad de datos |

### 🧹 Limpieza y Transformación

Los workflows incluyen:

- **Estandarización de strings**: Mayúsculas/minúsculas consistentes
- **Eliminación de espacios**: Trimming automático
- **Reemplazo de caracteres especiales**: Normalización de texto
- **Tratamiento de valores nulos**: Estrategias de imputación
- **Validación de formatos**: Fechas, códigos, identificadores

### ✅ Validaciones de Integridad

- **Claves primarias**: Verificación de unicidad
- **Claves foráneas**: Validación de referencias
- **Reglas de negocio**: Consistencia de datos académicos
- **Rangos de valores**: Validación de dominios
- **Patrones de datos**: Verificación de formatos esperados

## 🔧 Configuración de Workflows

### Conexión a PostgreSQL

**En cada workflow que use base de datos:**

1. **Nodo PostgreSQL Connector**:
   - **Database Driver**: `PostgreSQL`
   - **Server**: `localhost` (o IP del servidor)
   - **Port**: `5432`
   - **Database name**: `bigdata_dsa` o `bigdata_edw`
   - **Authentication**: Username/Password
   - **Timezone**: `America/Guayaquil`

### Configuración de File Readers

**Para archivos CSV:**
- **Field delimiter**: `;` (punto y coma)
- **Quote character**: `\"`
- **Encoding**: `UTF-8`
- **Has column headers**: ✅ Activado

**Para archivos Excel:**
- **Sheet selection**: Primera hoja o por nombre
- **Read column headers**: ✅ Activado
- **Skip first lines**: 0 (normalmente)

### Variables de Workflow

```
# Rutas de archivos
fuentes_path = D:/bigdata/fuentes/
resultados_path = D:/bigdata/knime/resultados/

# Conexión DB
db_host = localhost
db_port = 5432
db_name = bigdata_dsa
```

## 📈 Interpretación de Resultados

### 🔍 Nodos Statistics

**Vista de resultados típica:**

| Campo | Registros | Nulos | Únicos | Tipo Detectado | Observaciones |
|-------|-----------|-------|--------|----------------|---------------|
| cedula | 15,423 | 0 | 15,420 | String | 3 duplicados detectados |
| nombres | 15,423 | 12 | 14,890 | String | 12 valores faltantes |
| fecha_nac | 15,423 | 45 | 8,234 | Date | 45 fechas inválidas |
| sexo | 15,423 | 0 | 2 | String | Valores: MAS, FEM |

### 🚨 Indicadores de Calidad

**Semáforo de calidad por campo:**

- 🟢 **Verde**: < 1% valores nulos, sin duplicados
- 🟡 **Amarillo**: 1-5% valores nulos, duplicados menores
- 🔴 **Rojo**: > 5% valores nulos, duplicados significativos

### 📋 Reportes Generados

Cada workflow puede generar:

1. **Reporte de Estadísticas**: Métricas descriptivas por campo
2. **Reporte de Calidad**: Indicadores de completitud e integridad
3. **Reporte de Anomalías**: Valores atípicos y errores detectados
4. **Reporte de Duplicados**: Registros duplicados identificados

## 🔄 Integración con Proceso ETL

### Secuencia Recomendada

```
1. Perfilado KNIME (Este paso)
   ↓
2. Corrección de fuentes
   ↓
3. Transformaciones Kettle DSA
   ↓
4. Validación post-carga
   ↓
5. Transformaciones Kettle EDW
```

### Retroalimentación al ETL

Los resultados de KNIME informan:

- **Reglas de transformación** en Kettle
- **Validaciones adicionales** requeridas
- **Estrategias de limpieza** de datos
- **Manejo de excepciones** en el ETL

## 🚨 Problemas Comunes y Soluciones

### En KNIME Analytics Platform

1. **Workflow no ejecuta**:
   - Verificar que todos los nodos estén configurados (sin ❌)
   - Comprobar conexiones de base de datos
   - Revisar rutas de archivos

2. **Error de conexión DB**:
   - **PostgreSQL Connector** → Configurar credenciales
   - Verificar que PostgreSQL esté ejecutándose
   - Comprobar firewall y permisos

3. **Archivo no encontrado**:
   - Verificar ruta en **File Reader**
   - Comprobar permisos de lectura
   - Confirmar nombre exacto del archivo

4. **Errores de encoding**:
   - **File Reader** → Advanced → Encoding: `UTF-8`
   - Verificar caracteres especiales en fuentes

### Optimización de Performance

1. **Memory settings**:
   - KNIME → File → Preferences → KNIME → Memory Policy
   - Incrementar heap size si es necesario

2. **Parallel execution**:
   - Workflow → Configure → Flow Variables → Parallelization

3. **Data sampling**:
   - Usar **Row Sampling** para datasets grandes
   - Validar lógica antes de procesar todo el dataset

## 📅 Mantenimiento de Workflows

### Tareas Regulares

- **Actualizar conexiones**: Cuando cambien credenciales DB
- **Validar rutas**: Al mover archivos fuente
- **Revisar estadísticas**: Comparar con ejecuciones anteriores
- **Documentar cambios**: Actualizar descripciones de workflows

### Versionado

- **Exportar workflows**: `File` → `Export KNIME Workflow...`
- **Backup regular**: Copiar carpeta completa `/knime/`
- **Control de cambios**: Documentar modificaciones importantes

---

**💡 Tip**: Ejecuta los workflows de KNIME después de cada actualización de archivos fuente y antes de los procesos ETL para garantizar la calidad de los datos.