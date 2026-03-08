Feature: Order Management Checkout

  Background:
    Given the user is logged into the OMS website

  Scenario: Select a product and add to cart
    When the user navigates to the products page
    And selects a product named "Wireless Bluetooth Headphones"
    Then the product details are displayed
    When the user clicks on the "Add to Cart" button
    Then the product is added to the shopping cart

  Scenario: Enter shipping address
    Given the user has items in their shopping cart
    When the user navigates to the checkout page
    And enters the shipping address with street as "123 Elm Street", city as "Springfield", state as "IL", and zip code as "62704"
    Then the shipping address is saved successfully

  Scenario: Enter payment details
    Given the user has entered their shipping address
    When the user proceeds to the payment section
    And enters the card number "4111111111111111", expiration date "12/25", and CVV "123"
    Then the payment details are validated successfully

  Scenario: Confirm and place order
    Given the user has entered their payment details
    When the user reviews the order summary
    And clicks on the "Place Order" button
    Then the order is placed successfully and a confirmation message is displayed