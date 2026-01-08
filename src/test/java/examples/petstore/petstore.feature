Feature: PetStore API Testing
  Pruebas automatizadas para la API de PetStore
  Documentación: https://petstore.swagger.io/

  @addPet
  Scenario: Añadir una mascota a la tienda
    * url 'https://petstore.swagger.io/v2'
    * def petData = read('data/pet-data.json')[0]
    * def petId = petData.id
    * def petName = petData.name
    * def petStatus = petData.status

    * print '===== ESCENARIO 1: Añadir una mascota a la tienda ====='
    * print 'ENTRADA - ID de mascota:', petId
    * print 'ENTRADA - Nombre de mascota:', petName
    * print 'ENTRADA - Estatus inicial:', petStatus

    # Definir el objeto mascota
    * def newPet =
    """
    {
      "id": #(petId),
      "category": {
        "id": 1,
        "name": "Perros"
      },
      "name": #(petName),
      "photoUrls": [
        "https://example.com/photo1.jpg"
      ],
      "tags": [
        {
          "id": 1,
          "name": "domestico"
        }
      ],
      "status": #(petStatus)
    }
    """

    Given path 'pet'
    And request newPet
    When method post
    Then status 200
    And match response.id == petId
    And match response.name == petName
    And match response.status == petStatus

    * print 'SALIDA - Respuesta completa:', response
    * print 'TEST EXITOSO: Mascota creada con ID:', response.id
    * print '================================================'

  @getPetById
  Scenario: Consultar la mascota ingresada previamente (Búsqueda por ID)
    * url 'https://petstore.swagger.io/v2'
    * def petData = read('data/pet-data.json')[1]
    * def petId = petData.id
    * def petName = petData.name
    * def petStatus = petData.status

    * print '===== ESCENARIO 2: Consultar mascota por ID ====='
    * print 'ENTRADA - ID de búsqueda:', petId

    # Primero creamos la mascota
    * def newPet =
    """
    {
      "id": #(petId),
      "category": {
        "id": 1,
        "name": "Perros"
      },
      "name": #(petName),
      "photoUrls": [
        "https://example.com/photo1.jpg"
      ],
      "tags": [
        {
          "id": 1,
          "name": "domestico"
        }
      ],
      "status": #(petStatus)
    }
    """

    Given path 'pet'
    And request newPet
    When method post
    Then status 200

    # Ahora consultar por ID
    Given path 'pet', petId
    When method get
    Then status 200
    And match response.id == petId
    And match response.name == petName
    And match response.status == petStatus

    * print 'SALIDA - Mascota encontrada:', response
    * print 'SALIDA - ID:', response.id
    * print 'SALIDA - Nombre:', response.name
    * print 'SALIDA - Estatus:', response.status
    * print 'TEST EXITOSO: Mascota consultada correctamente'
    * print '================================================'

  @updatePet
  Scenario: Actualizar el nombre de la mascota y el estatus a "sold"
    * url 'https://petstore.swagger.io/v2'
    * def petData = read('data/pet-data.json')[2]
    * def petId = petData.id
    * def petName = petData.name
    * def petStatus = petData.status
    * def updatedName = petData.updatedName
    * def updatedStatus = petData.updatedStatus

    * print '===== ESCENARIO 3: Actualizar mascota (nombre y estatus) ====='
    * print 'ENTRADA - ID de mascota:', petId
    * print 'ENTRADA - Nombre original:', petName
    * print 'ENTRADA - Estatus original:', petStatus
    * print 'ENTRADA - Nuevo nombre:', updatedName
    * print 'ENTRADA - Nuevo estatus:', updatedStatus

    # Creamos la mascota
    * def newPet =
    """
    {
      "id": #(petId),
      "category": {
        "id": 1,
        "name": "Perros"
      },
      "name": #(petName),
      "photoUrls": [
        "https://example.com/photo1.jpg"
      ],
      "tags": [
        {
          "id": 1,
          "name": "domestico"
        }
      ],
      "status": #(petStatus)
    }
    """

    Given path 'pet'
    And request newPet
    When method post
    Then status 200

    # Actualizar la mascota
    * def updatedPet =
    """
    {
      "id": #(petId),
      "category": {
        "id": 1,
        "name": "Perros"
      },
      "name": #(updatedName),
      "photoUrls": [
        "https://example.com/photo1.jpg"
      ],
      "tags": [
        {
          "id": 1,
          "name": "domestico"
        }
      ],
      "status": #(updatedStatus)
    }
    """

    Given path 'pet'
    And request updatedPet
    When method put
    Then status 200
    And match response.id == petId
    And match response.name == updatedName
    And match response.status == updatedStatus

    * print 'SALIDA - Mascota actualizada:', response
    * print 'SALIDA - Nuevo nombre:', response.name
    * print 'SALIDA - Nuevo estatus:', response.status
    * print 'TEST EXITOSO: Mascota actualizada correctamente'
    * print '================================================'

  @getPetByStatus
  Scenario: Consultar la mascota modificada por estatus (Búsqueda por estatus "sold")
    * url 'https://petstore.swagger.io/v2'
    * def petData = read('data/pet-data.json')[3]
    * def petId = petData.id
    * def petName = petData.name
    * def updatedName = petData.updatedName
    * def updatedStatus = petData.updatedStatus

    * print '===== ESCENARIO 4: Consultar mascota por estatus ====='
    * print 'ENTRADA - ID de mascota:', petId
    * print 'ENTRADA - Estatus de búsqueda:', updatedStatus

    # Creamos la mascota con estatus "sold"
    * def petWithSoldStatus =
    """
    {
      "id": #(petId),
      "category": {
        "id": 1,
        "name": "Perros"
      },
      "name": #(updatedName),
      "photoUrls": [
        "https://example.com/photo1.jpg"
      ],
      "tags": [
        {
          "id": 1,
          "name": "domestico"
        }
      ],
      "status": #(updatedStatus)
    }
    """

    Given path 'pet'
    And request petWithSoldStatus
    When method post
    Then status 200

    # Consultar mascotas por estatus "sold"
    Given path 'pet/findByStatus'
    And param status = updatedStatus
    When method get
    Then status 200
    And match response == '#[]'

    # Verificar que nuestra mascota está en la lista
    * def ourPet = karate.jsonPath(response, "$[?(@.id==" + petId + ")]")
    * match ourPet != []
    * match ourPet[0].id == petId
    * match ourPet[0].status == updatedStatus

    * print 'SALIDA - Total de mascotas con estatus "sold":', response.length
    * print 'SALIDA - Nuestra mascota encontrada:', ourPet[0]
    * print 'SALIDA - ID:', ourPet[0].id
    * print 'SALIDA - Nombre:', ourPet[0].name
    * print 'SALIDA - Estatus:', ourPet[0].status
    * print 'TEST EXITOSO: Mascota encontrada por estatus'
    * print '================================================'

