# ============================================================
# features/orders/orders.feature
# End-to-end scenario: chained API calls simulating order flow
# ============================================================

@orders @e2e
Feature: Orders End-to-End Flow

  Background:
    * url baseUrl
    * def utils = Java.type('com.api.config.KarateUtils')

  # ──────────────────────────────────────────────────────────
  @smoke @e2e
  Scenario: Full order flow — Create user → Create post → Add comment
    # Step 1: Create a user (simulate customer registration)
    Given path '/users'
    And request
      """
      {
        "name":     "E2E Test Customer",
        "username": "e2e_customer",
        "email":    "#(utils.generateEmail('e2e'))"
      }
      """
    When method POST
    Then status 201
    * def customerId = response.id

    # Step 2: Create an order (simulate placing an order via /posts)
    Given path '/posts'
    And request
      """
      {
        "userId": #(customerId),
        "title":  "Order #(utils.generateUUID())",
        "body":   "Order placed via E2E automation test"
      }
      """
    When method POST
    Then status 201
    * def orderId = response.id
    And match response.userId == customerId

    # Step 3: Add order note (simulate comment on order)
    Given path '/comments'
    And request
      """
      {
        "postId": #(orderId),
        "name":   "Order Confirmed",
        "email":  "#(utils.generateEmail('notify'))",
        "body":   "Your order has been received and is being processed."
      }
      """
    When method POST
    Then status 201
    And match response.postId == orderId

  # ──────────────────────────────────────────────────────────
  @regression
  Scenario: Validate order data integrity across endpoints
    # Fetch a user
    Given path '/users/3'
    When method GET
    Then status 200
    * def userId = response.id

    # Fetch that user's posts/orders
    Given path '/posts'
    And param userId = userId
    When method GET
    Then status 200
    And match each response contains { userId: '#(userId)' }
    * def firstOrderId = response[0].id

    # Verify order detail
    Given path '/posts/' + firstOrderId
    When method GET
    Then status 200
    And match response.userId == userId
    And match response.id == firstOrderId
