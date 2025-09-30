# 🎯 Jobs ETL - Orquestación de Procesos Kettle

Este directorio contiene todos los jobs (`.kjb`) de Pentaho Data Integration que orquestan y coordinan la ejecución de las transformaciones ETL del sistema de data warehouse académico.

## 📋 Descripción General

Los jobs son workflows que controlan la ejecución secuencial y condicional de transformaciones (`.ktr`), manejando dependencias, control de errores y logging centralizado para todo el proceso ETL.

## 📁 Catálogo de Jobs

### 🏗️ Jobs Maestros (Orquestación Principal)

| Job | Descripción | Alcance | Dependencias |
|-----|-------------|---------|--------------|
| `carga_edw_global.kjb` | **Job maestro principal** - Orquesta toda la carga del EDW | EDW completo | DSA cargado |
| `carga_dsa_job.kjb` | **Job maestro DSA** - Orquesta la carga completa del Data Staging Area | DSA completo | Archivos fuente |

### 📊 Jobs Específicos de DSA (Data Staging Area)

| Job | Descripción | Tablas Involucradas |
|-----|-------------|-------------------|
| `carga_dsa_h_graduados_job.kjb` | Orquesta carga específica de datos de graduados al DSA | `dsa.graduados` |
| `carga_dsa_h_matricula_evaluacion_job.kjb` | Orquesta carga específica de matrículas y evaluaciones al DSA | `dsa.matricula_evaluacion` |

### 🏢 Jobs Específicos de EDW (Enterprise Data Warehouse)

| Job | Descripción | Tablas Involucradas |
|-----|-------------|-------------------|
| `carga_edw_h_graduados.kjb` | Orquesta carga de tabla de hechos de graduados | `edw.h_graduados` |
| `carga_edw_h_matricula_evaluacion.kjb` | Orquesta carga de tabla de hechos de matrículas y evaluaciones | `edw.h_matricula_evaluacion` |

### 🧪 Jobs de Datos de Prueba

| Job | Descripción | Propósito |
|-----|-------------|-----------|
| `carga_edw_dumies.kjb` | Orquesta carga de datos dummy/prueba en todas las dimensiones del EDW | Testing y desarrollo |

## 🏗️ Arquitectura de Jobs

### Jerarquía de Ejecución

```
carga_edw_global.kjb (MAESTRO)
├── carga_dsa_job.kjb
│   ├── carga_dsa_h_graduados_job.kjb
│   └── carga_dsa_h_matricula_evaluacion_job.kjb
└── EDW Jobs
    ├── carga_edw_h_graduados.kjb
    └── carga_edw_h_matricula_evaluacion.kjb

carga_edw_dumies.kjb (INDEPENDIENTE)
└── Todas las transformaciones dummy
```

### Flujo de Datos por Capas

```
1. FUENTES (CSV/Excel/ODS)
   ↓
2. DSA JOBS → carga_dsa_job.kjb
   ├── carga_dsa_h_graduados_job.kjb
   └── carga_dsa_h_matricula_evaluacion_job.kjb
   ↓
3. EDW JOBS → carga_edw_global.kjb
   ├── Dimensiones SCD (automático)
   ├── carga_edw_h_graduados.kjb
   └── carga_edw_h_matricula_evaluacion.kjb
   ↓
4. DATA MARTS (SQL Analytics)
```

## 🖥️ Ejecución desde Spoon (Interfaz Gráfica)

### 🎯 Ejecución Completa (Recomendada)

**Para cargar todo el sistema desde cero:**

1. **Abrir Spoon** (Pentaho Data Integration)
2. **Abrir job** → Navegar a `D:\bigdata\jobs\carga_edw_global.kjb`
3. **Verificar conexiones** de base de datos en el panel izquierdo
4. **Ejecutar job** → Hacer clic en el botón **▶️ Run** o presionar **F9**
5. **Monitorear ejecución** en la pestaña "Execution Results"
6. **Revisar logs** en la pestaña "Logging" para verificar el progreso

**Este job ejecuta automáticamente:**
- Todo el proceso DSA
- Todas las dimensiones EDW con SCD
- Todas las tablas de hechos EDW
- Validaciones y logging completo

### 📊 Ejecución por Capas (Manual)

#### 1️⃣ Carga DSA Únicamente

1. **Abrir** `carga_dsa_job.kjb` en Spoon
2. **Verificar** que los archivos fuente están en `D:\bigdata\fuentes\`
3. **Ejecutar** → Botón **▶️ Run**
4. **Verificar** en logs que todas las transformaciones DSA se ejecutaron exitosamente

#### 2️⃣ Cargas DSA Específicas

**Para graduados únicamente:**
1. **Abrir** `carga_dsa_h_graduados_job.kjb`
2. **Verificar** archivo `graduados.xlsx` existe
3. **Ejecutar** job
4. **Verificar** carga en tabla `dsa.graduados`

**Para matrículas y evaluaciones:**
1. **Abrir** `carga_dsa_h_matricula_evaluacion_job.kjb`
2. **Verificar** archivo `matricula_aprb_repr.csv` existe
3. **Ejecutar** job
4. **Verificar** carga en tabla `dsa.matricula_evaluacion`

#### 3️⃣ Cargas EDW Específicas

**Para tabla de hechos de graduados:**
1. **Abrir** `carga_edw_h_graduados.kjb`
2. **Verificar** que DSA está cargado y dimensiones existen
3. **Ejecutar** job
4. **Verificar** carga en tabla `edw.h_graduados`

**Para tabla de hechos de matrículas:**
1. **Abrir** `carga_edw_h_matricula_evaluacion.kjb`
2. **Verificar** que todas las dimensiones están cargadas
3. **Ejecutar** job
4. **Verificar** carga en tabla `edw.h_matricula_evaluacion`

### 🧪 Datos de Prueba

**Para generar datos de testing:**
1. **Abrir** `carga_edw_dumies.kjb` en Spoon
2. **Verificar** que esquema EDW existe
3. **Ejecutar** job
4. **Verificar** que se generaron registros dummy en todas las dimensiones

## ⚙️ Configuración en Spoon

### 📋 Job Entries Típicos

Cada job puede contener:

| Tipo de Entry | Función | Identificación Visual |
|---------------|---------|---------------------|
| **START** | Punto de inicio del job | Círculo verde |
| **Transformation** | Ejecuta transformaciones .ktr | Rectángulo con engranaje |
| **Job** | Ejecuta otros jobs .kjb | Rectángulo con flecha |
| **SQL** | Ejecuta scripts SQL | Rectángulo con "SQL" |
| **Check DB Connection** | Verifica conexiones | Ícono de base de datos |
| **Set Variables** | Define variables del job | Rectángulo con "V" |
| **Mail** | Notificaciones por email | Ícono de sobre |
| **Write to Log** | Registra mensajes | Ícono de lápiz |
| **Evaluate** | Evaluación condicional | Rombo amarillo |
| **Abort** | Termina ejecución | Octágono rojo |
| **SUCCESS** | Finalización exitosa | Círculo verde con check |

### 🔗 Tipos de Conexiones (Hops)

En el diseñador visual de Spoon:

| Tipo | Color | Descripción |
|------|-------|-------------|
| **Inconditional** | Negro | Ejecuta siempre |
| **On Success** | Verde | Solo si anterior fue exitoso |
| **On Error** | Rojo | Solo si anterior falló |
| **On Evaluation** | Azul | Basado en condiciones |

### 📊 Panel de Monitoreo

Durante la ejecución en Spoon:

1. **Execution Results Tab**:
   - Estado de cada job entry (Success/Error/Running)
   - Tiempo de ejecución por entry
   - Número de registros procesados

2. **Logging Tab**:
   - Logs detallados en tiempo real
   - Mensajes de error específicos
   - Información de debug

3. **Metrics Tab**:
   - Performance de cada componente
   - Memoria utilizada
   - Tiempo transcurrido

## 🔧 Configuración Previa Requerida

### En Spoon - Conexiones de Base de Datos

**Antes de ejecutar cualquier job:**

1. **Abrir Spoon**
2. **Panel izquierdo** → Expandir "Database connections"
3. **Configurar conexiones**:
   
   **Conexión DSA:**
   - **Connection Name**: `DSA_Connection`
   - **Connection Type**: `PostgreSQL`
   - **Host Name**: `localhost`
   - **Database Name**: `bigdata_dsa`
   - **Port Number**: `5432`
   - **User Name**: `[tu_usuario]`
   - **Password**: `[tu_contraseña]`
   
   **Conexión EDW:**
   - **Connection Name**: `EDW_Connection`
   - **Connection Type**: `PostgreSQL`
   - **Host Name**: `localhost`
   - **Database Name**: `bigdata_edw`
   - **Port Number**: `5432`
   - **User Name**: `[tu_usuario]`
   - **Password**: `[tu_contraseña]`

4. **Test connections** para verificar conectividad

### Verificación de Prerrequisitos

**Antes de ejecutar jobs DSA:**
- ✅ Archivos fuente en `D:\bigdata\fuentes\` y `D:\bigdata\fuentes externas\`
- ✅ Esquema `dsa` creado en PostgreSQL
- ✅ Permisos de lectura en carpetas de archivos

**Antes de ejecutar jobs EDW:**
- ✅ DSA completamente cargado
- ✅ Esquema `edw` con estructura ROLAP creada
- ✅ Todas las transformaciones SCD disponibles en `D:\bigdata\tranformaciones\`

## 🔍 Interpretación de Resultados en Spoon

### Estados de Ejecución

| Ícono | Estado | Significado |
|-------|--------|------------|
| 🟢 | Success | Job entry ejecutado exitosamente |
| 🔴 | Error | Job entry falló - revisar logs |
| 🟡 | Running | Job entry ejecutándose actualmente |
| ⚫ | Not Started | Job entry aún no ejecutado |
| 🔵 | Finished | Job completado (puede ser éxito o error) |

### Métricas Importantes

**En la pestaña Execution Results:**
- **Elapsed time**: Tiempo total de ejecución
- **Errors**: Número de errores encontrados
- **Result**: TRUE/FALSE para cada job entry

**En la pestaña Logging:**
- **ERROR**: Mensajes críticos que requieren atención
- **WARN**: Advertencias que no detienen la ejecución
- **INFO**: Información general del proceso
- **DEBUG**: Información detallada para troubleshooting

## 🚨 Solución de Problemas Comunes

### En Spoon - Diagnóstico Visual

1. **Job entry en rojo**:
   - Hacer **clic derecho** → "View job entry error details"
   - Revisar **Logging tab** para mensaje específico
   - Verificar **configuración del entry**

2. **Connection errors**:
   - **Database connections** → Clic derecho → "Edit"
   - **Test connection** para verificar
   - Revisar **firewall y servicios** de PostgreSQL

3. **File not found**:
   - Verificar **rutas de archivos** en transformaciones
   - Confirmar **permisos de lectura** en Windows
   - Usar **rutas absolutas** si es necesario

4. **Memory issues**:
   - **Spoon** → Tools → Options → Memory settings
   - Incrementar **Maximum memory**
   - Cerrar **otras aplicaciones** pesadas

### Validación Post-Ejecución

**Después de ejecutar jobs:**

1. **Verificar en PostgreSQL**:
   - Abrir pgAdmin o cliente SQL
   - Verificar **row counts** en tablas cargadas
   - Revisar **últimos timestamps** de carga

2. **En Spoon**:
   - **Execution Results** → Todos en verde
   - **Metrics** → Tiempos razonables
   - **Logging** → Sin mensajes ERROR

---

**💡 Tip**: Siempre ejecuta primero `carga_dsa_job.kjb` antes que cualquier job EDW, y usa `carga_edw_global.kjb` para procesos automáticos completos.