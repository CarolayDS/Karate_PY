Feature: Productos

  Scenario: Crear producto desde archivo json

    Given url 'https://serverest.dev/login'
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
    * def producto = read('producto.json')

    Given url 'https://serverest.dev/produtos'
    And header Authorization = token
    And request producto
    When method POST
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'

  Scenario: Obtener productos

    Given url 'https://serverest.dev/produtos'
    When method GET
    Then status 200
    And match response.produtos == '#[]'
    And match response.quantidade == response.produtos.length
