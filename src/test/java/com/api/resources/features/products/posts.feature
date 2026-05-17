# ============================================================
# features/products/posts.feature
# Tests for the /posts endpoint (represents product resources)
# ============================================================

@posts @products
Feature: Posts API (Product Resource)

  Background:
    * url baseUrl
    * def utils = Java.type('com.api.config.KarateUtils')

  # ──────────────────────────────────────────────────────────
  @smoke
  Scenario: GET all posts returns paginated list
    Given path '/posts'
    When method GET
    Then status 200
    And match response == '#[100] #object'
    And match each response contains { id: '#number', userId: '#number', title: '#string', body: '#string' }

  # ──────────────────────────────────────────────────────────
  @smoke
  Scenario: GET single post by ID
    Given path '/posts/1'
    When method GET
    Then status 200
    And match response == { id: 1, userId: '#number', title: '#string', body: '#string' }

  # ──────────────────────────────────────────────────────────
  @regression
  Scenario: GET posts filtered by userId
    Given path '/posts'
    And param userId = 1
    When method GET
    Then status 200
    And match response == '#[] #object'
    And match each response contains { userId: 1 }

  # ──────────────────────────────────────────────────────────
  @regression
  Scenario: POST create a new post and verify response schema
    * def postId = utils.randomInt(1, 100)
    Given path '/posts'
    And request
      """
      {
        "title": "Karate Framework Test Post #karate.randomInt(100,999)",
        "body": "Automated test body content for validation",
        "userId": #(postId)
      }
      """
    When method POST
    Then status 201
    And match response.id == '#number'
    And match response.title == '#string'
    And match response.userId == postId

  # ──────────────────────────────────────────────────────────
  @regression
  Scenario: PATCH partial update a post
    Given path '/posts/1'
    And request { title: 'Partially Updated Title' }
    When method PATCH
    Then status 200
    And match response.title == 'Partially Updated Title'
    And match response.id == 1

  # ──────────────────────────────────────────────────────────
  @regression
  Scenario: GET comments for a post
    Given path '/posts/1/comments'
    When method GET
    Then status 200
    And match response == '#[] #object'
    And match each response contains { postId: 1, email: '#string', body: '#string' }

  # ──────────────────────────────────────────────────────────
  @performance
  Scenario: Verify response time is within SLA (< 3 seconds)
    Given path '/posts'
    When method GET
    Then status 200
    And assert responseTime < 3000
