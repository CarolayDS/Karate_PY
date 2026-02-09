Feature: Usuarios

  Background:
    * def random = java.util.UUID.randomUUID()
    * def email = 'user_' + random + '@qa.com'


  Scenario: Obtener usuarios
    Given url baseURL
    And path 'usuarios'
    When method GET
    Then status 200


  Scenario: Crear y eliminar usuario
  # CREAR
    Given url baseURL
    And path 'usuarios'
    And request
  """
  {
    "nome": "Usuario QA",
    "email": "#(email)",
    "password": "teste",
    "administrador": "true"
  }
  """
    When method POST
    Then status 201
    * def userId = response._id

  # LOGIN
    Given url baseURL
    And path 'login'
    And request
      """
      {
        "email": "fulano@qa.com",
        "password": "teste"
      }
      """
    When method POST
    Then status 200
    * def token = response.authorization

  # ELIMINAR
    Given url baseURL
    And path 'usuarios', userId
    And header Authorization = token
    When method DELETE
    Then status 200
