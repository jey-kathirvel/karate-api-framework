# ============================================================
# features/users/users.feature
# CRUD tests for the /users endpoint
# ============================================================

@users
Feature: Users API

  Background:
    * url baseUrl
    * def utils = Java.type('com.api.config.KarateUtils')
    * def testEmail = utils.generateEmail('user')

  # ──────────────────────────────────────────────────────────
  @smoke @get
  Scenario: GET all users returns 200 with a list
    Given path '/users'
    When method GET
    Then status 200
    And match response == '#[] #object'
    And match each response == { id: '#number', name: '#string', username: '#string', email: '#string' }

  # ──────────────────────────────────────────────────────────
  @smoke @get
  Scenario: GET a specific user by ID
    Given path '/users/1'
    When method GET
    Then status 200
    And match response.id == 1
    And match response.name == '#string'
    And match response.email == '#string'
    And match response.address == '#object'

  # ──────────────────────────────────────────────────────────
  @regression @get
  Scenario: GET user with invalid ID returns 404
    Given path '/users/9999'
    When method GET
    Then status 404

  # ──────────────────────────────────────────────────────────
  @regression @post
  Scenario: POST create a new user
    * def newUser = read('classpath:features/users/user-payload.json')
    * set newUser.email = testEmail
    Given path '/users'
    And request newUser
    When method POST
    Then status 201
    And match response.name == newUser.name
    And match response.email == testEmail
    And match response.id == '#number'

  # ──────────────────────────────────────────────────────────
  @regression @put
  Scenario: PUT update an existing user
    Given path '/users/1'
    And request { name: 'Updated Name', username: 'updateduser', email: 'updated@test.com' }
    When method PUT
    Then status 200
    And match response.name == 'Updated Name'

  # ──────────────────────────────────────────────────────────
  @regression @delete
  Scenario: DELETE a user
    Given path '/users/1'
    When method DELETE
    Then status 200

  # ──────────────────────────────────────────────────────────
  @regression
  Scenario Outline: GET users with various valid IDs
    Given path '/users/<userId>'
    When method GET
    Then status 200
    And match response.id == <userId>

    Examples:
      | userId |
      | 1      |
      | 2      |
      | 5      |
      | 10     |
