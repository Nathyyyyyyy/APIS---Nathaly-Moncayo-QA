# Proyecto de Pruebas API - PetStore con Karate Framework

![Karate](https://img.shields.io/badge/Karate-1.5.0-green)
![Maven](https://img.shields.io/badge/Maven-3.9.1-red)
![Java](https://img.shields.io/badge/Java-11-blue)
![License](https://img.shields.io/badge/License-MIT-yellow)

Proyecto de automatizacion de pruebas API REST para PetStore Swagger utilizando Karate Framework.

## Descripcion

Este proyecto implementa pruebas automatizadas para la API de [PetStore Swagger](https://petstore.swagger.io/), cubriendo los siguientes escenarios:

1. Anadir una mascota a la tienda
2. Consultar la mascota por ID
3. Actualizar nombre y estatus a "sold"
4. Consultar mascota por estatus

## Inicio Rapido

### Requisitos Previos

- **Java JDK**: 11 (compatible con 8 y 17)
- **Maven**: 3.9.1 o superior
- **IDE**: IntelliJ IDEA (recomendado) o cualquier IDE compatible
- **Conexión a Internet**: Para acceder a la API de PetStore

### Instalación

```bash
# Clonar el repositorio
git clone [URL_DEL_REPOSITORIO]
cd proyecto-karate

# Instalar dependencias
mvn clean install
```

### Ejecución de Pruebas

```bash
# Ejecutar todas las pruebas
mvn clean test

# Ejecutar solo pruebas de PetStore
mvn test -Dtest=PetStoreRunner

# Ejecutar un escenario específico por tag
mvn test -Dtest=PetStoreRunner -Dkarate.options="--tags @addPet"
```

### Visualizar Reportes

Después de la ejecución, los reportes HTML se generan automáticamente:

```bash
# Windows
Invoke-Item target\karate-reports\karate-summary.html

# Linux/Mac
open target/karate-reports/karate-summary.html
```

## Estructura del Proyecto

```
proyecto-karate/
├── README.md                          # Este archivo
├── README.txt                         # Instrucciones detalladas paso a paso
├── conclusiones.txt                   # Hallazgos y conclusiones del ejercicio
├── pom.xml                            # Configuracion Maven
├── .gitignore                         # Archivos ignorados por Git
└── src/
    └── test/
        └── java/
            ├── karate-config.js       # Configuracion global
            └── examples/
                └── petstore/
                    ├── PetStoreRunner.java      # Runner de pruebas
                    ├── petstore.feature         # Escenarios de prueba
                    └── data/
                        └── pet-data.json        # Datos parametrizados
```

## Escenarios de Prueba

### Escenario 1: Anadir Mascota
- **Endpoint**: `POST /v2/pet`
- **Validaciones**: Status 200, ID correcto, nombre correcto

### Escenario 2: Consultar por ID
- **Endpoint**: `GET /v2/pet/{petId}`
- **Validaciones**: Status 200, datos de la mascota

### Escenario 3: Actualizar Mascota
- **Endpoint**: `PUT /v2/pet`
- **Validaciones**: Nombre actualizado, status = "sold"

### Escenario 4: Consultar por Status
- **Endpoint**: `GET /v2/pet/findByStatus`
- **Validaciones**: Mascota encontrada con status "sold"

## Tags Disponibles

- `@addPet` - Añadir mascota
- `@getPetById` - Consultar por ID
- `@updatePet` - Actualizar mascota
- `@getPetByStatus` - Consultar por estatus

## Reportes

Los reportes se generan en `target/karate-reports/`:

- `karate-summary.html` - Reporte principal
- `karate-timeline.html` - Linea de tiempo
- `examples.petstore.petstore.html` - Reporte detallado
- `karate-summary-json.txt` - Formato JSON/Cucumber

## Configuracion

### Modificar Datos de Prueba

Editar el archivo `src/test/java/examples/petstore/data/pet-data.json`:

```json
[
  {
    "id": 12345,
    "name": "Max",
    "status": "available",
    "updatedName": "Max Actualizado",
    "updatedStatus": "sold"
  }
]
```

## Documentacion

- **README.txt**: Instrucciones completas paso a paso
- **conclusiones.txt**: Hallazgos tecnicos y analisis detallado
- [Documentacion de Karate](https://karatelabs.github.io/karate/)
- [PetStore API](https://petstore.swagger.io/)

## Tecnologias

- **Karate Framework** 1.5.0 - Framework de pruebas API
- **JUnit 5** - Motor de ejecucion de pruebas
- **Maven** - Gestion de dependencias
- **Java 11** - Lenguaje de programacion

## Caracteristicas

- Parametrizacion con JSON
- Reportes HTML automaticos
- Ejecucion selectiva con tags
- Logs detallados de entrada/salida
- Validaciones exhaustivas
- Sintaxis Gherkin legible

## Contribuciones

Este es un proyecto de evaluacion tecnica. Para uso educativo y de referencia.

## Licencia

MIT License - Libre para uso educativo y profesional

## Autor

**Nathaly Moncayo**

Proyecto desarrollado como parte de una evaluacion tecnica de automatizacion de pruebas API.

## Soporte

Para mas detalles, consultar:
- `README.txt` - Instrucciones paso a paso
- `conclusiones.txt` - Analisis tecnico completo

---

**Proyecto completo y listo para evaluacion**

