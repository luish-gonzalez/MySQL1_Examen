# 🏥 MediSistema - Examen MySQL I

## 📌 Descripción del Proyecto

Este proyecto corresponde al desarrollo de una base de datos en **MySQL** para la gestión de un centro de salud.

El sistema permite administrar:

* Médicos (titulares, interinos y sustitutos)
* Empleados
* Pacientes
* Especialidades médicas
* Consultas médicas (con control de horas)
* Sustituciones entre médicos
* Vacaciones (planificadas y disfrutadas)

El objetivo es centralizar la información y permitir el análisis mediante consultas SQL, eliminando errores manuales y mejorando la gestión operativa del centro de salud.

---

## 📁 Estructura del Repositorio

```
medisistema_examen/
├── README.md
└── almacenamiento/
    └── mysql/
        ├── ddl.sql
        ├── inserts.sql
        └── querys.sql
```

---

## 📄 Archivos del Proyecto

### 🔹 ddl.sql

Contiene la definición completa de la base de datos:

* Creación de tablas
* Claves primarias (PK)
* Claves foráneas (FK)
* Restricciones necesarias para mantener la integridad referencial

---

### 🔹 inserts.sql

Incluye datos de prueba realistas:

* Mínimo **10 registros por cada tabla**
* Información coherente entre médicos, empleados y pacientes
* Datos suficientes para validar todas las consultas

---

### 🔹 querys.sql

Contiene la resolución de las **15 consultas del examen**, organizadas de la siguiente forma:

* Número de consulta
* Enunciado completo
* Código SQL correspondiente

Las consultas permiten analizar:

* Pacientes por médico
* Horas de consulta
* Vacaciones
* Sustituciones
* Especialidades
* Distribución de carga médica

---

## ⚙️ Instrucciones de Ejecución

Ejecutar los scripts en el siguiente orden dentro de MySQL:

1️⃣ Crear la estructura de la base de datos:

```sql
SOURCE ddl.sql;
```

2️⃣ Insertar los datos de prueba:

```sql
SOURCE inserts.sql;
```

3️⃣ Ejecutar las consultas:

```sql
SOURCE querys.sql;
```

---

## 🧠 Consideraciones del Diseño

* Se utilizaron tipos de datos adecuados como `DATETIME` para permitir el cálculo de horas.
* Se modelaron correctamente las sustituciones mediante:

  * Médico sustituto
  * Médico reemplazado
  * Periodo de sustitución
* Las vacaciones incluyen:

  * Tipo: planificada / disfrutada
  * Fechas de inicio y fin
* Se garantiza la integridad referencial mediante claves foráneas.

---

## ✅ Cumplimiento de Requisitos

✔ Base de datos completamente funcional en MySQL
✔ Separación en archivos `ddl`, `inserts` y `querys`
✔ 15 consultas correctamente desarrolladas
✔ Datos de prueba suficientes y realistas
✔ Modelo que permite calcular horas, sustituciones y vacaciones

---

## 👨‍💻 Autor

Proyecto desarrollado por:
**Luis Hernán González Ordoñez**

---

## 🚀 Notas Finales

Este proyecto fue diseñado siguiendo buenas prácticas de modelado relacional y estructuración de scripts SQL, garantizando:

* Claridad
* Escalabilidad
* Facilidad de mantenimiento

---
