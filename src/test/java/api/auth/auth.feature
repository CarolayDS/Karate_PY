Feature: Login

  Scenario: Inicio de sesión
    * def credencial =
    """
    {
      "email": "fulano@qa.com",
      "password": "teste"
    }
    """

    Given url 'https://serverest.dev'
    And path 'login'
    And request credencial
    When method POST
    Then status 200

