# ============================================================
# features/auth/auth.feature
# Reusable authentication — called via karate.call()
# ============================================================

@ignore
Feature: Authentication Helper

  # ──────────────────────────────────────────────────────────
  # Scenario: Get Bearer Token (reusable)
  # Call: * def authResult = call read('classpath:features/auth/auth.feature@getToken')
  # ──────────────────────────────────────────────────────────
  @getToken
  Scenario: Get bearer token
    Given url authUrl
    And path '/posts'
    And request { userId: 1, title: 'token-request', body: 'login' }
    When method POST
    Then status 201
    # JSONPlaceholder doesn't return a real token; simulate one
    * def authToken = 'Bearer mock-token-' + response.id


  # ──────────────────────────────────────────────────────────
  # Scenario: Validate Token is Not Expired
  # ──────────────────────────────────────────────────────────
  @validateToken
  Scenario: Validate token
    Given url baseUrl
    And path '/posts/1'
    And header Authorization = authToken
    When method GET
    Then status 200
    And match response.id == 1
