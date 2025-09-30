# 📊 Scripts SQL - Enterprise Data Warehouse

Este directorio contiene todos los scripts SQL necesarios para la creación, mantenimiento y análisis del Enterprise Data Warehouse (EDW) del sistema académico.

## 📁 Estructura de Archivos

### 🏗️ Creación del EDW

| Script | Descripción |
|--------|-------------|
| `edw rolap.sql` | **Script principal** - Crea toda la estructura del EDW con esquema dimensional ROLAP |

### 📊 Dimensiones (Tablas de Dimensión)

| Script | Tabla Destino | Descripción |
|--------|---------------|-------------|
| `d_estudiante.sql` | `edw.d_estudiantes` | Carga dimensión de estudiantes con datos demográficos |
| `d_materia.sql` | `edw.d_materia` | Carga dimensión de materias académicas |
| `d_periodo_acad.sql` | `edw.d_periodo_acad` | Carga dimensión de períodos académicos |
| `d_proyecto.sql` | `edw.d_proyecto` | Carga dimensión de proyectos de titulación |
| `d_tiempo.sql` | `edw.d_tiempo` | Carga dimensión temporal (fechas, años, semestres) |
| `d_titulo.sql` | `edw.d_titulo` | Carga dimensión de títulos y carreras |
| `d_ubi_acad.sql` | `edw.d_ubi_acad` | Carga dimensión de ubicación académica (facultades, escuelas, carreras) |

### 📈 Hechos (Tablas de Hechos)

| Script | Tabla Destino | Descripción |
|--------|---------------|-------------|
| `h_graduados.sql` | `edw.h_graduados` | Carga tabla de hechos de graduaciones |
| `h_matricula_evaluacion.sql` | `edw.h_matricula_evaluacion` | Carga tabla de hechos de matrículas y evaluaciones |

### 📊 Análisis y KPIs

| Script | Propósito | Tipo de Análisis |
|--------|-----------|------------------|
| `cube y grouping.sql` | **Análisis OLAP multidimensional** | ROLLUP/CUBE por ubicación académica y geográfica |
| `kpi cant estud x sexo x pais x provincia.sql` | KPI de estudiantes por demografía | Análisis demográfico básico |

#### 🔍 Consultas Específicas en `cube y grouping.sql`

1. **Estudiantes por Ubicación Académica y Evaluación**
   - Análisis ROLLUP por: Facultad → Escuela → Carrera → Evaluación
   - Genera tabla: `ddm.agg_rollup`

2. **Estudiantes por Ubicación Geográfica**
   - Análisis ROLLUP por: País → Provincia → Cantón → Parroquia
   - Genera tabla: `ddm.agg_estud_por_ubi_geo`

3. **Graduados por Ubicación Geográfica**
   - Análisis ROLLUP de graduados por geografía
   - Genera tabla: `ddm.agg_graduados_por_ubi_geo`

4. **Tasa de Repitencia por Ubicación Académica**
   - Calcula porcentajes de repitencia
   - Genera tabla: `ddm.agg_taza_repitencia`

### 🛠️ Mantenimiento y Utilidades

| Script | Propósito | Uso |
|--------|-----------|-----|
| `truncate_edw.sql` | **Limpieza completa del EDW** | Vacía todas las tablas y reinicia secuencias |
| `replace column con aux.sql` | Modificación de estructura de columnas | Cambio de tipos de datos |
| `transaccion desactivar integridad.sql` | Desactivar restricciones temporalmente | Para cargas masivas de datos |

### 🧪 Testing y Desarrollo

| Script | Propósito |
|--------|-----------|
| `d_periodo_acad test.sql` | Versión de prueba de carga de períodos académicos |
| `test llenar fact.sql` | Script de prueba para llenar tablas de hechos |
| `tabla equivalente dpa.sql` | Creación de tabla equivalente para DPA |

## 🚀 Orden de Ejecución Recomendado

### 1️⃣ Creación Inicial
```sql
-- 1. Crear estructura del EDW
\i edw_rolap.sql
```

### 2️⃣ Carga de Dimensiones (en orden)
```sql
-- 2. Cargar dimensiones base
\i d_tiempo.sql
\i d_ubi_acad.sql
\i d_materia.sql
\i d_periodo_acad.sql
\i d_proyecto.sql
\i d_titulo.sql
\i d_estudiante.sql  -- Al final porque depende de d_ubi_geo
```

### 3️⃣ Carga de Hechos
```sql
-- 3. Cargar tablas de hechos
\i h_graduados.sql
\i h_matricula_evaluacion.sql
```

### 4️⃣ Análisis y KPIs
```sql
-- 4. Generar análisis y agregados
\i cube y grouping.sql
\i kpi cant estud x sexo x pais x provincia.sql
```

## 🔍 Consultas de Ejemplo

### Estudiantes por Sexo y País
```sql path=D:\bigdata\sql\kpi cant estud x sexo x pais x provincia.sql start=1
--cantidad de estudiantes matriculuados por sexo y ubicacion geo (procedencia
select sexo, pais, provincia, count(id_estudiante) as cantidad_estudiante
from edw.d_estudiantes as d_estud
join edw.d_ubi_geo d_ubi ON d_ubi.id_ubi_geo = d_estud.id_ubi_geo 
group by sexo, pais, provincia
```

### Análisis con ROLLUP
```sql path=D:\bigdata\sql\cube y grouping.sql start=6
select 
	case
		when grouping(d_ubi_acad.facultad) = 1 then 'Total: '
		else coalesce(d_ubi_acad.facultad, 'ND')
	end
	as facultad,
	case
		when grouping(d_ubi_acad.escuela) = 1 then 'Total: '
		else coalesce(d_ubi_acad.escuela, 'ND')
	end
	as escuela,
	count(d_estud.id_estudiante) as cantidad_estudiante
from edw.d_estudiantes as d_estud
join edw.h_matricula_evaluacion as matricula ON matricula.id_estudiante = d_estud.id_estudiante
join edw.d_ubi_acad ON d_ubi_acad.id_ubi_acad = matricula.id_ubi_acad
group by rollup( d_ubi_acad.facultad,  d_ubi_acad.escuela)
```

## 🧹 Limpieza del EDW

Para limpiar completamente el EDW (⚠️ **CUIDADO: Elimina todos los datos**):
```sql
\i truncate_edw.sql
```

Este script:
- Vacía todas las tablas con `TRUNCATE CASCADE`
- Reinicia todas las secuencias a 0
- Mantiene la estructura intacta

## 📋 Funciones OLAP Utilizadas

- **ROLLUP**: Genera subtotales jerárquicos
- **CUBE**: Genera todas las combinaciones posibles de agrupación
- **GROUPING**: Identifica filas de resumen generadas por ROLLUP/CUBE
- **COALESCE**: Maneja valores NULL en agregaciones

## 🔗 Dependencias

### Esquemas Requeridos
- **`dsa`**: Data Staging Area (datos fuente procesados)
- **`edw`**: Enterprise Data Warehouse (destino final)
- **`ddm`**: Data Marts dimensionales (agregados)

### Tablas Fuente (DSA)
- `dsa.estudiante`
- `dsa.graduados` 
- `dsa.sexo`
- `dsa.ubi_geo`

## ⚡ Tips de Performance

1. **Orden de carga**: Siempre cargar dimensiones antes que hechos
2. **Índices**: El script `edw_rolap.sql` incluye índices optimizados
3. **Integridad**: Usar `transaccion desactivar integridad.sql` solo durante cargas masivas
4. **Análisis**: Ejecutar consultas OLAP después de cargas completas

---

**Nota**: Todos los scripts están optimizados para PostgreSQL y utilizan características específicas como secuencias SERIAL y funciones OLAP avanzadas.