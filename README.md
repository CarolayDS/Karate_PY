# ServeRest API Tests - Karate

Este proyecto contiene pruebas automatizadas de API desarrolladas con **Karate DSL**, utilizando la API pública **ServeRest**, la cual simula una tienda virtual y se usa con fines educativos para el aprendizaje de pruebas de software.

Las pruebas validan el correcto funcionamiento de los principales endpoints de la API, verificando respuestas, códigos de estado y flujos básicos del sistema.

API base: https://serverest.dev  
Documentación (Swagger): https://serverest.dev/swagger.json?lang=pt-BR

## ¿Qué se prueba en este proyecto?

- Autenticación de usuarios (login)
- Creación y consulta de usuarios
- Gestión de productos
- Gestión de carritos de compra

## Tecnologías utilizadas

- Java
- Karate DSL
- Maven
- JUnit

## Estructura del proyecto

Las pruebas están organizadas por módulos, separando cada funcionalidad en archivos `.feature` para facilitar la lectura y el mantenimiento.

## Cómo ejecutar las pruebas

Las pruebas pueden ejecutarse desde la terminal con Maven:

```bash
mvn test
