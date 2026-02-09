Feature: Carrinhos

  Background:
    Given url 'https://serverest.dev'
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

    Scenario: Obtener Carrinhos
      And path 'carrinhos'
      When method GET
      Then status 200

      Scenario: Eliminar Carrinhos