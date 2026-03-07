# High Level Gherkin - OpenCart
*Generated on: 2026-03-01 18:13:57*



## MODULE: Checkout Process (Cart, Shipping, Payment)
---
### Feature: Checkout Process (Cart, Shipping, Payment)

#### Scenario 1: User Adds Product to Cart and Proceeds to Checkout

**Given**: A user is logged into the system and has added one or more products to their cart.

**When**: The user navigates to the checkout page.

**Then**: The system should display the cart contents along with shipping and payment options.

---

#### Scenario 2: User Selects Different Shipping Method

**Given**: A user is at the checkout page with multiple shipping methods available.

**When**: The user selects a different shipping method from the list.

**Then**: The shipping cost should be updated accordingly, and the total amount due should reflect this change.

---

#### Scenario 3: User Enters Invalid Shipping Address

**Given**: A user is at the checkout page and proceeds to enter an invalid shipping address.

**When**: The user submits the form without correcting the address.

**Then**: The system should display error messages indicating that the entered address is invalid and prompt the user to correct it before proceeding.

---

#### Scenario 4: User Selects Payment Method Without Entering Necessary Information

**Given**: A user has selected a payment method that requires specific information such as credit card details.

**When**: The user attempts to proceed to the order review screen without entering all required payment details.

**Then**: The system should prevent the user from progressing and display error messages prompting them to fill out all necessary fields.

---

#### Scenario 5: User Reviews Order and Places Order Successfully

**Given**: A user has reviewed their order summary and confirmed all details are correct.

**When**: The user clicks the "Place Order" button.

**Then**: The order should be processed successfully, and the user should receive a confirmation message with their order number and a link to track the status.

---

#### Scenario 6: Guest User Completes Checkout Without Creating Account

**Given**: A guest user has added products to the cart and reaches the checkout page.

**When**: The user completes the checkout process without creating an account.

**Then**: The system should allow the user to complete the order using guest checkout and generate an order for them.

---

#### Scenario 7: System Handles Out of Stock Products During Checkout

**Given**: A user tries to checkout an item that is currently out of stock.

**When**: The user proceeds to place the order.

**Then**: The system should prevent the user from placing the order and display an appropriate error message indicating that the product is out of stock.

---

#### Scenario 8: User Applies Coupon Code During Checkout

**Given**: A user has a coupon code they would like to apply during the checkout process.

**When**: The user enters the coupon code and applies it.

**Then**: The discount associated with the coupon code should be applied to the total amount, and the discounted price should be displayed.

---

#### Scenario 9: System Validates Payment Gateway Response

**Given**: The payment gateway processes a transaction and returns a response.

**When**: The system receives the response from the payment gateway.

**Then**: The system should validate the response, update the order status accordingly, and notify the user about the outcome of the payment attempt.

---

#### Scenario 10: User Cancels Checkout Process

**Given**: A user is at any stage of the checkout process.

**When**: The user decides to cancel the checkout process.

**Then**: The system should clear all temporary data related to the checkout process and redirect the user back to the shopping cart or home page.

---

These scenarios cover various aspects of the checkout process, including adding items to the cart, selecting shipping and payment methods, handling errors, reviewing orders, and processing payments. Each scenario is designed to test both the functionality and robustness of the checkout process within the OpenCart platform.

## MODULE: User Account Management (Login, Profile, Orders)
---
Given the repetitive namespace declaration without any specific function or method names within the provided codebase context, it's challenging to provide detailed Gherkin scenarios for the User Account Management (Login, Profile, Orders) module in OpenCart. However, I can outline a general approach to creating such scenarios assuming some common functionalities typically found in an e-commerce platform like OpenCart:

### Feature: User Account Management

#### Scenario 1: Successful Login
**Feature:** User should be able to log into their account successfully.

**Scenario:** 
- **Given:** A registered user with valid credentials exists.
- **When:** The user enters their correct email and password and clicks the login button.
- **Then:** The user is redirected to the dashboard/homepage.
- **And:** A success message is displayed indicating successful login.

#### Scenario 2: Failed Login due to Invalid Credentials
**Feature:** User should receive an error message when attempting to log in with invalid credentials.

**Scenario:** 
- **Given:** A registered user with valid credentials exists.
- **When:** The user enters incorrect email or password and clicks the login button.
- **Then:** The user remains on the login page.
- **And:** An error message is displayed indicating invalid credentials.

#### Scenario 3: Logout Functionality
**Feature:** User should be able to log out from their account.

**Scenario:** 
- **Given:** A logged-in user.
- **When:** The user clicks the logout button.
- **Then:** The user is redirected to the login page.
- **And:** A success message is displayed indicating successful logout.

#### Scenario 4: Accessing User Profile
**Feature:** Registered users should be able to access their profile page.

**Scenario:** 
- **Given:** A logged-in user.
- **When:** The user clicks on the "My Account" menu and selects "Edit Account".
- **Then:** The user is directed to the profile edit page.
- **And:** The user's current information is pre-filled in the form.

#### Scenario 5: Updating User Profile Information
**Feature:** Users should be able to update their profile information.

**Scenario:** 
- **Given:** A logged-in user with valid profile data.
- **When:** The user updates their name, email, and phone number and clicks the save button.
- **Then:** The user is redirected back to the profile page.
- **And:** A success message is displayed indicating that the profile has been updated successfully.

#### Scenario 6: Error Handling during Profile Update
**Feature:** Users should receive an error message if there are validation issues while updating their profile.

**Scenario:** 
- **Given:** A logged-in user with invalid profile data (e.g., empty email).
- **When:** The user attempts to update their profile and clicks the save button.
- **Then:** The user remains on the profile edit page.
- **And:** Validation error messages are displayed indicating missing or invalid fields.

#### Scenario 7: Viewing Order History
**Feature:** Logged-in users should be able to view their order history.

**Scenario:** 
- **Given:** A logged-in user with past orders.
- **When:** The user clicks on the "Order History" menu item.
- **Then:** The user is directed to the order history page.
- **And:** The user can see a list of all past orders along with details such as order date, total amount, and status.

#### Scenario 8: View Specific Order Details
**Feature:** Users should be able to view details of a specific order.

**Scenario:** 
- **Given:** A logged-in user with past orders.
- **When:** The user clicks on a specific order in the order history list.
- **Then:** The user is directed to the order detail page.
- **And:** The user can see detailed information about the order including items ordered, shipping address, billing address, and payment method.

#### Scenario 9: Cancel an Order
**Feature:** Users should be able to cancel an order if it is still pending.

**Scenario:** 
- **Given:** A logged-in user with a pending order.
- **When:** The user clicks on the "Cancel Order" button next to the order.
- **Then:** The user is prompted to confirm the cancellation.
- **And:** Upon confirmation, the order is canceled, and the user is notified via a success message.

#### Scenario 10: Error Handling during Order Cancellation
**Feature:** Users should receive an error message if they attempt to cancel a non-pending order.

**Scenario:** 
- **Given:** A logged-in user with a completed order.
- **When:** The user tries to click on the "Cancel Order" button next to the order.
- **Then:** The user remains on the order detail page.
- **And:** An error message is displayed indicating that the order cannot be canceled at this time.

These scenarios cover basic functionalities related to user account management, including login, profile management, and order handling. Depending on the specific implementation details of the OpenCart version being used, additional scenarios might need to be added to thoroughly test the system.

## MODULE: Product Catalog (Categories, Search, Compare)
---
### Feature: Product Catalog (Categories, Search, Compare)

```gherkin
Feature: Product Catalog
  As a user,
  I want to interact with the product catalog,
  So that I can browse products, search for specific items, and compare them.

  Scenario: User navigates through product categories
    Given the user is on the home page
    When the user clicks on a category link
    Then the user should be redirected to the category page
    And the category name should be displayed at the top of the page

  Scenario: User searches for a product
    Given the user is on the home page
    When the user enters a search term into the search box and clicks the search button
    Then the user should be redirected to the search results page
    And the search term should be displayed in the search results header
    And only products matching the search term should be shown

  Scenario: User adds a product to the compare list
    Given the user is viewing a product detail page
    When the user clicks the "Compare" button next to the product
    Then the product should be added to the compare list
    And a confirmation message should be displayed indicating successful addition

  Scenario: User compares multiple products
    Given the user has added multiple products to the compare list
    When the user visits the compare page
    Then all compared products should be displayed side-by-side
    And each product's details such as price, rating, etc., should be shown
    And the user should have an option to remove any product from the comparison

  Scenario: User attempts to add more than the allowed number of products to compare
    Given the user has already added the maximum allowed number of products to the compare list
    When the user tries to add another product to the compare list
    Then a warning message should be displayed indicating that the maximum limit has been reached
    And no additional product should be added to the compare list

  Scenario: User searches for a non-existent product
    Given the user is on the home page
    When the user enters a non-existent search term into the search box and clicks the search button
    Then the user should be redirected to the search results page
    And a message should be displayed indicating that no results were found

  Scenario: User views a product detail page
    Given the user is browsing the product catalog
    When the user clicks on a product link
    Then the user should be redirected to the product detail page
    And the product image, description, price, and other relevant details should be displayed
    And there should be options to add the product to the cart or wish list

  Scenario: User filters products by price range
    Given the user is on the product category page
    When the user selects a price range filter
    Then only products within the selected price range should be displayed
    And the filter selection should be reflected in the filter section of the page

  Scenario: User sorts products by popularity
    Given the user is on the product category page
    When the user selects the "Popularity" sort option
    Then the products should be sorted in descending order of popularity
    And the sort selection should be reflected in the sort section of the page

  Scenario: User sorts products by newest first
    Given the user is on the product category page
    When the user selects the "Newest First" sort option
    Then the products should be sorted in descending order of their release date
    And the sort selection should be reflected in the sort section of the page

  Scenario: User sorts products by lowest price
    Given the user is on the product category page
    When the user selects the "Lowest Price" sort option
    Then the products should be sorted in ascending order of price
    And the sort selection should be reflected in the sort section of the page

  Scenario: User sorts products by highest price
    Given the user is on the product category page
    When the user selects the "Highest Price" sort option
    Then the products should be sorted in descending order of price
    And the sort selection should be reflected in the sort section of the page

  Scenario: User clears filters and sorts
    Given the user has applied filters and/or sorting
    When the user clicks the "Clear All" button
    Then all filters and sorting should be cleared
    And the default view should be restored
```

### Analysis of Logic and Code

The `Opencart\catalog\controller\api` namespace suggests that this part of the codebase is handling API requests related to the product catalog. The high-level Gherkin scenarios cover various interactions users might have with the product catalog, including navigating through categories, searching for products, adding products to the compare list, and comparing multiple products.

#### Key Points:

1. **Category Navigation**:
   - The scenario checks if clicking on a category link redirects the user to the correct category page and displays the category name.

2. **Search Functionality**:
   - The scenario ensures that entering a search term and clicking the search button correctly filters and displays products matching the search term.
   - It also handles cases where no results are found.

3. **Comparison List**:
   - The scenario tests adding products to the compare list, displaying compared products side-by-side, and removing products from the comparison.
   - It also checks the behavior when trying to add more products than the allowed limit.

4. **Product Detail Page**:
   - The scenario verifies that clicking on a product link leads to the correct product detail page and displays all relevant information.

5. **Sorting and Filtering**:
   - The scenarios test sorting products by price range, popularity, newest first, lowest price, and highest price.
   - Clearing filters and sorting is also tested.

These scenarios provide a comprehensive coverage of the visible logic, inputs, valid states, and error conditions for the product catalog module in OpenCart.

## MODULE: Admin Dashboard (Settings, Analytics)
---
To generate comprehensive Gherkin scenarios for the 'Admin Dashboard (Settings, Analytics)' module in OpenCart, we need to analyze the existing codebase and understand its functionality. However, since the provided codebase context does not include any specific implementation details or classes related to the Admin Dashboard (Settings, Analytics), I will provide a general approach to writing Gherkin scenarios based on typical functionalities found in such modules.

### Feature: Admin Dashboard (Settings, Analytics)

```gherkin
Feature: Admin Dashboard Settings and Analytics

  @login
  Scenario: Admin logs into the dashboard
    Given the admin is on the login page
    When the admin enters their username and password
      And clicks the login button
    Then the admin should be redirected to the dashboard
      And the dashboard should display settings and analytics sections

  @settings
  Scenario: Admin updates store settings
    Given the admin is logged into the dashboard
    When the admin navigates to the "Store" section
      And modifies the store name and description
      And clicks the save button
    Then the store settings should be updated successfully
      And the updated settings should be reflected in the dashboard

  @analytics
  Scenario: Admin views sales analytics
    Given the admin is logged into the dashboard
    When the admin navigates to the "Analytics" section
    Then the sales analytics chart should be displayed
      And the data should reflect the current month's sales

  @reports
  Scenario: Admin generates custom reports
    Given the admin is logged into the dashboard
    When the admin navigates to the "Reports" section
      And selects the report type (e.g., Sales by Product)
      And specifies the date range
      And clicks the generate report button
    Then the custom report should be generated and displayed
      And the report should include the selected product sales data

  @errorHandling
  Scenario: Admin attempts to access restricted settings
    Given the admin is logged into the dashboard
    When the admin tries to access a restricted settings page
    Then an error message should be displayed
      And the user should be redirected to the main dashboard

  @logout
  Scenario: Admin logs out from the dashboard
    Given the admin is logged into the dashboard
    When the admin clicks the logout button
    Then the admin should be redirected to the login page
```

### Analysis of Logic and Code for Admin Dashboard (Settings, Analytics) in OpenCart

1. **Login Functionality**:
   - The `Opencart\Catalog\Controller\Api` namespace suggests that the API controller might handle authentication.
   - The scenario checks if the admin can log in with correct credentials and is redirected to the dashboard.

2. **Settings Management**:
   - The `Store` section likely involves modifying various settings such as store name, description, etc.
   - The scenario tests updating these settings and verifying the update on the dashboard.

3. **Analytics Section**:
   - The `Analytics` section probably displays charts and graphs representing sales data.
   - The scenario verifies that the sales analytics chart is displayed and contains the correct data.

4. **Custom Reports**:
   - The `Reports` section allows generating customized reports based on different criteria.
   - The scenario ensures that custom reports can be generated and displayed correctly.

5. **Error Handling**:
   - The scenario checks if the system handles attempts to access restricted settings gracefully by displaying an error message and redirecting the user.

6. **Logout Functionality**:
   - The scenario tests logging out and verifying that the admin is redirected to the login page.

These scenarios cover the primary functionalities of the Admin Dashboard (Settings, Analytics) module in OpenCart. Depending on the specific implementation details, additional scenarios may be needed to fully test all aspects of the module.

## MODULE: Inventory Management
---
To generate comprehensive high-level Gherkin scenarios for testing the 'Inventory Management' module in OpenCart, we need to analyze the existing codebase and understand the flow of operations within this module. Since the provided codebase context is repetitive and lacks specific function or method details, I'll outline a general approach to writing Gherkin scenarios based on typical inventory management functionalities in an e-commerce platform like OpenCart.

### Feature: Inventory Management

#### Scenario 1: Add Product to Inventory
**Given:** The user is logged into the OpenCart admin panel with permissions to manage inventory.
**When:** The user navigates to the product list page and selects a product.
**And:** The user clicks on the "Edit" button for the selected product.
**And:** The user updates the quantity of the product in the inventory field.
**And:** The user saves the changes.
**Then:** The updated inventory quantity should be reflected in the product details page.
**And:** A success message should be displayed indicating that the inventory has been successfully updated.

#### Scenario 2: Remove Product from Inventory
**Given:** The user is logged into the OpenCart admin panel with permissions to manage inventory.
**When:** The user navigates to the product list page and selects a product.
**And:** The user clicks on the "Edit" button for the selected product.
**And:** The user sets the quantity of the product in the inventory field to zero.
**And:** The user saves the changes.
**Then:** The product should no longer appear in the active products list.
**And:** An informational message should be displayed indicating that the product has been removed from the inventory.

#### Scenario 3: Check Stock Status
**Given:** The user is logged into the OpenCart admin panel with permissions to view inventory status.
**When:** The user navigates to the product list page.
**And:** The user filters the products by stock status.
**Then:** Only products with the specified stock status (e.g., In Stock, Out of Stock) should be displayed.
**And:** The stock status column should show the correct status for each product.

#### Scenario 4: Update Product Price Based on Stock
**Given:** The user is logged into the OpenCart admin panel with permissions to manage inventory and pricing.
**When:** The user navigates to the product list page and selects a product.
**And:** The user updates the quantity of the product in the inventory field to zero.
**And:** The user saves the changes.
**Then:** The price of the product should automatically be marked as on sale or reduced.
**And:** A warning message should be displayed indicating that the product is out of stock and its price may have been adjusted.

#### Scenario 5: Handle Negative Inventory Updates
**Given:** The user is logged into the OpenCart admin panel with permissions to manage inventory.
**When:** The user navigates to the product list page and selects a product.
**And:** The user attempts to update the quantity of the product in the inventory field to a negative value.
**And:** The user tries to save the changes.
**Then:** An error message should be displayed preventing the negative inventory update.
**And:** The original inventory quantity should remain unchanged.

#### Scenario 6: Export Inventory Report
**Given:** The user is logged into the OpenCart admin panel with permissions to export inventory reports.
**When:** The user navigates to the inventory report page.
**And:** The user specifies the date range and other filter criteria.
**And:** The user clicks on the "Export" button.
**Then:** The system should generate and download an Excel file containing the filtered inventory data.
**And:** The file should include columns such as product name, SKU, current stock, and last updated date.

#### Scenario 7: Import Inventory Data
**Given:** The user is logged into the OpenCart admin panel with permissions to import inventory data.
**When:** The user navigates to the inventory management page.
**And:** The user uploads an Excel file containing new inventory data.
**And:** The user clicks on the "Import" button.
**Then:** The system should process the uploaded file and update the inventory accordingly.
**And:** A confirmation message should be displayed indicating successful import of the inventory data.
**And:** Any errors encountered during the import process should be listed and addressed.

### Analysis of Logic and Code

Based on the typical functionalities of inventory management in OpenCart, the above scenarios cover various aspects including adding and removing products, checking stock statuses, updating prices based on stock levels, handling negative inventory values, exporting and importing inventory reports.

The codebase context provided does not offer specific methods or classes related to inventory management, so these scenarios are generated based on common practices and expected functionalities in an OpenCart-based e-commerce platform. To fully automate these tests, one would typically use a tool like Selenium WebDriver to interact with the web interface and verify the behavior described in the Gherkin scenarios.

## MODULE: API & Headless Modules
---
To generate comprehensive Gherkin scenarios for testing the 'API & Headless Modules' module in OpenCart, we need to analyze the provided namespace context and understand the structure and functionality of the module. However, since the context only shows repeated namespaces without any specific method or class names, it's challenging to write detailed test scenarios without additional information about the actual implementation details.

Assuming the 'API & Headless Modules' module is part of an OpenCart extension that provides APIs for headless applications, we can infer some common functionalities such as product retrieval, customer authentication, and order management. Below are some example Gherkin scenarios based on these assumptions:

### Feature: Product Retrieval via API

```gherkin
Feature: Retrieve Products from API
  As a developer
  I want to ensure that products can be retrieved via the API
  So that headless applications can access product data

  Scenario Outline: Retrieve a list of products
    Given the API endpoint "/api/products" exists
    And the user has valid credentials
    When the user sends a GET request to "/api/products"
    Then the response status should be 200 OK
    And the response body should contain a list of products
    Examples:
      | productId | productName | price |
      | 1         | Laptop       | 999   |
      | 2         | Smartphone    | 499   |

  Scenario: Retrieve a single product by ID
    Given the API endpoint "/api/products/{productId}" exists
    And the user has valid credentials
    When the user sends a GET request to "/api/products/1"
    Then the response status should be 200 OK
    And the response body should contain the product with ID 1
```

### Feature: Customer Authentication via API

```gherkin
Feature: Customer Authentication via API
  As a developer
  I want to ensure that customers can authenticate via the API
  So that headless applications can manage customer sessions

  Scenario Outline: Successful login
    Given the API endpoint "/api/login" exists
    And the user has valid credentials
    When the user sends a POST request to "/api/login" with username "<username>" and password "<password>"
    Then the response status should be 200 OK
    And the response body should contain a valid token
    Examples:
      | username | password |
      | admin    | admin    |
      | user     | pass123  |

  Scenario: Unsuccessful login due to invalid credentials
    Given the API endpoint "/api/login" exists
    And the user has invalid credentials
    When the user sends a POST request to "/api/login" with username "invalid" and password "wrong"
    Then the response status should be 401 Unauthorized
    And the response body should indicate authentication failure
```

### Feature: Order Management via API

```gherkin
Feature: Order Management via API
  As a developer
  I want to ensure that orders can be managed via the API
  So that headless applications can process transactions

  Scenario Outline: Create a new order
    Given the API endpoint "/api/orders" exists
    And the user has valid credentials
    When the user sends a POST request to "/api/orders" with order details
    Then the response status should be 201 Created
    And the response body should contain the newly created order details
    Examples:
      | customerId | productId | quantity |
      | 1          | 1         | 1        |

  Scenario: Get order details by ID
    Given the API endpoint "/api/orders/{orderId}" exists
    And the user has valid credentials
    When the user sends a GET request to "/api/orders/1"
    Then the response status should be 200 OK
    And the response body should contain the order with ID 1
```

### Analysis of Logic and Code

Based on the provided namespaces and assuming a typical RESTful API architecture in OpenCart, the 'API & Headless Modules' module likely involves several key components:

1. **Controllers**: These handle incoming HTTP requests and invoke appropriate service methods.
2. **Services**: These encapsulate business logic and interact with the database or other services.
3. **Models**: These represent the data entities and provide CRUD operations.
4. **Authentication**: This ensures that only authorized users can access certain endpoints.
5. **Validation**: This checks the validity of input data before processing.

For each scenario, the tests would typically involve:
- Setting up the necessary environment (e.g., initializing databases, creating mock objects).
- Sending HTTP requests to the specified endpoints.
- Verifying the response status and content.
- Cleaning up resources after the tests.

Without more specific details about the actual implementation, these scenarios provide a starting point for testing the basic functionalities of the 'API & Headless Modules' module. Additional scenarios would be needed to cover edge cases, error handling, and performance considerations.

## MODULE: Coupon and Discount System
---
**Feature: Coupon and Discount System**

**Scenario 1: Apply Valid Coupon Code**
Given the customer is logged into the system
And has an active coupon with a valid code "SUM25"
When the customer applies the coupon code "SUM25" at checkout
Then the discount should be applied correctly to the total amount
And the coupon usage should be recorded in the database

**Scenario 2: Apply Invalid Coupon Code**
Given the customer is logged into the system
And does not have an active coupon with the code "INVALIDCODE"
When the customer attempts to apply the coupon code "INVALIDCODE" at checkout
Then an error message should be displayed indicating the invalid coupon code
And no discount should be applied to the total amount

**Scenario 3: Remove Applied Coupon**
Given the customer has applied a valid coupon with code "SUM25" at checkout
When the customer removes the coupon from their cart
Then the previously applied discount should be removed from the total amount
And the coupon usage record should be updated accordingly

**Scenario 4: Multiple Coupons Application**
Given the customer is logged into the system
And has two active coupons with codes "SUM25" and "DISCOUNT10"
When both coupon codes are applied at checkout
Then both discounts should be applied correctly to the total amount
And both coupon usage records should be recorded in the database

**Scenario 5: Expiry Date Check**
Given the customer is logged into the system
And has an active coupon with a valid code "EXPIREDCOUPON" that has expired
When the customer attempts to apply the coupon code "EXPIREDCOUPON" at checkout
Then an error message should be displayed indicating the expired coupon code
And no discount should be applied to the total amount

**Scenario 6: Minimum Purchase Amount Check**
Given the customer is logged into the system
And has an active coupon with a valid code "MINIMUMCOUPON" requiring a minimum purchase of $100
And the customer's current cart total is $80
When the customer attempts to apply the coupon code "MINIMUMCOUPON" at checkout
Then an error message should be displayed indicating the minimum purchase requirement is not met
And no discount should be applied to the total amount

**Scenario 7: Maximum Usage Limit Check**
Given the customer is logged into the system
And has an active coupon with a valid code "LIMITEDCOUPON" with a maximum usage limit of 2 per user
And the customer has already used this coupon once
When the customer attempts to apply the coupon code "LIMITEDCOUPON" at checkout again
Then an error message should be displayed indicating the coupon usage limit has been reached
And no discount should be applied to the total amount

**Scenario 8: Customer Group Restrictions Check**
Given the customer is logged into the system as a guest
And has an active coupon with a valid code "CUSTOMERGROUPCOUPON" restricted to registered customers only
When the customer attempts to apply the coupon code "CUSTOMERGROUPCOUPON" at checkout
Then an error message should be displayed indicating the coupon is not available for guests
And no discount should be applied to the total amount

**Scenario 9: Product Category Restrictions Check**
Given the customer is logged into the system
And has an active coupon with a valid code "CATEGORYCOUPON" restricted to products in the "Electronics" category
And the customer's cart contains products from other categories
When the customer attempts to apply the coupon code "CATEGORYCOUPON" at checkout
Then an error message should be displayed indicating the coupon is not applicable to the selected products
And no discount should be applied to the total amount

**Scenario 10: Discount Type Validation**
Given the customer is logged into the system
And has an active coupon with a valid code "PERCENTAGECOUPON" offering a percentage discount
And has another active coupon with a valid code "FIXEDAMOUNTCOUPON" offering a fixed amount discount
When both coupon codes are applied at checkout
Then both discounts should be applied correctly to the total amount
And both coupon usage records should be recorded in the database

This set of scenarios covers various aspects of the Coupon and Discount System in OpenCart, including valid and invalid coupon codes, multiple coupon applications, expiry date checks, minimum purchase requirements, usage limits, customer group restrictions, product category restrictions, discount type validation, and error handling for different types of input and states.