================================================================================
                        PROYECTO DE PRUEBAS API - PETSTORE
                        FRAMEWORK: KARATE

                        ELABORADO POR: Nathaly Moncayo
                        FECHA: Enero 2026
================================================================================

INSTRUCCIONES PASO A PASO PARA LA EJECUCION

================================================================================
1. REQUISITOS PREVIOS Y VERSIONES DE TECNOLOGIAS
-----------------------------------------------

   - Java JDK: 11 (tambien compatible con JDK 8 y 17)
   - Maven: 3.9.1 o superior (version actual del proyecto funciona con 3.6+)
   - IDE: IntelliJ IDEA 2025.3.1 (o cualquier version reciente)
   - Karate Framework: 1.5.0
   - Sistema Operativo: Windows, Linux o macOS
   - Conexion a Internet: Requerida para acceder a la API de PetStore

   VERIFICAR VERSIONES:
   --------------------
   Abrir terminal/PowerShell y ejecutar:

   java -version
   (Deberia mostrar Java 11 o compatible)

   mvn -version
   (Deberia mostrar Maven 3.9.1 o superior)

========================================================================================
2. ESTRUCTURA DEL PROYECTO
------------------------

   proyecto-karate/
   ├── pom.xml                                    (Configuracion Maven)
   ├── README.txt                                 (Este archivo)
   ├── conclusiones.txt                           (Hallazgos y conclusiones)
   └── src/
       └── test/
           └── java/
               ├── karate-config.js               (Configuracion global de Karate)
               ├── logback-test.xml               (Configuracion de logs)
               └── examples/
                   ├── ExamplesTest.java          (Runner principal)
                   └── petstore/
                       ├── PetStoreRunner.java    (Runner especifico de PetStore)
                       ├── petstore.feature       (Escenarios de prueba)
                       └── data/
                           └── pet-data.json      (Datos parametrizados)

================================================================================
3. DESCARGAR Y PREPARAR EL PROYECTO
----------------------------------

   a) Clonar el repositorio desde GitHub:
      git clone [URL_DEL_REPOSITORIO]
      cd proyecto-karate

   b) O si ya tienes el proyecto descargado:
      Abrir terminal en la carpeta raiz del proyecto

================================================================================
4. INSTALACION DE DEPENDENCIAS
----------------------------

   Ejecutar en terminal:

   mvn clean install

   Este comando:
   - Descarga todas las dependencias de Karate
   - Compila el proyecto
   - Prepara el entorno de pruebas

================================================================================
5. EJECUCION DE LAS PRUEBAS
-------------------------

   OPCION 1: Ejecutar TODAS las pruebas del proyecto
   --------------------------------------------------
   mvn clean test

   OPCION 2: Ejecutar SOLO las pruebas de PetStore
   ------------------------------------------------
   mvn test -Dtest=PetStoreRunner

   OPCION 3: Ejecutar desde IntelliJ IDEA
   ---------------------------------------
   a) Abrir el proyecto en IntelliJ IDEA
   b) Navegar a: src/test/java/examples/petstore/PetStoreRunner.java
   c) Click derecho en el archivo
   d) Seleccionar "Run 'PetStoreRunner'"

   OPCION 4: Ejecutar un escenario especifico por tag
   ---------------------------------------------------
   mvn test -Dtest=PetStoreRunner -Dkarate.options="--tags @addPet"

   Tags disponibles:
   - @addPet         : Anadir mascota a la tienda
   - @getPetById     : Consultar mascota por ID
   - @updatePet      : Actualizar nombre y estatus
   - @getPetByStatus : Consultar por estatus "sold"

================================================================================
6. ESCENARIOS DE PRUEBA IMPLEMENTADOS
------------------------------------

   ESCENARIO 1: Anadir una mascota a la tienda
   - Endpoint: POST /v2/pet
   - Datos de entrada: ID, nombre, categoria, estatus (desde pet-data.json)
   - Validaciones: Status 200, ID correcto, nombre correcto, estatus correcto

   ESCENARIO 2: Consultar la mascota por ID
   - Endpoint: GET /v2/pet/{petId}
   - Datos de entrada: ID de la mascota
   - Validaciones: Status 200, datos coinciden con la mascota creada

   ESCENARIO 3: Actualizar nombre y estatus a "sold"
   - Endpoint: PUT /v2/pet
   - Datos de entrada: ID, nuevo nombre, nuevo estatus
   - Validaciones: Status 200, nombre actualizado, estatus = "sold"

   ESCENARIO 4: Consultar mascota por estatus
   - Endpoint: GET /v2/pet/findByStatus?status=sold
   - Datos de entrada: status = "sold"
   - Validaciones: Status 200, mascota encontrada en la lista

================================================================================
7. UBICACION DE LOS REPORTES
--------------------------

   Despues de ejecutar las pruebas, los reportes se generan automaticamente en:

   target/karate-reports/

   Archivos de reporte:

   - karate-summary.html                  (Reporte principal HTML - ABRIR ESTE)
   - karate-timeline.html                 (Linea de tiempo de ejecucion)
   - examples.petstore.petstore.html      (Reporte detallado de PetStore)
   - karate-summary-json.txt              (Reporte en formato JSON/Cucumber)
   - examples.petstore.petstore.karate-json.txt  (JSON individual del feature)

   REPORTES EN FORMATO CUCUMBER:
   ------------------------------
   Karate genera automaticamente reportes compatibles con Cucumber en formato JSON:

   - Ubicacion principal: target/karate-reports/karate-summary-json.txt
   - Ubicacion por feature: examples.petstore.petstore.karate-json.txt

   Estos archivos JSON siguen el formato estandar de Cucumber y pueden ser:
   * Integrados con herramientas de CI/CD (Jenkins, GitLab CI, Azure DevOps, etc.)
   * Procesados por generadores de reportes Cucumber (cucumber-html-reporter, etc.)
   * Utilizados para metricas y analisis de calidad
   * Importados en sistemas de gestion de pruebas

   VISUALIZAR REPORTE HTML:
   ------------------------
   Windows PowerShell:
   Invoke-Item target\karate-reports\karate-summary.html

   Linux/Mac:
   open target/karate-reports/karate-summary.html

   O manualmente:
   1. Navegar a: proyecto-karate/target/karate-reports/
   2. Abrir el archivo "karate-summary.html" en un navegador web

   El reporte HTML incluye:
   - Resumen de ejecucion (passed/failed)
   - Tiempo de ejecucion
   - Detalles de cada escenario
   - Logs de request/response completos
   - Variables capturadas
   - Screenshots de errores (si aplica)

================================================================================
8. LOGS Y DEBUGGING
-----------------

   Durante la ejecucion, se muestran en consola:
   - Datos de entrada (ENTRADA)
   - Datos de salida (SALIDA)
   - Resultados de validaciones (TEST EXITOSO/FALLIDO)
   - Separadores visuales (====)

   Log completo en:
   target/karate.log

================================================================================
9. MODIFICAR DATOS DE PRUEBA
--------------------------

   Para cambiar los datos de entrada:

   1. Abrir: src/test/java/examples/petstore/data/pet-data.json
   2. Modificar los valores:
      - id: ID unico de la mascota
      - name: Nombre inicial
      - status: Estatus inicial (available, pending, sold)
      - updatedName: Nuevo nombre para actualizacion
      - updatedStatus: Nuevo estatus (debe ser "sold" para el ejercicio)
   3. Guardar y volver a ejecutar las pruebas

================================================================================
10. RESOLUCION DE PROBLEMAS
------------------------

   Problema: Error de compilacion
   Solucion: mvn clean install -U

   Problema: Dependencias no se descargan
   Solucion: Verificar conexion a Internet y configuracion de proxy Maven

   Problema: Tests fallan
   Solucion: Verificar que la API de PetStore este disponible:
              https://petstore.swagger.io/v2/pet/12345

   Problema: No se genera el reporte
   Solucion: Verificar que las pruebas se ejecuten completamente
              y revisar target/karate.log para errores

================================================================================
11. INFORMACION ADICIONAL
----------------------

   - API de PetStore: https://petstore.swagger.io/
   - Swagger Spec: https://petstore.swagger.io/v2/swagger.json
   - Documentacion de Karate: https://karatelabs.github.io/karate/

   - Los datos pasan por parametro mediante JSON (pet-data.json)
   - Se utiliza Maven como gestor de dependencias
   - Los reportes se generan automaticamente en formato HTML y Cucumber/JSON
   - Todas las pruebas incluyen validaciones de entrada/salida

================================================================================
12. COMANDO RAPIDO (PARA EVALUADORES)
-----------------------------------

   Para ejecutar todo el ejercicio y ver el reporte:

   mvn clean test; Invoke-Item target\karate-reports\karate-summary.html

   Este comando:
   1. Limpia compilaciones anteriores
   2. Ejecuta todas las pruebas
   3. Abre automaticamente el reporte HTML

================================================================================
FIN DEL DOCUMENTO
================================================================================