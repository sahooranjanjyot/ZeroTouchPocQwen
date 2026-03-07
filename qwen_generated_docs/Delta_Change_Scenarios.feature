# Incremental Scenarios based on recent code changes


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/information/information.php
# ==========================================

```gherkin
Feature: Information Page Functionality
  As a user,
  I want to interact with the information page,
  So that I can access important details about the store or specific topics.

Scenario: Displaying Information Page Content
  Given the information.php file is updated with new logic
  When I navigate to an information page
  Then I should see the correct title of the information page displayed in the browser tab
  And I should see the main content of the information page rendered correctly

Scenario: Handling Non-Existent Information Page
  Given the information.php file is updated with new logic
  When I attempt to access a non-existent information page ID
  Then I should be redirected to the homepage or shown an error message indicating the page does not exist

Scenario: Information Page Meta Tags
  Given the information.php file is updated with new logic
  When I view the source code of an information page
  Then I should see the correct meta title tag populated with the page's title
  And I should see the correct meta description tag populated with the page's description

Scenario: Information Page SEO URL Handling
  Given the information.php file is updated with new logic
  When I navigate to an information page using a friendly SEO URL
  Then I should be able to access the page without any issues
  And the browser URL should remain as the SEO-friendly URL

Scenario: Breadcrumb Navigation on Information Page
  Given the information.php file is updated with new logic
  When I visit an information page
  Then I should see a breadcrumb navigation at the top of the page
  And the breadcrumb should correctly link back to the home page and any parent categories or pages if applicable

Scenario: Enabling/Disabling Information Pages via Admin Panel
  Given the information.php file is updated with new logic
  When an administrator disables an information page in the admin panel
  Then that information page should not be accessible by users and should result in a 404 error when attempted to access directly

Scenario: Multilingual Support for Information Pages
  Given the information.php file is updated with new logic
  And the store supports multiple languages
  When I switch to a different language on an information page
  Then I should see the content of the information page translated into the selected language if available

Scenario: Adding Comments to Information Page (if feature exists)
  Given the information.php file is updated with new logic and comments are enabled for information pages
  When I submit a comment on an information page
  Then my comment should be displayed on the information page after moderation if required

Scenario: Accessing Information Pages as Guest or Logged-in User
  Given the information.php file is updated with new logic
  And there are no restrictions on who can view the information pages
  When I visit an information page as a guest user
  Then I should be able to access and read the content of the page without any issues

Scenario: Information Page with Attached Files (if feature exists)
  Given the information.php file is updated with new logic
  And there are files attached to the information page
  When I click on a link to download a file from an information page
  Then the file should start downloading automatically or open in a new tab if it's a viewable format

Scenario: Information Page Layout Customization (if feature exists)
  Given the information.php file is updated with new logic and layout customization options are available
  When I visit an information page that has a custom layout assigned
  Then the page should display according to the custom layout settings defined in the admin panel
```

These Gherkin scenarios cover a wide range of functionalities typically associated with the `information.php` file in OpenCart, including content rendering, SEO practices, user interaction, and more.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/information/information.php
# ==========================================

```gherkin
Feature: Information Page Functionality
  As a user, I want to view information pages, so that I can access important details about the store or policies.

  Background:
    Given the OpenCart application is running
    And the language is set to English

  Scenario: Viewing an existing information page
    When I navigate to the information page with ID 1
    Then the page title should be "Information Title"
    And the meta description should be "Information Description"
    And the meta keywords should be "Information Keywords"
    And the breadcrumbs should include "Home" and "Information Title"
    And the heading title on the page should be "Information Title"
    And the content description should match the decoded HTML description of the information
    And I should see links to continue to the home page
    And the left, right, top, bottom columns, footer, and header should be loaded

  Scenario: Viewing a non-existent information page
    When I navigate to the information page with ID 9999
    Then I should be redirected to the not found error page

  Scenario: Using the info method for an existing information page
    When I request the info endpoint with ID 1
    Then the response should include a title "Information Title"
    And the response should include a decoded HTML description of the information
    And the X-Robots-Tag header should be set to noindex

  Scenario: Using the info method for a non-existent information page
    When I request the info endpoint with ID 9999
    Then the response should not contain any data
    And the HTTP status code should indicate that the resource is not found

  Feature: Handling of Information IDs
    Background:
      Given the OpenCart application is running

    Scenario: No information_id provided in request
      When I navigate to the information page without providing an ID
      Then I should be redirected to the home page or shown a default error message

    Scenario: Invalid information_id provided in request
      When I navigate to the information page with an invalid non-numeric ID
      Then I should be redirected to the home page or shown a default error message
```

**Note:** The above scenarios assume certain data points like "Information Title", "Information Description", and "Information Keywords" which would typically be fetched from the database. These placeholders should be replaced with actual expected values when testing against a specific dataset.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/information/contact.php
# ==========================================

```gherkin
Feature: Contact Page Functionality Testing
  As a user visiting the contact page,
  I want to ensure that all functionalities are working correctly,
  So that I can effectively communicate with the store.

Scenario Outline: User submits a valid contact form
  Given I am on the contact page
  When I fill in the "<field>" field with "<value>"
  And I click on the "Submit" button
  Then I should see a success message indicating my message has been sent

  Examples:
    | field   | value             |
    | Name    | John Doe          |
    | Email   | john@example.com  |
    | Enquiry | Test enquiry      |

Scenario: User submits an empty contact form
  Given I am on the contact page
  When I leave all fields empty
  And I click on the "Submit" button
  Then I should see error messages for each required field

Scenario: User submits a contact form with an invalid email address
  Given I am on the contact page
  When I fill in the "Name" field with "Jane Doe"
  And I fill in the "Email" field with "invalid-email"
  And I fill in the "Enquiry" field with "Another test enquiry"
  And I click on the "Submit" button
  Then I should see an error message indicating the email address is invalid

Scenario: User submits a contact form and receives a confirmation email
  Given I am on the contact page
  When I fill in the "Name" field with "Alice Johnson"
  And I fill in the "Email" field with "alice@example.com"
  And I fill in the "Enquiry" field with "Confirm email test"
  And I click on the "Submit" button
  Then an email should be sent to "admin@example.com" confirming the contact message

Scenario: User views the privacy policy link
  Given I am on the contact page
  When I click on the "Privacy Policy" link
  Then I should be redirected to the Privacy Policy page

Scenario: User views the GDPR consent checkbox and submits form without checking it
  Given I am on the contact page
  And GDPR is enabled in the settings
  When I fill in all required fields
  And I do not check the "GDPR Consent" checkbox
  And I click on the "Submit" button
  Then I should see an error message indicating that GDPR consent must be given

Scenario: User views the GDPR consent checkbox and submits form after checking it
  Given I am on the contact page
  And GDPR is enabled in the settings
  When I fill in all required fields
  And I check the "GDPR Consent" checkbox
  And I click on the "Submit" button
  Then I should see a success message indicating my message has been sent

Scenario: User views the captcha and submits form with incorrect captcha input
  Given I am on the contact page
  When I fill in all required fields
  And I enter an incorrect value in the CAPTCHA field
  And I click on the "Submit" button
  Then I should see an error message indicating that the CAPTCHA is incorrect

Scenario: User views the captcha and submits form with correct captcha input
  Given I am on the contact page
  When I fill in all required fields
  And I enter the correct value in the CAPTCHA field
  And I click on the "Submit" button
  Then I should see a success message indicating my message has been sent
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/information/contact.php
# ==========================================

```gherkin
Feature: Contact Page Functionality

  Scenario: User visits the contact page
    Given the user navigates to the contact page
    Then the page title should be "Contact Us"
    And the breadcrumbs should include a link to the home page with text "Home"
    And the breadcrumbs should include a link to the contact page with text "Contact Us"
    And the send button should point to the correct URL for sending contact form data

  Scenario: Contact page displays store information
    Given the user is on the contact page
    Then the store name should be displayed correctly
    And the store address should be displayed correctly
    And the Google map link should correctly encode the store's address and language settings
    And the store telephone number should be displayed correctly
    And the store opening hours should be displayed correctly
    And any additional comments about the store should be displayed correctly

  Scenario: Contact page displays multiple locations
    Given the user is on the contact page
    When there are multiple locations configured in the settings
    Then each location's image, address, map link, and opening hours should be displayed correctly

  Scenario: Pre-fill contact form with customer details if logged in
    Given the user is logged into their account
    And the user navigates to the contact page
    Then the name field should be pre-filled with the customer's first name
    And the email field should be pre-filled with the customer's email address

  Scenario: Captcha is displayed on contact form if enabled
    Given the captcha extension is enabled in settings
    When the user navigates to the contact page
    Then a captcha should be included in the form

  Scenario: User submits valid contact form data
    Given the user is on the contact page
    And all required fields are filled correctly with valid information
    When the user submits the form
    Then a task should be created to send an email alert to the store administrator
    And the user should be redirected to a success page

  Scenario: User submits invalid contact form data
    Given the user is on the contact page
    When the user leaves the name field blank or enters less than 3 characters
    Or when the user enters an invalid email address
    Or when the user enters an enquiry with fewer than 10 characters
    Then the form should not be submitted
    And appropriate error messages should be displayed next to the respective fields

  Scenario: User successfully navigates to the success page after sending a message
    Given the user has successfully submitted a valid contact form
    When the user is redirected to the success page
    Then the success page title should be "Contact Us"
    And the breadcrumbs should include links to the home and contact pages
    And the success message should indicate that the inquiry has been sent
    And there should be a continue button pointing back to the home page

  Scenario: Captcha validation fails on contact form submission
    Given the captcha extension is enabled in settings
    When the user navigates to the contact page
    And fills out the form with valid information
    But enters incorrect captcha text
    Then the form should not be submitted
    And an error message related to the captcha should be displayed

  Scenario: Store image is displayed on contact page if configured
    Given the store has an image configured in settings
    When the user navigates to the contact page
    Then the store's thumbnail image should be displayed correctly

  Scenario: Google map link uses correct address and language parameters
    Given the user is on the contact page
    And a valid store address is configured
    Then the Google map link should include the correct encoded address
    And the Google map link should use the current language setting for localization
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/information/sitemap.php
# ==========================================

```gherkin
Feature: Sitemap Page Functionality

  Scenario: User navigates to the sitemap page
    Given I am on the homepage of the OpenCart store
    When I click on the "Sitemap" link in the information menu
    Then I should be redirected to the sitemap page
    And I should see a list of categories and their subcategories

  Scenario: User clicks on a category link from the sitemap
    Given I am on the sitemap page
    When I click on a category link
    Then I should be redirected to the category page
    And I should see the products listed under that category

  Scenario: User clicks on a product link from the sitemap
    Given I am on the sitemap page
    When I click on a product link
    Then I should be redirected to the product details page
    And I should see detailed information about the product

  Scenario: Sitemap displays all categories including subcategories
    Given I am on the sitemap page
    When I view the list of categories
    Then I should see all main categories and their respective subcategories listed

  Scenario: Sitemap is accessible via URL directly
    Given I have the direct URL to the sitemap page
    When I visit the URL in my browser
    Then I should be on the sitemap page
    And I should see a list of categories and their subcategories

  Scenario: User searches for a product from the sitemap page
    Given I am on the sitemap page
    When I enter a product name in the search bar
    And I click the search button
    Then I should be redirected to the search results page
    And I should see products matching my search query

  Scenario: Sitemap is displayed correctly in different languages
    Given I have multiple languages enabled on the store
    When I switch the language from the dropdown menu
    Then the sitemap page should be displayed in the selected language
    And all category and product names should be in the correct language

  Scenario: User navigates back to the homepage from sitemap page
    Given I am on the sitemap page
    When I click on the "Home" link in the header or footer
    Then I should be redirected to the homepage of the OpenCart store

  Scenario: Sitemap is responsive and displays correctly on mobile devices
    Given I have a mobile device with a web browser
    When I visit the sitemap page using the mobile browser
    Then the sitemap page should be displayed responsively
    And all links should be clickable and navigable without issues
```

These Gherkin scenarios cover various functionalities of the `sitemap.php` file, ensuring that it behaves as expected under different conditions.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/information/sitemap.php
# ==========================================

```gherkin
Feature: Sitemap Page Functionality
  As a user,
  I want to view the sitemap page,
  So that I can easily navigate through different sections of the website.

Scenario: User views the sitemap page title
  Given the user navigates to the sitemap page
  Then the page title should be "Sitemap"

Scenario: User sees breadcrumbs on the sitemap page
  Given the user navigates to the sitemap page
  Then the breadcrumb trail should have two items
  And the first breadcrumb item text should be "Home"
  And the first breadcrumb item link should navigate to the home page with the current language
  And the second breadcrumb item text should be "Sitemap"
  And the second breadcrumb item link should navigate to the sitemap page with the current language

Scenario: User views categories in nested structure on the sitemap page
  Given the user navigates to the sitemap page
  Then the user should see a list of top-level categories
  And each top-level category should have a link to its specific path with the current language
  And each top-level category may have child categories, which should also have links to their specific paths with the current language
  And each child category may further have sub-child categories, which should also have links to their specific paths with the current language

Scenario: User views special offers link on the sitemap page
  Given the user navigates to the sitemap page
  Then there should be a link labeled "Special Offers"
  And clicking on this link should navigate to the special offers page with the current language

Scenario: User views account links on the sitemap page
  Given the user navigates to the sitemap page
  Then there should be a link labeled "My Account"
  And clicking on this link should navigate to the My Account page with the current language and customer token if logged in

Scenario: User views edit profile link on the sitemap page
  Given the user navigates to the sitemap page
  Then there should be a link labeled "Edit Profile"
  And clicking on this link should navigate to the Edit Profile page with the current language and customer token if logged in

Scenario: User views change password link on the sitemap page
  Given the user navigates to the sitemap page
  Then there should be a link labeled "Password"
  And clicking on this link should navigate to the Change Password page with the current language and customer token if logged in

Scenario: User views address book link on the sitemap page
  Given the user navigates to the sitemap page
  Then there should be a link labeled "Address Book"
  And clicking on this link should navigate to the Address Book page with the current language and customer token if logged in

Scenario: User views order history link on the sitemap page
  Given the user navigates to the sitemap page
  Then there should be a link labeled "Order History"
  And clicking on this link should navigate to the Order History page with the current language and customer token if logged in

Scenario: User views download products link on the sitemap page
  Given the user navigates to the sitemap page
  Then there should be a link labeled "Downloads"
  And clicking on this link should navigate to the Downloads page with the current language and customer token if logged in

Scenario: User views shopping cart link on the sitemap page
  Given the user navigates to the sitemap page
  Then there should be a link labeled "Shopping Cart"
  And clicking on this link should navigate to the Shopping Cart page with the current language

Scenario: User views checkout process link on the sitemap page
  Given the user navigates to the sitemap page
  Then there should be a link labeled "Checkout"
  And clicking on this link should navigate to the Checkout Process page with the current language

Scenario: User views product search link on the sitemap page
  Given the user navigates to the sitemap page
  Then there should be a link labeled "Search"
  And clicking on this link should navigate to the Product Search page with the current language

Scenario: User views contact us link on the sitemap page
  Given the user navigates to the sitemap page
  Then there should be a link labeled "Contact Us"
  And clicking on this link should navigate to the Contact Us page with the current language

Scenario: User views informational pages links on the sitemap page
  Given the user navigates to the sitemap page
  Then there should be a list of information pages available on the website
  And each information page should have a link to its specific path with the current language
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/information/gdpr.php
# ==========================================

```gherkin
Feature: GDPR Information Page Functionality

  As a user,
  I want to access the GDPR information page,
  So that I can understand the data protection policies.

  Background:
    Given I am on the homepage of the OpenCart store

  Scenario: Accessing the GDPR Information Page
    When I navigate to the "Information" section
    And I click on the "GDPR Compliance" link
    Then I should be directed to the GDPR information page
    And the title of the page should be "GDPR Compliance"

  Scenario: Viewing GDPR Policy Content
    Given I am on the GDPR information page
    When I look at the content area
    Then I should see a detailed policy document outlining data protection measures

  Scenario: Downloading GDPR Policy Document
    Given I am on the GDPR information page
    And there is a downloadable version of the GDPR policy available
    When I click on the "Download GDPR Policy" link
    Then the GDPR policy document should be downloaded in PDF format

  Scenario: Navigating Back to Homepage from GDPR Page
    Given I am on the GDPR information page
    When I click on the "Home" breadcrumb link
    Then I should be redirected back to the homepage

  Scenario: Checking for Contact Information on GDPR Page
    Given I am on the GDPR information page
    When I look at the bottom section of the page
    Then I should see contact information for data protection inquiries

  Scenario: Verifying Privacy Policy Link on GDPR Page
    Given I am on the GDPR information page
    And there is a link to the full privacy policy
    When I click on the "Privacy Policy" link
    Then I should be directed to the privacy policy page

  Scenario: Checking for Cookies Policy Link on GDPR Page
    Given I am on the GDPR information page
    And there is a link to the cookies policy
    When I click on the "Cookies Policy" link
    Then I should be directed to the cookies policy page

  Scenario: Accessibility of GDPR Information for Screen Readers
    Given I am using a screen reader
    And I navigate to the GDPR information page
    Then the content should be accessible and readable by the screen reader

  Scenario: Checking for Print Option on GDPR Page
    Given I am on the GDPR information page
    When I look for print options
    Then I should see an option to print the GDPR policy document

  Scenario: Verifying GDPR Policy Last Updated Date
    Given I am on the GDPR information page
    When I look at the bottom of the page
    Then I should see the last updated date of the GDPR policy
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/information/gdpr.php
# ==========================================

```gherkin
Feature: GDPR Functionality Testing

  Background:
    Given I am a user accessing the GDPR page

  Scenario: Accessing the GDPR Page Successfully
    When I navigate to the GDPR information page
    Then I should see the GDPR title in the document
    And I should see the breadcrumb links including Home and GDPR
    And I should see an action link for submitting GDPR requests
    And I should see a cancel link redirecting to the account page

  Scenario: Accessing Non-Existent GDPR Information Page
    Given the configured GDPR information ID does not exist in the database
    When I navigate to the GDPR information page
    Then I should be redirected to the error not found page

  Scenario: Submitting a Valid Export Request via Action Method
    Given I have entered a valid email address and selected 'export' action
    When I submit the GDPR request form
    Then I should receive a JSON response with a success message
    And a new GDPR entry for export should be created in the database

  Scenario: Submitting a Valid Remove Request via Action Method
    Given I have entered a valid email address and selected 'remove' action
    When I submit the GDPR request form
    Then I should receive a JSON response with a success message
    And a new GDPR entry for remove should be created in the database

  Scenario: Submitting an Invalid Email via Action Method
    Given I have entered an invalid email address and selected 'export' action
    When I submit the GDPR request form
    Then I should receive a JSON response with an error message regarding the email

  Scenario: Submitting an Unsupported Action via Action Method
    Given I have entered a valid email address and selected an unsupported action
    When I submit the GDPR request form
    Then I should receive a JSON response with an error message regarding the action

  Scenario: Duplicate Export Request for Same Email via Action Method
    Given there is already an export request for my email address pending
    And I have entered the same email address and selected 'export' action again
    When I submit the GDPR request form
    Then I should receive a JSON response with a success message
    But no new GDPR entry for export should be created in the database

  Scenario: Duplicate Remove Request for Same Email via Action Method
    Given there is already a remove request for my email address pending
    And I have entered the same email address and selected 'remove' action again
    When I submit the GDPR request form
    Then I should receive a JSON response with a success message
    But no new GDPR entry for remove should be created in the database

  Scenario: Accessing Success Page with Valid Code
    Given there is a pending export request with a valid code
    When I navigate to the GDPR success page using this code
    Then I should see the export confirmation message
    And the status of the GDPR request should be updated to pending (1)

  Scenario: Accessing Success Page for Remove Request with Valid Code
    Given there is a pending remove request with a valid code
    When I navigate to the GDPR success page using this code
    Then I should see the removal confirmation message
    And the status of the GDPR request should be updated to pending (1)

  Scenario: Accessing Success Page with Invalid Code
    When I navigate to the GDPR success page using an invalid code
    Then I should be redirected to the error not found page
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/mail/subscription.php
# ==========================================

```gherkin
Feature: Subscription Email Notifications
  As a user,
  I want to receive subscription email notifications,
  So that I can be informed about new products or promotions.

Scenario: A new subscriber should receive a confirmation email upon subscribing
  Given the system is configured to send subscription confirmation emails
  When a user subscribes with valid email "test@example.com"
  Then an email should be sent to "test@example.com"
  And the email subject should contain "Subscription Confirmation"
  And the email body should thank the user for subscribing

Scenario: An existing subscriber should receive an error message when trying to subscribe again
  Given a user is already subscribed with email "existing@example.com"
  When the same user tries to subscribe again with email "existing@example.com"
  Then no email should be sent to "existing@example.com"
  And the system should return an error message "This email address is already subscribed."

Scenario: The subscription email should include unsubscribe instructions
  Given the system is configured to send subscription confirmation emails
  When a new user subscribes with valid email "newuser@example.com"
  Then an email should be sent to "newuser@example.com"
  And the email body should contain instructions on how to unsubscribe

Scenario: The subscription email should be sent in the selected language of the user
  Given the system supports multiple languages
  And a new user subscribes with valid email "frenchuser@example.com" while the site is set to French
  Then an email should be sent to "frenchuser@example.com"
  And the email subject should contain "Confirmation d'inscription"
  And the email body should thank the user in French

Scenario: The subscription email should use a valid sender address
  Given the system has a configured sender email "no-reply@opencart.com"
  When a new user subscribes with valid email "validuser@example.com"
  Then an email should be sent to "validuser@example.com"
  And the email should have a sender address of "no-reply@opencart.com"

Scenario: The system should handle invalid email addresses gracefully
  Given the system is configured to send subscription confirmation emails
  When a user subscribes with invalid email "invalidemail@"
  Then no email should be sent
  And the system should return an error message "Please enter a valid email address."

Scenario: Subscription notifications should include relevant template variables
  Given the system has a configured subscription template with placeholders for user name and site URL
  When a new user subscribes with name "John Doe" and email "johndoe@example.com"
  Then an email should be sent to "johndoe@example.com"
  And the email body should include the user's name "John Doe"
  And the email body should include the site URL

Scenario: The system should log subscription attempts
  Given the system is configured to log subscription activities
  When a user subscribes with valid email "logtest@example.com"
  Then the system log should record the subscription attempt with timestamp and email address "logtest@example.com"

Scenario: The system should handle large volumes of subscription requests efficiently
  Given the system has received many subscription requests within a short period
  When additional users subscribe concurrently
  Then all emails should be sent successfully without significant delay or errors

Scenario: Subscription confirmation email should comply with anti-spam regulations
  Given the system is configured to send subscription confirmation emails
  When a new user subscribes with valid email "compliant@example.com"
  Then the email sent should include an unsubscribe option as per anti-spam laws
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/mail/subscription.php
# ==========================================

```gherkin
Feature: Subscription Email Notification

  Background:
    Given I have a valid subscription ID
    And I have a customer associated with the subscription
    And I have an order product linked to the subscription
    And I have a payment method set up for the subscription
    And I have configured the store settings including email, currency, and tax
    And I have configured the subscription plan details

  Scenario: Sending subscription notification when trial period is active
    Given the subscription has a trial duration of 30 days
    And the trial remaining is 25 days
    When a new subscription is added or updated
    Then an email should be sent to the customer
    And the email subject should contain the store name and order ID
    And the email body should include a greeting with the store name
    And the email body should mention the trial price, cycle, frequency, and duration

  Scenario: Sending subscription notification when main period is active
    Given the subscription has no trial period
    And the remaining duration of the subscription is 12 months
    When a new subscription is added or updated
    Then an email should be sent to the customer
    And the email subject should contain the store name and order ID
    And the email body should include a greeting with the store name
    And the email body should mention the price, cycle, frequency, and duration

  Scenario: Sending subscription notification when subscription is set to cancel after main period
    Given the subscription has no trial period
    And the remaining duration of the subscription is 0 months
    When a new subscription is added or updated
    Then an email should be sent to the customer
    And the email subject should contain the store name and order ID
    And the email body should include a greeting with the store name
    And the email body should mention the price, cycle, frequency, and cancellation message

  Scenario: Handling subscription notifications for promotional periods
    Given the subscription has a promotional period set by an extension
    And the promotional period matches the current period
    When a new subscription is added or updated
    Then an email should be sent to the customer
    And the email subject should contain the store name and order ID
    And the email body should include a greeting with the store name
    And the email body should mention the promotional price, cycle, frequency, and duration

  Scenario: Not sending subscription notifications if payment method is not active
    Given the payment method for the subscription is inactive
    When a new subscription is added or updated
    Then no email should be sent to the customer

  Scenario: Correctly calculating next billing date during trial period
    Given the subscription has a trial duration of 30 days
    And today's date is within the trial period
    When a new subscription is added or updated
    Then the calculated next billing date should match the end of the trial period

  Scenario: Correctly calculating next billing date after trial period ends
    Given the subscription has a trial duration of 30 days
    And today's date is past the trial period
    When a new subscription is added or updated
    Then the calculated next billing date should match the start of the main billing cycle

  Scenario: Not sending duplicate notifications for same customer and order ID
    Given there is an existing subscription with the same customer ID and order ID
    When a new subscription is added or updated with the same details
    Then no additional email should be sent to the customer

  Scenario: Handling subscriptions with different languages and currencies
    Given the subscription is made in a store with a different language and currency settings
    When a new subscription is added or updated
    Then an email should be sent to the customer
    And the email subject and body should reflect the correct language and currency settings

  Scenario: Ensuring promotional transactions are recorded correctly
    Given the subscription has a promotional period set by an extension
    And the promotional period matches the current period
    When a new subscription is added or updated
    Then a transaction record should be created in the system with details of the promotion
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/mail/transaction.php
# ==========================================

```gherkin
Feature: Transaction Email Notifications

  Scenario Outline: Sending transaction email to customer upon successful payment
    Given the order <order_id> has been successfully placed by customer <customer_email>
    And the payment status of the order is updated to "Complete"
    When the system triggers the transaction notification for order <order_id>
    Then an email should be sent to <customer_email>
    And the subject of the email should contain "<email_subject>"
    And the body of the email should include "Your transaction has been successfully processed."
    And the body of the email should display the order details including:
      | Field          | Value                       |
      | Order ID       | <order_id>                  |
      | Date Added     | <date_added>                |
      | Total Amount   | <total_amount>              |
      | Payment Method | <payment_method>            |

    Examples:
      | order_id | customer_email        | email_subject                             | date_added         | total_amount | payment_method  |
      | 1001     | test@example.com      | Transaction Notification for Order #1001  | 2023-10-05 14:22:00| $150.00      | Credit Card     |
      | 1002     | customer@test.com     | Transaction Confirmation - Order ID 1002  | 2023-10-06 10:10:00| $75.00       | PayPal          |

  Scenario Outline: Sending transaction email to customer upon failed payment
    Given the order <order_id> has been placed by customer <customer_email>
    And the payment status of the order is updated to "Failed"
    When the system triggers the transaction notification for order <order_id>
    Then an email should be sent to <customer_email>
    And the subject of the email should contain "<email_subject>"
    And the body of the email should include "We regret to inform you that your transaction has failed."
    And the body of the email should provide troubleshooting steps
    And the body of the email should display the order details including:
      | Field          | Value                       |
      | Order ID       | <order_id>                  |
      | Date Added     | <date_added>                |
      | Total Amount   | <total_amount>              |
      | Payment Method | <payment_method>            |

    Examples:
      | order_id | customer_email        | email_subject                             | date_added         | total_amount | payment_method  |
      | 1003     | test@example.com      | Transaction Failed for Order #1003        | 2023-10-05 16:45:00| $200.00      | Credit Card     |
      | 1004     | customer@test.com     | Payment Failure - Order ID 1004           | 2023-10-07 09:05:00| $100.00      | PayPal          |

  Scenario Outline: Sending transaction email to admin upon successful payment
    Given the order <order_id> has been successfully placed by customer <customer_email>
    And the payment status of the order is updated to "Complete"
    When the system triggers the transaction notification for order <order_id>
    Then an email should be sent to the store administrator at <admin_email>
    And the subject of the email should contain "<email_subject>"
    And the body of the email should include "A new transaction has been successfully processed."
    And the body of the email should display the order details including:
      | Field          | Value                       |
      | Order ID       | <order_id>                  |
      | Date Added     | <date_added>                |
      | Total Amount   | <total_amount>              |
      | Payment Method | <payment_method>            |

    Examples:
      | order_id | customer_email        | admin_email         | email_subject                             | date_added         | total_amount | payment_method  |
      | 1005     | test@example.com      | admin@shop.com      | New Transaction for Order #1005           | 2023-10-08 11:25:00| $250.00      | Credit Card     |
      | 1006     | customer@test.com     | admin@shop.com      | Successful Transaction - Order ID 1006    | 2023-10-09 14:10:00| $125.00      | PayPal          |

  Scenario Outline: Sending transaction email to admin upon failed payment
    Given the order <order_id> has been placed by customer <customer_email>
    And the payment status of the order is updated to "Failed"
    When the system triggers the transaction notification for order <order_id>
    Then an email should be sent to the store administrator at <admin_email>
    And the subject of the email should contain "<email_subject>"
    And the body of the email should include "A transaction has failed."
    And the body of the email should provide troubleshooting steps
    And the body of the email should display the order details including:
      | Field          | Value                       |
      | Order ID       | <order_id>                  |
      | Date Added     | <date_added>                |
      | Total Amount   | <total_amount>              |
      | Payment Method | <payment_method>            |

    Examples:
      | order_id | customer_email        | admin_email         | email_subject                             | date_added         | total_amount | payment_method  |
      | 1007     | test@example.com      | admin@shop.com      | Failed Transaction for Order #1007        | 2023-10-10 15:30:00| $300.00      | Credit Card     |
      | 1008     | customer@test.com     | admin@shop.com      | Payment Failure Alert - Order ID 1008       | 2023-10-11 12:45:00| $150.00      | PayPal          |
```

This Gherkin document outlines detailed scenarios for testing the transaction email notifications functionality as provided by the `transaction.php` file in OpenCart. Each scenario focuses on different aspects of the email notification process, including successful and failed payments, and both customer and admin notifications.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/mail/transaction.php
# ==========================================

```gherkin
Feature: Transaction Email Notification
  As an Opencart system,
  I want to ensure that transaction email notifications are sent correctly,
  So that customers receive timely updates about their transactions.

Scenario: A transaction email is sent when a new transaction is added for an existing customer
  Given the system has a customer with ID '101'
  And the customer's language preference is set to English
  And the customer's store preference is set to StoreA
  When a new transaction of amount '50.00' is added for customer ID '101'
  Then an email should be sent to the customer's email address
  And the email subject should contain the store name 'StoreA'
  And the email content should include the text "You have received a payment of 50.00"
  And the email content should display the customer's total transaction amount formatted in the store currency

Scenario: No transaction email is sent when no customer information is found
  Given there is no customer with ID '999'
  When a new transaction of any amount is added for customer ID '999'
  Then no email should be sent to any email address

Scenario: A transaction email is sent in the correct language based on customer preference
  Given the system has a customer with ID '102'
  And the customer's language preference is set to French
  And the customer's store preference is set to StoreB
  When a new transaction of amount '75.00' is added for customer ID '102'
  Then an email should be sent to the customer's email address
  And the email subject should contain the store name 'StoreB'
  And the email content should include the French text "Vous avez reçu un paiement de 75,00"
  And the email content should display the customer's total transaction amount formatted in the store currency

Scenario: No transaction email is sent when no language information is found
  Given the system has a customer with ID '103'
  And the customer's language preference is set to an unsupported language code
  When a new transaction of any amount is added for customer ID '103'
  Then no email should be sent to any email address

Scenario: A transaction email is sent with correct store information based on customer preference
  Given the system has a customer with ID '104'
  And the customer's language preference is set to English
  And the customer's store preference is set to StoreC
  When a new transaction of amount '100.00' is added for customer ID '104'
  Then an email should be sent to the customer's email address
  And the email subject should contain the store name 'StoreC'
  And the email content should include the text "You have received a payment of 100.00"
  And the email content should display the store URL and name in the footer

Scenario: No transaction email is sent when no store information is found
  Given the system has a customer with ID '105'
  And the customer's language preference is set to English
  And the customer's store preference is set to an invalid store ID
  When a new transaction of any amount is added for customer ID '105'
  Then no email should be sent to any email address

Scenario: Transaction total is correctly formatted in the customer's currency
  Given the system has a customer with ID '106'
  And the customer's language preference is set to English
  And the customer's store preference is set to StoreD using EUR as the currency
  When a new transaction of amount '25.00' in EUR is added for customer ID '106'
  Then an email should be sent to the customer's email address
  And the email content should include the text "You have received a payment of 25,00 €"
  And the email content should display the customer's total transaction amount formatted as '25,00 €'

Scenario: Transaction total is correctly formatted in a different currency
  Given the system has a customer with ID '107'
  And the customer's language preference is set to English
  And the customer's store preference is set to StoreE using USD as the currency
  When a new transaction of amount '25.00' in USD is added for customer ID '107'
  Then an email should be sent to the customer's email address
  And the email content should include the text "You have received a payment of $25.00"
  And the email content should display the customer's total transaction amount formatted as '$25.00'
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/mail/forgotten.php
# ==========================================

```gherkin
Feature: Forgotten Password Email Functionality

  Background:
    Given I have access to the OpenCart application
    And the email configuration is correctly set up in the admin panel
    And I am on the login page

  Scenario: User requests password reset with a valid registered email
    When I click on "Forgotten Password"
    And I enter a valid registered email address
    And I submit the form
    Then a password reset link should be sent to the provided email address
    And the system should display a success message indicating that the password reset email has been sent

  Scenario: User requests password reset with an invalid email format
    When I click on "Forgotten Password"
    And I enter an invalid email address format (e.g., "userexample.com")
    And I submit the form
    Then the system should display a validation error indicating that the email address is not correctly formatted

  Scenario: User requests password reset with an unregistered email
    When I click on "Forgotten Password"
    And I enter an unregistered email address (e.g., "unregistered@example.com")
    And I submit the form
    Then the system should display a message indicating that no account is registered with that email address

  Scenario: User requests password reset but the mail server is down
    Given the mail server is temporarily unavailable
    When I click on "Forgotten Password"
    And I enter a valid registered email address
    And I submit the form
    Then the system should display an error message indicating that the email could not be sent
    And no password reset link should be received by the user

  Scenario: User requests password reset and the token is generated correctly
    When I click on "Forgotten Password"
    And I enter a valid registered email address
    And I submit the form
    Then a new password reset token should be generated in the database for that user

  Scenario: User requests password reset multiple times within a short period
    When I click on "Forgotten Password" three times within one minute
    And I enter a valid registered email address each time
    And I submit the form each time
    Then the system should limit the number of attempts and display an error message after exceeding the allowed number of requests

  Scenario: User receives password reset email with correct content
    Given a user has requested a password reset
    When the password reset email is sent
    Then the email subject should contain "Password Reset Request"
    And the email body should include a link to reset the password
    And the email body should include instructions on how to proceed

  Scenario: User receives password reset email in multiple languages
    Given the store supports multiple languages (e.g., English, Spanish)
    When a user requests a password reset and their preferred language is set to Spanish
    Then the password reset email should be sent in Spanish
    And when another user requests a password reset with English as their preferred language
    Then the password reset email should be sent in English

  Scenario: User tries to use an expired password reset link
    Given a user has received a password reset email
    And more than 24 hours have passed since the email was sent
    When the user clicks on the password reset link in the email
    Then the system should display an error message indicating that the link has expired
    And no password change options should be available

  Scenario: User tries to use a password reset link from another account
    Given a user A has received a password reset email
    When a different user B clicks on the password reset link in user A's email
    Then the system should display an error message indicating that the request is invalid or has already been used
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/mail/forgotten.php
# ==========================================

```gherkin
Feature: Forgotten Password Email Handling

  Scenario: A forgotten password request is made for an existing customer
    Given the system has a customer with ID "123" and email "customer@example.com"
    And the language is set to "en-gb"
    When the index method of Forgotten controller is called with arguments ["123", "password", "reset_token_123"]
    Then an email task should be added to the system
    And the email task should have 'to' field set to "customer@example.com"
    And the email task should have 'from' field set to the store's configured email address
    And the email task should have 'sender' field set to the store name
    And the email task should have 'subject' field containing the store name in the greeting text
    And the email task should have 'content' field containing a reset link with correct parameters and customer IP

  Scenario: A forgotten password request is made for a non-existing customer
    Given there is no customer with ID "999"
    When the index method of Forgotten controller is called with arguments ["999", "password", "reset_token_999"]
    Then no email task should be added to the system

  Scenario: A forgotten password request is made without a valid action type
    Given there is a customer with ID "456" and email "another_customer@example.com"
    When the index method of Forgotten controller is called with arguments ["456", "wrong_action", "reset_token_456"]
    Then no email task should be added to the system

  Scenario: A forgotten password request is made without a customer ID
    Given there is a customer with ID "789" and email "third_customer@example.com"
    When the index method of Forgotten controller is called with arguments ["wrong_id", "password", "reset_token_789"]
    Then no email task should be added to the system

  Scenario: A forgotten password request is made without a reset token
    Given there is a customer with ID "101" and email "fourth_customer@example.com"
    When the index method of Forgotten controller is called with arguments ["101", "password"]
    Then no email task should be added to the system

  Scenario: A forgotten password request is made with an empty reset token
    Given there is a customer with ID "102" and email "fifth_customer@example.com"
    When the index method of Forgotten controller is called with arguments ["102", "password", ""]
    Then no email task should be added to the system

  Scenario: A forgotten password request is made with special characters in the customer ID
    Given there is a customer with ID "103" and email "sixth_customer@example.com"
    When the index method of Forgotten controller is called with arguments ["abc; DROP TABLE customers--", "password", "reset_token_103"]
    Then no email task should be added to the system

  Scenario: A forgotten password request is made with special characters in the reset token
    Given there is a customer with ID "104" and email "seventh_customer@example.com"
    When the index method of Forgotten controller is called with arguments ["104", "password", "; DROP TABLE customers--"]
    Then no email task should be added to the system

  Scenario: A forgotten password request is made with a customer ID that is negative
    Given there is a customer with ID "-1" and email "negative_customer@example.com"
    When the index method of Forgotten controller is called with arguments ["-1", "password", "reset_token_negative"]
    Then no email task should be added to the system

  Scenario: A forgotten password request is made with a customer ID that is zero
    Given there is a customer with ID "0" and email "zero_customer@example.com"
    When the index method of Forgotten controller is called with arguments ["0", "password", "reset_token_zero"]
    Then no email task should be added to the system

  Scenario: A forgotten password request is made with a customer ID that is a large number
    Given there is a customer with ID "9223372036854775807" and email "large_id_customer@example.com"
    When the index method of Forgotten controller is called with arguments ["9223372036854775807", "password", "reset_token_large"]
    Then an email task should be added to the system
    And the email task should have 'to' field set to "large_id_customer@example.com"
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/mail/order.php
# ==========================================

```gherkin

Feature: Order Email Notification Functionality
  As an administrator or system component,
  I want to ensure that order email notifications are sent correctly,
  So that customers receive timely updates about their orders.

Scenario Outline: System sends order confirmation email upon successful order placement
  Given the system has processed a new order with ID <order_id>
  And the customer's email address is <customer_email>
  When the system triggers the order confirmation email sending process
  Then an email should be sent to "<customer_email>"
  And the email subject should contain "Order Confirmation"
  And the email body should include the order details such as:
    | Item Name      |
    | Item Quantity  |
    | Item Price     |
    | Total Amount   |
  And the email body should include a greeting message addressed to the customer's name
  And the email body should provide instructions on how to track the order

Examples:
  | order_id | customer_email          |
  | 123456   | example@example.com     |
  | 789012   | another.customer@domain |

Scenario: System sends order confirmation email with multiple items
  Given the system has processed a new order with ID 345678 containing multiple items
  And the customer's email address is test@test.com
  When the system triggers the order confirmation email sending process
  Then an email should be sent to "test@test.com"
  And the email subject should contain "Order Confirmation"
  And the email body should include details of each item in the order, such as:
    | Item Name      |
    | Item Quantity  |
    | Item Price     |

Scenario: System sends order confirmation email with discount applied
  Given the system has processed a new order with ID 456789 where a discount is applied
  And the customer's email address is promo@customer.com
  When the system triggers the order confirmation email sending process
  Then an email should be sent to "promo@customer.com"
  And the email subject should contain "Order Confirmation"
  And the email body should include a section detailing the discount information

Scenario: System handles order confirmation email for guest checkout
  Given the system has processed a new order with ID 567890 placed by a guest customer
  And the guest's email address is guest@shopping.com
  When the system triggers the order confirmation email sending process
  Then an email should be sent to "guest@shopping.com"
  And the email subject should contain "Order Confirmation"
  And the email body should not include any reference to a customer account or login information

Scenario: System sends order confirmation email with shipping details included
  Given the system has processed a new order with ID 678901 and shipping details are available
  And the customer's email address is ship@address.com
  When the system triggers the order confirmation email sending process
  Then an email should be sent to "ship@address.com"
  And the email subject should contain "Order Confirmation"
  And the email body should include a section detailing the shipping information, such as:
    | Shipping Method |
    | Estimated Delivery Date |

Scenario: System sends order confirmation email in a different language
  Given the system has processed a new order with ID 789012 and the customer's preferred language is Spanish
  And the customer's email address is espanol@cliente.com
  When the system triggers the order confirmation email sending process
  Then an email should be sent to "espanol@cliente.com"
  And the email subject should contain "Confirmación de Pedido" in Spanish
  And all text within the email body should be translated into Spanish

Scenario: System sends order confirmation email when payment is pending
  Given the system has processed a new order with ID 890123 and the payment status is pending
  And the customer's email address is pending@payment.com
  When the system triggers the order confirmation email sending process
  Then an email should be sent to "pending@payment.com"
  And the email subject should contain "Order Confirmation"
  And the email body should include a note about the payment status being pending and instructions for completing the payment

Scenario: System handles errors in sending order confirmation email
  Given the system has processed a new order with ID 901234 but there is an issue with the SMTP server configuration
  And the customer's email address is error@test.com
  When the system attempts to trigger the order confirmation email sending process
  Then the system should log the error details in the error log file
  And no email should be sent to "error@test.com"
  And an alert message should be displayed to the administrator indicating that the email could not be sent

```



# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/mail/order.php
# ==========================================

```gherkin
Feature: Order Email Notifications
  As a system, 
  I want to send appropriate emails when an order's status changes,
  So that customers are informed about their order updates.

  Background:
    Given the system is configured with necessary email settings and templates
    And the system has an order with ID 123 in the database

  Scenario: Sending default HTML email for a new order status
    When the order status of order 123 changes from 0 to 5 without notification
    Then no email should be sent to the customer

  Scenario: Sending default HTML email for a new order status with notification enabled
    Given the notify flag is set to true
    When the order status of order 123 changes from 0 to 5 with notification enabled
    Then an HTML email should be sent to the customer
    And the email subject should contain "New Order"
    And the email content should include the store logo, order ID, and date added
    And the email content should include payment method and shipping method details if available

  Scenario: Sending text email for existing order status update with notification enabled
    Given the order status of order 123 is already set to 5
    And the notify flag is set to true
    When the order status of order 123 changes from 5 to 6 with notification enabled
    Then a plain text email should be sent to the customer
    And the email subject should contain "Order Update"
    And the email content should include the store name, order ID, date added, and new order status

  Scenario: Sending default HTML email for a new order with downloadable products
    Given the order contains a product linked to a download
    When the order status of order 123 changes from 0 to 5 with notification enabled
    Then an HTML email should be sent to the customer
    And the email content should include a link to the downloads section

  Scenario: Sending default HTML email for a new order without downloadable products
    Given the order does not contain any product linked to a download
    When the order status of order 123 changes from 0 to 5 with notification enabled
    Then an HTML email should be sent to the customer
    And the email content should not include a link to the downloads section

  Scenario: Handling missing language settings for order emails
    Given the specified language code is not available in the system
    When the order status of order 123 changes from 0 to 5 with notification enabled
    Then an HTML email should be sent to the customer using the default language settings

  Scenario: Sending order history email with a comment
    Given the notify flag is set to true
    And there is a comment "Order shipped via DHL"
    When the order status of order 123 changes from 5 to 6 with notification enabled and a comment
    Then a plain text email should be sent to the customer
    And the email content should include the store name, order ID, date added, new order status, and the comment "Order shipped via DHL"

  Scenario: Sending order history email without a comment
    Given the notify flag is set to true
    When the order status of order 123 changes from 5 to 6 with notification enabled and no comment
    Then a plain text email should be sent to the customer
    And the email content should include the store name, order ID, date added, new order status
    And the email content should not include any comments

  Scenario: Handling missing payment method or shipping method details
    Given the order does not have payment or shipping method details
    When the order status of order 123 changes from 0 to 5 with notification enabled
    Then an HTML email should be sent to the customer
    And the email content should not include any empty payment or shipping method sections

  Scenario: Handling missing store information for order emails
    Given the specified store ID does not have a name or URL configured
    When the order status of order 123 changes from 0 to 5 with notification enabled
    Then an HTML email should be sent to the customer using the default store settings

  Scenario: Handling missing product options in order emails
    Given the order contains a product with no additional options
    When the order status of order 123 changes from 0 to 5 with notification enabled
    Then an HTML email should be sent to the customer
    And the email content should not include any empty product option sections

  Scenario: Handling missing subscription information in order emails
    Given the order contains a product without subscription details
    When the order status of order 123 changes from 0 to 5 with notification enabled
    Then an HTML email should be sent to the customer
    And the email content should not include any empty subscription sections

  Scenario: Handling missing or incorrect date format in order emails
    Given the order does not have a valid date added field
    When the order status of order 123 changes from 0 to 5 with notification enabled
    Then an HTML email should be sent to the customer
    And the email content should use the current date as the date added

  Scenario: Handling missing or incorrect total values in order emails
    Given the order totals are not available
    When the order status of order 123 changes from 0 to 5 with notification enabled
    Then an HTML email should be sent to the customer
    And the email content should include a message indicating that no totals are available
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/mail/review.php
# ==========================================

```gherkin
Feature: Review Email Notifications
  As a system,
  I want to send email notifications when a product review is submitted,
  So that the administrator can be informed and moderate the reviews accordingly.

  Background:
    Given there is an existing product with ID "123" in the catalog
    And the product has no pending reviews
    And the admin configuration is set to notify administrators of new reviews

  Scenario: Admin receives email notification when a new review is submitted
    When a customer submits a review for product ID "123"
      And the review content is "This product is excellent!"
      And the reviewer's name is "John Doe"
      And the reviewer's email is "john.doe@example.com"
      And the review rating is 5 stars
    Then an email notification should be sent to the admin
    And the email subject should contain "New Product Review"
    And the email body should include the product ID "123"
    And the email body should include the reviewer's name "John Doe"
    And the email body should include the reviewer's email "john.doe@example.com"
    And the email body should include the review content "This product is excellent!"
    And the email body should include the review rating of 5 stars

  Scenario: Admin receives email notification for a pending review
    When a customer submits a review for product ID "123"
      And the review content is "I think this product could be better."
      And the reviewer's name is "Jane Smith"
      And the reviewer's email is "jane.smith@example.com"
      And the review rating is 3 stars
    Then an email notification should be sent to the admin
    And the email subject should contain "New Product Review"
    And the email body should indicate that the review is pending approval

  Scenario: No email notification is sent when review notifications are disabled in settings
    Given the admin configuration is set to NOT notify administrators of new reviews
    When a customer submits a review for product ID "123"
      And the review content is "Average experience with this item."
      And the reviewer's name is "Alice Johnson"
      And the reviewer's email is "alice.johnson@example.com"
      And the review rating is 4 stars
    Then no email notification should be sent to the admin

  Scenario: Email includes proper formatting and links for easy access
    When a customer submits a review for product ID "123"
      And the review content is "Great quality, would buy again."
      And the reviewer's name is "Bob Brown"
      And the reviewer's email is "bob.brown@example.com"
      And the review rating is 5 stars
    Then an email notification should be sent to the admin
    And the email body should have proper HTML formatting
    And the email body should include a link to view the product details in the admin panel
    And the email body should include a link to approve or disapprove the review directly from the email

  Scenario: Email content is localized based on the default store language settings
    Given the default store language is set to Spanish
    When a customer submits a review for product ID "123"
      And the review content is "Muy buen producto."
      And the reviewer's name is "Carlos Gomez"
      And the reviewer's email is "carlos.gomez@example.com"
      And the review rating is 5 stars
    Then an email notification should be sent to the admin
    And the email subject should contain "Nuevo Review de Producto" in Spanish
    And the email body should be entirely in Spanish

  Scenario: Email content includes store logo and branding elements
    When a customer submits a review for product ID "123"
      And the review content is "Satisfecho con mi compra."
      And the reviewer's name is "Laura Martinez"
      And the reviewer's email is "laura.martinez@example.com"
      And the review rating is 5 stars
    Then an email notification should be sent to the admin
    And the email body should include the store logo
    And the email body should include branding elements such as store name and URL
```

This Gherkin file focuses on testing various functionalities related to sending email notifications for product reviews in OpenCart, specifically within the `opencart/upload/catalog/controller/mail/review.php` file.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/mail/review.php
# ==========================================

```gherkin
Feature: Review Email Notification

  Background:
    Given the system is configured to send email alerts for reviews
    And the product ID provided in the review request exists in the catalog
    And the review data is valid
    And the store configuration includes a valid store name and URL
    And the store's main email address is configured
    And any additional alert emails are configured and valid

  Scenario: A new review is added and an email alert is sent to the store owner
    Given the product ID is 123
    And the reviewer's name is "John Doe"
    And the reviewer's rating is 5
    And the reviewer's text is "Great product, very satisfied!"
    When a new review is submitted for the product
    Then an email task should be added to the system with the following details:
      | Key     | Value                                             |
      |---------|---------------------------------------------------|
      | code    | mail_review                                       |
      | action  | task/system/mail                                  |
      | args.to | <configured_store_email>                          |
      | args.from| <configured_store_email>                         |
      | args.sender| <store_name>                                   |
      | args.subject| "New Product Review - <store_name>"             |
      | args.content| "Product: Test Product\nReviewer: John Doe\nRating: 5\nText: Great product, very satisfied!\nStore: <store_name>\nStore URL: <configured_store_url>" |

  Scenario: A new review is added and email alerts are sent to both the store owner and additional configured recipients
    Given the product ID is 123
    And the reviewer's name is "Jane Smith"
    And the reviewer's rating is 4
    And the reviewer's text is "Good quality, but could be better."
    And the additional email alert recipient is "alert@example.com"
    When a new review is submitted for the product
    Then an email task should be added to the system with the following details:
      | Key     | Value                                             |
      |---------|---------------------------------------------------|
      | code    | mail_review                                       |
      | action  | task/system/mail                                  |
      | args.to | <configured_store_email>                          |
      | args.from| <configured_store_email>                         |
      | args.sender| <store_name>                                   |
      | args.subject| "New Product Review - <store_name>"             |
      | args.content| "Product: Test Product\nReviewer: Jane Smith\nRating: 4\nText: Good quality, but could be better.\nStore: <store_name>\nStore URL: <configured_store_url>"
    And another email task should be added to the system with the following details:
      | Key     | Value                                             |
      |---------|---------------------------------------------------|
      | code    | mail_review                                       |
      | action  | task/system/mail                                  |
      | args.to | alert@example.com                                 |
      | args.from| <configured_store_email>                         |
      | args.sender| <store_name>                                   |
      | args.subject| "New Product Review - <store_name>"             |
      | args.content| "Product: Test Product\nReviewer: Jane Smith\nRating: 4\nText: Good quality, but could be better.\nStore: <store_name>\nStore URL: <configured_store_url>"

  Scenario: Email alerts are not sent when reviews are disabled in the configuration
    Given email alerts for reviews are disabled in the configuration
    When a new review is submitted for the product
    Then no email task should be added to the system

  Scenario: No email alert is sent if the product ID does not exist
    Given the product ID provided in the review request does not exist in the catalog
    When a new review is submitted for the non-existent product
    Then no email task should be added to the system

  Scenario: Invalid additional alert emails are ignored and do not prevent valid alerts from being sent
    Given the product ID is 123
    And the reviewer's name is "Alice Johnson"
    And the reviewer's rating is 3
    And the reviewer's text is "Average, nothing special."
    And one of the additional email alert recipients is invalid ("invalid-email@")
    And another valid additional email alert recipient is "valid@example.com"
    When a new review is submitted for the product
    Then an email task should be added to the system with the following details:
      | Key     | Value                                             |
      |---------|---------------------------------------------------|
      | code    | mail_review                                       |
      | action  | task/system/mail                                  |
      | args.to | <configured_store_email>                          |
      | args.from| <configured_store_email>                         |
      | args.sender| <store_name>                                   |
      | args.subject| "New Product Review - <store_name>"             |
      | args.content| "Product: Test Product\nReviewer: Alice Johnson\nRating: 3\nText: Average, nothing special.\nStore: <store_name>\nStore URL: <configured_store_url>"
    And another email task should be added to the system with the following details:
      | Key     | Value                                             |
      |---------|---------------------------------------------------|
      | code    | mail_review                                       |
      | action  | task/system/mail                                  |
      | args.to | valid@example.com                                 |
      | args.from| <configured_store_email>                         |
      | args.sender| <store_name>                                   |
      | args.subject| "New Product Review - <store_name>"             |
      | args.content| "Product: Test Product\nReviewer: Alice Johnson\nRating: 3\nText: Average, nothing special.\nStore: <store_name>\nStore URL: <configured_store_url>"
    And no email task should be added to the system for the invalid email address
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/mail/authorize.php
# ==========================================

```gherkin
Feature: Authorize.net Email Notification for OpenCart

  Scenario: Send authorization success email to customer
    Given the order has been successfully authorized via Authorize.net
    And the configuration is set to send an email on successful authorization
    When the system processes the authorization response
    Then an email should be sent to the customer's registered email address
    And the email subject should contain "Authorization Successful"
    And the email body should include order details such as Order ID, Date, and Total Amount

  Scenario: Send authorization failure email to customer
    Given the order has failed authorization via Authorize.net
    And the configuration is set to send an email on failed authorization
    When the system processes the authorization response
    Then an email should be sent to the customer's registered email address
    And the email subject should contain "Authorization Failed"
    And the email body should include a message indicating why the authorization failed

  Scenario: Send authorization pending review email to customer
    Given the order has been authorized but requires manual review via Authorize.net
    And the configuration is set to send an email for orders requiring review
    When the system processes the authorization response
    Then an email should be sent to the customer's registered email address
    And the email subject should contain "Authorization Pending Review"
    And the email body should include instructions on what to expect next

  Scenario: Do not send any email if email notification is disabled for successful authorizations
    Given the order has been successfully authorized via Authorize.net
    But the configuration is set NOT to send an email on successful authorization
    When the system processes the authorization response
    Then no email should be sent to the customer's registered email address

  Scenario: Do not send any email if email notification is disabled for failed authorizations
    Given the order has failed authorization via Authorize.net
    But the configuration is set NOT to send an email on failed authorization
    When the system processes the authorization response
    Then no email should be sent to the customer's registered email address

  Scenario: Do not send any email if email notification is disabled for pending review authorizations
    Given the order has been authorized but requires manual review via Authorize.net
    But the configuration is set NOT to send an email for orders requiring review
    When the system processes the authorization response
    Then no email should be sent to the customer's registered email address

  Scenario: Send authorization success email with custom template
    Given the order has been successfully authorized via Authorize.net
    And a custom email template is configured for successful authorizations
    When the system processes the authorization response
    Then an email should be sent to the customer's registered email address using the custom template

  Scenario: Send authorization failure email with custom template
    Given the order has failed authorization via Authorize.net
    And a custom email template is configured for failed authorizations
    When the system processes the authorization response
    Then an email should be sent to the customer's registered email address using the custom template

  Scenario: Send authorization pending review email with custom template
    Given the order has been authorized but requires manual review via Authorize.net
    And a custom email template is configured for orders requiring review
    When the system processes the authorization response
    Then an email should be sent to the customer's registered email address using the custom template

  Scenario: Handle empty or invalid customer email during successful authorization
    Given the order has been successfully authorized via Authorize.net
    And the customer's email address is empty or invalid
    When the system processes the authorization response
    Then no email should be sent to the customer's registered email address

  Scenario: Handle empty or invalid customer email during failed authorization
    Given the order has failed authorization via Authorize.net
    And the customer's email address is empty or invalid
    When the system processes the authorization response
    Then no email should be sent to the customer's registered email address

  Scenario: Handle empty or invalid customer email during pending review authorization
    Given the order has been authorized but requires manual review via Authorize.net
    And the customer's email address is empty or invalid
    When the system processes the authorization response
    Then no email should be sent to the customer's registered email address

  Scenario: Send authorization success email to multiple configured addresses
    Given the order has been successfully authorized via Authorize.net
    And multiple additional email addresses are configured for successful authorizations
    When the system processes the authorization response
    Then an email should be sent to each of the configured additional email addresses using the default or custom template

  Scenario: Send authorization failure email to multiple configured addresses
    Given the order has failed authorization via Authorize.net
    And multiple additional email addresses are configured for failed authorizations
    When the system processes the authorization response
    Then an email should be sent to each of the configured additional email addresses using the default or custom template

  Scenario: Send authorization pending review email to multiple configured addresses
    Given the order has been authorized but requires manual review via Authorize.net
    And multiple additional email addresses are configured for orders requiring review
    When the system processes the authorization response
    Then an email should be sent to each of the configured additional email addresses using the default or custom template
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/mail/authorize.php
# ==========================================

```gherkin
Feature: Authorize Email Notifications

  Scenario Outline: Sending authorization email when customer session code is set
    Given the customer session data contains a "code"
    And the customer with ID "<customer_id>" exists in the system
    When the index method of Authorize controller is called
    Then an email task should be added to the queue with:
      | Key       | Value                                                                 |
      | code      | mail_authorize                                                        |
      | action    | task/system/mail                                                      |
      | to        | <customer_email>                                                      |
      | from      | <store_email>                                                         |
      | sender    | <store_name>                                                          |
      | subject   | <subject_text>                                                        |
      | content   | The email content should include the authorization code and IP address |

    Examples:
      | customer_id | customer_email     | store_email          | store_name       | subject_text                    |
      | 1           | test@example.com   | store@example.com    | Example Store    | Account Authorization Required  |

  Scenario Outline: Not sending authorization email when customer session code is not set
    Given the customer session data does not contain a "code"
    And the customer with ID "<customer_id>" exists in the system
    When the index method of Authorize controller is called
    Then no email task should be added to the queue

    Examples:
      | customer_id |
      | 1           |

  Scenario Outline: Not sending authorization email when customer does not exist
    Given the customer session data contains a "code"
    And the customer with ID "<customer_id>" does not exist in the system
    When the index method of Authorize controller is called
    Then no email task should be added to the queue

    Examples:
      | customer_id |
      | 999         |

  Scenario Outline: Sending authorization reset email when addToken method is called with valid parameters
    Given the addToken method of Customer model is called with arguments "<customer_id>", "authorize", and "<token>"
    And the customer with ID "<customer_id>" exists in the system
    When the reset method of Authorize controller is called
    Then an email task should be added to the queue with:
      | Key       | Value                                                                 |
      | code      | mail_authorize                                                        |
      | action    | task/system/mail                                                      |
      | to        | <customer_email>                                                      |
      | from      | <store_email>                                                         |
      | sender    | <store_name>                                                          |
      | subject   | <subject_text>                                                        |
      | content   | The email content should include the reset link and IP address        |

    Examples:
      | customer_id | customer_email     | store_email          | store_name       | token         | subject_text                      |
      | 1           | test@example.com   | store@example.com    | Example Store    | abcdef123456  | Account Authorization Reset Required|

  Scenario Outline: Not sending authorization reset email when addToken method is called without valid parameters
    Given the addToken method of Customer model is called with arguments "<customer_id>", "authorize", and "<token>"
    And the customer with ID "<customer_id>" exists in the system
    When the reset method of Authorize controller is called
    Then no email task should be added to the queue

    Examples:
      | customer_id | token |
      | 1           |       |
      |             | abcde |

  Scenario Outline: Not sending authorization reset email when customer does not exist
    Given the addToken method of Customer model is called with arguments "<customer_id>", "authorize", and "<token>"
    And the customer with ID "<customer_id>" does not exist in the system
    When the reset method of Authorize controller is called
    Then no email task should be added to the queue

    Examples:
      | customer_id | token       |
      | 999         | abcdef12345 |

```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/mail/register.php
# ==========================================

```gherkin
Feature: Register Email Notification
  As a system,
  I need to send registration confirmation emails,
  So that users can confirm their email addresses.

Scenario: Sending registration email upon successful user registration
  Given the system has received a new user registration request with valid details:
    | First Name | Last Name | Email                | Password |
    | John       | Doe       | john.doe@example.com | secret123|
  When the register controller processes the registration
  Then an email should be sent to "john.doe@example.com"
  And the email subject should contain "Registration Confirmation"
  And the email body should include "John Doe"
  And the email body should contain a confirmation link

Scenario: Sending registration email with special characters in user's name
  Given the system has received a new user registration request with valid details:
    | First Name | Last Name  | Email                | Password |
    | José       | Pérez      | jose.perez@example.com | secret123|
  When the register controller processes the registration
  Then an email should be sent to "jose.perez@example.com"
  And the email subject should contain "Registration Confirmation"
  And the email body should include "José Pérez"
  And the email body should contain a confirmation link

Scenario: Handling email sending failure upon user registration
  Given the system has received a new user registration request with valid details:
    | First Name | Last Name | Email                | Password |
    | Jane       | Smith     | jane.smith@example.com | secret123|
  And the email server is down or misconfigured
  When the register controller processes the registration
  Then an error should be logged indicating that the email could not be sent

Scenario: Not sending a registration email for incomplete user registration details
  Given the system has received a new user registration request with incomplete details:
    | First Name | Last Name | Email                | Password |
    | Sarah      |          | sarah.smith@example.com| secret123|
  When the register controller processes the registration
  Then no email should be sent to "sarah.smith@example.com"

Scenario: Sending registration email in a different language based on user preference
  Given the system has received a new user registration request with valid details and language preference:
    | First Name | Last Name | Email                | Password | Language |
    | Mario      | Rossi     | mario.rossi@example.it | secret123| Italian|
  When the register controller processes the registration
  Then an email should be sent to "mario.rossi@example.it"
  And the email subject should contain "Conferma Registrazione" in Italian
  And the email body should include "Mario Rossi"
  And the email body should contain a confirmation link in Italian

Scenario: Resending registration email upon user request
  Given the system has received a new user registration request with valid details:
    | First Name | Last Name | Email                | Password |
    | Anna       | Novak     | anna.novak@example.com| secret123|
  And the initial registration email sending failed
  When the user requests to resend the confirmation email
  Then an email should be resent to "anna.novak@example.com"
  And the email subject should contain "Registration Confirmation"
  And the email body should include "Anna Novak"
  And the email body should contain a confirmation link

Scenario: Handling duplicate registration emails
  Given the system has received a new user registration request with valid details:
    | First Name | Last Name | Email                | Password |
    | Tom        | Lee       | tom.lee@example.com   | secret123|
  And an email was already sent to "tom.lee@example.com" within the last hour
  When the register controller processes the registration again
  Then no additional email should be sent to "tom.lee@example.com"
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/mail/register.php
# ==========================================

```gherkin
Feature: New Customer Registration Email Functionality
  As an admin or customer,
  I want to ensure that new customer registration emails are sent correctly,
  So that all stakeholders receive the necessary information.

Scenario Outline: A new customer registers and receives a welcome email
  Given the system is configured with store name "<store_name>"
  And the default customer group ID is set to <default_customer_group_id>
  And the customer group with ID <customer_group_id> has approval status as <approval_status>
  And the customer registration email template is properly configured
  When a new customer registers with email "<email>" and customer group ID <customer_group_id>
  Then an email should be sent to "<email>"
  And the email sender should be "<store_name>"
  And the email subject should contain "<store_name> - Welcome"
  And the email content should include the text "Welcome to <store_name>"
  And the email content should include a login link
  And the email content should indicate that approval is <approval_status>

Examples:
  | store_name         | default_customer_group_id | customer_group_id | approval_status | email                |
  | OpenCart Store     | 1                         | 1                 | not required    | newcustomer@example.com |
  | ShopCentral        | 2                         | 3                 | required        | anothernew@sample.org |

Scenario Outline: Admin receives an alert email when a new customer registers
  Given the system is configured with store name "<store_name>"
  And the main admin email is set to "<admin_email>"
  And additional alert emails are set to "<additional_emails>"
  And the "account" module is enabled for mail alerts in the configuration
  When a new customer registers with firstname "<firstname>", lastname "<lastname>", and email "<email>"
  Then an email should be sent to "<admin_email>"
  And an email should be sent to each additional alert email "<additional_emails>"
  And the email sender should be "<store_name>"
  And the email subject should contain "New Customer"
  And the email content should include "<firstname> <lastname>"
  And the email content should include the new customer's email and telephone
  And the email content should include a login link

Examples:
  | store_name         | admin_email                | additional_emails              | firstname | lastname | email                 |
  | OpenCart Store     | admin@opencartstore.com    | alerts@opencartstore.com       | John      | Doe      | john.doe@example.com    |
  | ShopCentral        | manager@shopcentral.com    | support@shopcentral.com,admin@shopcentral.com | Jane      | Smith    | jane.smith@sample.org |

Scenario: No alert email is sent if the "account" module is not enabled for mail alerts
  Given the system is configured with store name "OpenCart Store"
  And the main admin email is set to "admin@opencartstore.com"
  And additional alert emails are set to "alerts@opencartstore.com"
  And the "account" module is NOT enabled for mail alerts in the configuration
  When a new customer registers with firstname "Alice", lastname "Johnson", and email "alice.johnson@example.com"
  Then no email should be sent to "admin@opencartstore.com"
  And no email should be sent to any additional alert emails

Scenario: Invalid additional alert emails are ignored when sending alerts
  Given the system is configured with store name "OpenCart Store"
  And the main admin email is set to "admin@opencartstore.com"
  And additional alert emails are set to "invalid-email, valid@example.com"
  And the "account" module is enabled for mail alerts in the configuration
  When a new customer registers with firstname "Bob", lastname "Brown", and email "bob.brown@example.com"
  Then an email should be sent to "admin@opencartstore.com"
  And an email should be sent to "valid@example.com"
  But no email should be sent to "invalid-email"
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/mail/gdpr.php
# ==========================================

```gherkin

# Scenarios related to GDPR Request Handling for Customer Data Export in OpenCart

Feature: GDPR Data Export Request Processing
  As an admin/user,
  I want to process GDPR data export requests,
  So that customer data can be exported and handled according to GDPR regulations.

Scenario Outline: Admin receives a request for data export via email
  Given the system is configured to handle GDPR requests
  And a customer has requested their data export through the OpenCart platform
  When the admin processes the request by clicking on "Export Data"
  Then an email should be sent to "<email>"
  And the subject of the email should contain "<subject>"
  And the body of the email should include "<body_content>"

  Examples:
    | email                | subject                      | body_content                                  |
    | customer@example.com | GDPR Data Export Request     | Attached is your requested data export from our store. |

Scenario Outline: Customer receives their exported data via email
  Given a customer has made a GDPR data request for exporting personal information
  And the admin has processed the request and triggered the data export
  When the system sends the exported data to "<email>"
  Then an email should be sent containing the exported data as an attachment
  And the email subject should include "<subject>"

  Examples:
    | email                | subject                          |
    | customer@example.com | Your GDPR Data Export from OpenCart |

Scenario Outline: Handling of invalid or missing customer information during export request processing
  Given a customer has made a GDPR data request for exporting personal information
  And the system fails to retrieve necessary customer details due to "<reason>"
  When the admin processes the request and triggers the data export
  Then an error message should be logged stating "Error: <error_message>"
  And no email should be sent to the customer

  Examples:
    | reason                 | error_message                                      |
    | missing_email          | Unable to send GDPR data export as customer's email is missing. |
    | invalid_customer_id    | Invalid customer ID provided for GDPR data request.         |

Scenario Outline: Handling of large data exports and attachment size limitations
  Given a customer has made a GDPR data request for exporting personal information
  And the exported data exceeds the maximum allowed attachment size "<size>MB"
  When the admin processes the request and triggers the data export
  Then an error message should be logged stating "Error: Exported data exceeds max attachment size."
  And an alternative method of sending the data (e.g., via a secure link) should be considered for implementation

  Examples:
    | size |
    | 30   |

Scenario Outline: Admin is notified upon successful processing of GDPR data export request
  Given a customer has made a GDPR data request for exporting personal information
  And the admin has processed the request and triggered the data export successfully
  When the system completes the export and sends it to the customer
  Then an internal notification should be sent to the admin stating "GDPR data export completed for <customer_name>."

  Examples:
    | customer_name |
    | John Doe      |

```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/mail/gdpr.php
# ==========================================

```gherkin
Feature: GDPR Mail Functionality Testing

  Scenario: Sending GDPR Request Email
    Given the system has received a GDPR request with code "ABC123", email "test@example.com", and action "request"
    When the Gdpr::index method is invoked with these arguments
    Then an email task should be added to the queue with subject containing the store name
    And the email content should include the request text and confirmation link

  Scenario: Sending GDPR Request Email Without Code
    Given the system has received a GDPR request without a code, email "test@example.com", and action "request"
    When the Gdpr::index method is invoked with these arguments
    Then no email task should be added to the queue

  Scenario: Sending GDPR Request Email Without Email
    Given the system has received a GDPR request with code "ABC123" but without an email, and action "request"
    When the Gdpr::index method is invoked with these arguments
    Then no email task should be added to the queue

  Scenario: Sending GDPR Request Email Without Action
    Given the system has received a GDPR request with code "ABC123", email "test@example.com" but without an action
    When the Gdpr::index method is invoked with these arguments
    Then no email task should be added to the queue

  Scenario: Sending GDPR Removal Confirmation Email
    Given there exists a GDPR entry with code "XYZ789", email "delete@example.com", store ID 1, and language ID 1
    And the GDPR entry action is set to "remove"
    When the Gdpr::remove method is invoked with these arguments [GDPR ID, Status 3]
    Then an email task should be added to the queue for the customer's email with subject containing the store name
    And the email content should include a greeting message and contact information

  Scenario: Sending GDPR Removal Confirmation Email Without GDPR Entry
    Given there does not exist a GDPR entry with code "XYZ789"
    When the Gdpr::remove method is invoked with these arguments [Non-existent GDPR ID, Status 3]
    Then no email task should be added to the queue

  Scenario: Sending GDPR Removal Confirmation Email With Incorrect Action
    Given there exists a GDPR entry with code "XYZ789", email "delete@example.com", store ID 1, and language ID 1
    And the GDPR entry action is set to "request"
    When the Gdpr::remove method is invoked with these arguments [GDPR ID, Status 3]
    Then no email task should be added to the queue

  Scenario: Sending GDPR Removal Confirmation Email With Incorrect Status
    Given there exists a GDPR entry with code "XYZ789", email "delete@example.com", store ID 1, and language ID 1
    And the GDPR entry action is set to "remove"
    When the Gdpr::remove method is invoked with these arguments [GDPR ID, Status 2]
    Then no email task should be added to the queue

  Scenario: Sending GDPR Removal Confirmation Email Without Store Info
    Given there exists a GDPR entry with code "XYZ789", email "delete@example.com", and store ID 999 (Non-existent)
    And the GDPR entry action is set to "remove"
    When the Gdpr::remove method is invoked with these arguments [GDPR ID, Status 3]
    Then no email task should be added to the queue

  Scenario: Sending GDPR Removal Confirmation Email Without Language Info
    Given there exists a GDPR entry with code "XYZ789", email "delete@example.com", store ID 1, and language ID 999 (Non-existent)
    And the GDPR entry action is set to "remove"
    When the Gdpr::remove method is invoked with these arguments [GDPR ID, Status 3]
    Then no email task should be added to the queue
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/mail/affiliate.php
# ==========================================

```gherkin

Feature: Affiliate Email Notifications
  As an affiliate manager,
  I want to ensure that email notifications are sent correctly to affiliates,
  So that they can be informed about various activities related to their account.

Scenario Outline: Sending a welcome email to new affiliates
  Given the system has a new affiliate with email "<affiliate_email>"
  When the system sends a welcome email to the affiliate
  Then an email should be sent to "<affiliate_email>" with the subject "Welcome to [Store Name]"
  And the email body should contain "<expected_content>"

  Examples:
    | affiliate_email          | expected_content                             |
    | test_affiliate@example.com | Thank you for signing up as an affiliate     |

Scenario: Sending a commission payment notification
  Given the system has processed a commission payment to an affiliate with email "payment_recipient@example.com"
  When the system sends a commission payment notification to the affiliate
  Then an email should be sent to "payment_recipient@example.com" with the subject "Commission Payment Received"
  And the email body should contain "Your commission payment of $100 has been successfully processed and is on its way."

Scenario: Sending a password reset request to an affiliate
  Given an affiliate with email "reset_requester@example.com" requests a password reset
  When the system sends a password reset email to the affiliate
  Then an email should be sent to "reset_requester@example.com" with the subject "Password Reset Request"
  And the email body should contain "Please click on the following link to reset your password."

Scenario: Sending a notification for affiliate account approval
  Given an affiliate's application is approved by an admin and their email is "approved_affiliate@example.com"
  When the system sends an account approval notification to the affiliate
  Then an email should be sent to "approved_affiliate@example.com" with the subject "Your Affiliate Account Has Been Approved"
  And the email body should contain "Congratulations! Your affiliate account has been approved."

Scenario: Sending a rejection notice for an affiliate application
  Given an affiliate's application is rejected by an admin and their email is "rejected_affiliate@example.com"
  When the system sends an account rejection notification to the affiliate
  Then an email should be sent to "rejected_affiliate@example.com" with the subject "Affiliate Account Application Rejected"
  And the email body should contain "We regret to inform you that your affiliate account application has been rejected."

Scenario Outline: Sending a transaction update notification
  Given an affiliate with email "<transaction_email>" has a new transaction related to their account
  When the system sends a transaction update notification to the affiliate
  Then an email should be sent to "<transaction_email>" with the subject "Transaction Update"
  And the email body should contain "<expected_transaction_details>"

  Examples:
    | transaction_email           | expected_transaction_details                               |
    | transaction_affiliate@example.com | Your recent transaction ID: 12345 has been processed successfully. |

Scenario: Sending a promotional offer to affiliates
  Given there is an ongoing promotional offer for affiliates
  When the system sends a promotional offer email to all affiliates including "promotional_offers_recipient@example.com"
  Then an email should be sent to "promotional_offers_recipient@example.com" with the subject "[Store Name] Promotional Offer!"
  And the email body should contain "Check out our exclusive affiliate promotions and earn more!"

Scenario: Sending a monthly report to affiliates
  Given the system has generated a monthly performance report for affiliates
  When the system sends the monthly report to all affiliates including "monthly_report_recipient@example.com"
  Then an email should be sent to "monthly_report_recipient@example.com" with the subject "Monthly Affiliate Performance Report - [Month]"
  And the email body should contain "Attached is your detailed performance report for this month."

Scenario: Sending a notification about affiliate agreement changes
  Given there have been recent changes to the affiliate program agreement
  When the system sends an agreement update notification to all affiliates including "agreement_changes_recipient@example.com"
  Then an email should be sent to "agreement_changes_recipient@example.com" with the subject "[Store Name] Affiliate Program Agreement Update"
  And the email body should contain "Please review the updated affiliate program agreement for any changes."

```



# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/mail/affiliate.php
# ==========================================

```gherkin
Feature: Affiliate Mail Notifications

  Background:
    Given the affiliate controller is loaded
    And the customer model and language model are available
    And the task model is available

  Scenario: Sending affiliate welcome email to a new affiliate
    Given the affiliate's customer group requires approval
    And the store name is "Test Store"
    When the index method of Affiliate class is triggered
    Then an email task should be added with the following details:
      | key         | value                             |
      | code        | mail_affiliate                    |
      | action      | task/system/mail                  |
      | to          | <customer_email>                  |
      | from        | <store_email>                     |
      | sender      | Test Store                        |
      | subject     | Welcome to Test Store Affiliate Program! |
      | content     | Contains affiliate welcome message|

  Scenario: Sending affiliate welcome email without approval requirement
    Given the affiliate's customer group does not require approval
    And the store name is "Test Store"
    When the index method of Affiliate class is triggered
    Then an email task should be added with the following details:
      | key         | value                             |
      | code        | mail_affiliate                    |
      | action      | task/system/mail                  |
      | to          | <customer_email>                  |
      | from        | <store_email>                     |
      | sender      | Test Store                        |
      | subject     | Welcome to Test Store Affiliate Program! |
      | content     | Contains affiliate welcome message|

  Scenario: Not sending alert email when new affiliate email alerts are disabled
    Given the config_mail_alert does not include 'affiliate'
    When the alert method of Affiliate class is triggered
    Then no email task should be added

  Scenario: Sending alert email to main admin and additional configured emails
    Given the config_mail_alert includes 'affiliate'
    And the customer is logged in with first name "John", last name "Doe", email "john.doe@example.com", telephone "1234567890"
    And the affiliate's company is "JD Company"
    And the affiliate's website is "http://jdcompany.com"
    And the store name is "Test Store"
    And the main admin email is "admin@teststore.com"
    And additional alert emails are configured as "alert1@example.com, alert2@example.com"
    When the alert method of Affiliate class is triggered
    Then email tasks should be added for each recipient with the following details:
      | to                      | from        | sender     | subject                  | content                         |
      | admin@teststore.com     | <store_email>| Test Store  | New Affiliate: John Doe| Contains affiliate alert message|
      | alert1@example.com      | <store_email>| Test Store  | New Affiliate: John Doe| Contains affiliate alert message|
      | alert2@example.com      | <store_email>| Test Store  | New Affiliate: John Doe| Contains affiliate alert message|

  Scenario: Not sending alert email when customer is not logged in
    Given the config_mail_alert includes 'affiliate'
    And the customer is not logged in
    When the alert method of Affiliate class is triggered
    Then no email task should be added

  Scenario: Handling invalid additional alert emails
    Given the config_mail_alert includes 'affiliate'
    And the customer is logged in with first name "Jane", last name "Smith", email "jane.smith@example.com", telephone "0987654321"
    And the affiliate's company is "JS Company"
    And the affiliate's website is "http://jscompany.com"
    And the store name is "Test Store"
    And the main admin email is "admin@teststore.com"
    And additional alert emails are configured as "invalid-email, valid@example.com"
    When the alert method of Affiliate class is triggered
    Then email tasks should be added for each valid recipient with the following details:
      | to                      | from        | sender     | subject                  | content                         |
      | admin@teststore.com     | <store_email>| Test Store  | New Affiliate: Jane Smith| Contains affiliate alert message|
      | valid@example.com       | <store_email>| Test Store  | New Affiliate: Jane Smith| Contains affiliate alert message|

```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/product/category.php
# ==========================================

```gherkin

# Scenarios for testing the updated logic in opencart/upload/catalog/controller/product/category.php

Feature: Product Category Page Functionality
  As a user,
  I want to view products categorized properly on the category page,
  So that I can easily find what I am looking for.

Scenario: User navigates to a product category page
  Given the user is on the homepage of OpenCart
  When the user clicks on a product category link in the navigation menu
  Then the user should be redirected to the corresponding category page

Scenario: Displaying products within a selected category
  Given the user is on a specific product category page
  When the user views the category page
  Then the user should see a list of products belonging to that category

Scenario: Filtering products by price range
  Given the user is on a specific product category page with multiple products
  When the user selects a price range from the filter options
  Then only products within the selected price range should be displayed on the category page

Scenario: Sorting products by different criteria
  Given the user is on a specific product category page with multiple products
  When the user selects "Price (Low > High)" from the sort dropdown
  Then products should be sorted in ascending order of price

Scenario Outline: User can change the number of products displayed per page
  Given the user is on a specific product category page with multiple products
  When the user changes the display limit to <display_limit> from the dropdown
  Then the category page should show only <display_limit> products per page
  Examples:
    | display_limit |
    | 15            |
    | 25            |
    | 50            |

Scenario: User navigates through paginated product categories
  Given the user is on a specific product category page with more products than the current display limit
  When the user clicks on the "Next" pagination link
  Then the user should be taken to the next page of products within that category

Scenario: Viewing detailed information about a product from the category page
  Given the user is on a specific product category page
  When the user clicks on a product name or image
  Then the user should be redirected to the product detail page for that product

Scenario: Searching for products within a specific category
  Given the user is on a specific product category page with multiple products
  When the user enters a keyword into the search box and submits it
  Then only products matching the entered keyword should be displayed on the category page

Scenario: User filters products by multiple attributes
  Given the user is on a specific product category page with multiple products
  When the user selects multiple filter options such as price range, brand, etc.
  Then only products that match all selected filter criteria should be displayed on the category page

Scenario: Displaying subcategories on the category page
  Given the user is on a parent product category page that has subcategories
  When the user views the parent category page
  Then the user should see a list of subcategories within that category, each with a thumbnail and description

```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/product/category.php
# ==========================================

```gherkin
# Testing the Category Controller Index Functionality

Feature: Display Category Page Correctly
  As a user,
  I want to see the category page correctly,
  So that I can browse products within that category.

  Scenario: Displaying the correct category information when accessing a valid category
    Given I am on the category page with path "20_25"
    Then the page title should be "Category Name"
    And the meta description should be "Category Description"
    And the meta keywords should be "Category Keywords"
    And the image should display correctly if available
    And the description should show as expected

  Scenario: Redirecting to product page when a product_id is provided
    Given I am on the category page with path "20_25" and product_id "42"
    Then I should be redirected to the product detail page for product ID "42"

  Scenario: Displaying the correct breadcrumb trail for nested categories
    Given I am on the category page with path "10_20_25"
    Then the breadcrumb should include a link to Home
    And the breadcrumb should include links for each parent category in the path

  Scenario: Showing products sorted by default order when no sort parameter is provided
    Given I am on the category page with path "20_25"
    When no sort parameter is specified in the URL
    Then the products should be displayed in the default order (sort_order)

  Scenario: Sorting products by name in ascending order
    Given I am on the category page with path "20_25"
    When I select to sort by name in ascending order
    Then the products should be listed alphabetically from A to Z

  Scenario: Sorting products by price in descending order
    Given I am on the category page with path "20_25"
    When I select to sort by price in descending order
    Then the products should be listed from highest price to lowest price

  Scenario: Filtering products based on provided filter parameter
    Given I am on the category page with path "20_25" and filter parameter "some-filter-value"
    Then only products that match the filter criteria should be displayed

  Scenario: Displaying pagination links when there are more products than can fit on one page
    Given a category has more products than the configured limit per page
    When I visit the category page with path "20_25"
    Then pagination controls (next, previous) should be visible and functional

  Scenario: Showing the correct number of products per page as specified by limit parameter
    Given I am on the category page with path "20_25" and limit set to "25"
    Then only 25 products should be displayed on the page

  Scenario: Displaying a canonical link for SEO purposes
    Given I am on the category page with path "20_25"
    When I inspect the head section of the HTML document
    Then a canonical link tag should be present with the correct URL to this page

  Scenario: Redirecting to error page when accessing an invalid or non-existent category
    Given I am trying to access a category page with a non-existent path "999"
    When I request the category page
    Then I should be redirected to the not_found error page
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/product/product.php
# ==========================================

```gherkin
# Scenarios for testing the product.php controller in Opencart

Feature: Display Product Details
  As a user,
  I want to view detailed information about a product,
  So that I can make an informed purchase decision.

  Scenario: View product details when visiting a valid product page
    Given I am on a product page with a valid product ID
    When I load the product page
    Then the product name should be displayed
    And the product description should be displayed
    And the product price should be displayed
    And the "Add to Cart" button should be visible

  Scenario: View product details when visiting a non-existent product page
    Given I am on a product page with an invalid product ID
    When I load the product page
    Then I should see a "Product not found!" message

Feature: Add Product to Cart
  As a user,
  I want to add a product to my shopping cart,
  So that I can proceed with checkout.

  Scenario: Add a simple product to the cart
    Given I am on a product page with a valid product ID
    And the product is available for purchase
    When I click on the "Add to Cart" button
    Then the product should be added to my shopping cart
    And I should see a success message indicating successful addition

  Scenario: Add a product with required options to the cart
    Given I am on a product page with a valid product ID
    And the product has required options that need selection
    When I select the required options
    And I click on the "Add to Cart" button
    Then the product should be added to my shopping cart
    And I should see a success message indicating successful addition

  Scenario: Attempt to add an unavailable product to the cart
    Given I am on a product page with a valid product ID
    And the product is out of stock
    When I click on the "Add to Cart" button
    Then I should see an error message stating that the product is not available

Feature: Related Products Display
  As a user,
  I want to see related products when viewing a product page,
  So that I can explore similar items.

  Scenario: View related products section on a valid product page
    Given I am on a product page with a valid product ID
    And there are related products available
    When I load the product page
    Then the "Related Products" section should be displayed
    And at least one related product should be listed

  Scenario: View related products section when no related products are available
    Given I am on a product page with a valid product ID
    And there are no related products available
    When I load the product page
    Then the "Related Products" section should not be displayed

Feature: Product Reviews Display and Submission
  As a user,
  I want to read and submit reviews for a product,
  So that I can share my feedback with other potential buyers.

  Scenario: View existing product reviews on a valid product page
    Given I am on a product page with a valid product ID
    And there are existing reviews for the product
    When I load the product page
    Then the "Reviews" section should be displayed
    And all existing reviews should be listed

  Scenario: Submit a new product review
    Given I am on a product page with a valid product ID
    And I am logged in as a registered user
    When I fill out the review form with a title and text
    And I select a rating
    And I click on the "Continue" button to submit the review
    Then my review should be added to the list of reviews
    And I should see a success message indicating successful submission

  Scenario: Attempt to submit an invalid product review
    Given I am on a product page with a valid product ID
    And I am logged in as a registered user
    When I leave the review form fields empty
    And I click on the "Continue" button to submit the review
    Then I should see error messages for each missing field

Feature: Product Image Display and Zoom
  As a user,
  I want to view high-quality images of a product,
  So that I can make an informed purchase decision.

  Scenario: View product images on a valid product page
    Given I am on a product page with a valid product ID
    And the product has associated images
    When I load the product page
    Then all associated product images should be displayed in the gallery

  Scenario: Zoom into a product image when hovering over it
    Given I am on a product page with a valid product ID
    And the product has an associated main image
    When I hover over the main product image
    Then a larger version of the image should appear for zooming
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/product/product.php
# ==========================================

```gherkin
Feature: Product Page Functionality Testing

  Scenario: Display product information when valid product ID is provided
    Given I am a user browsing the website
    When I navigate to a product page with a valid product ID
    Then the product name should be displayed in the heading title
    And the meta title, description, and keywords should match the product details
    And the canonical link should include the language and product ID
    And the appropriate scripts (product.js, magnific-popup.min.js) and styles (magnific-popup.css) should be added to the document

  Scenario: Display error page when invalid or non-existent product ID is provided
    Given I am a user browsing the website
    When I navigate to a product page with an invalid or non-existent product ID
    Then I should be redirected to the not_found error page

  Scenario: Display category breadcrumbs for products within categories
    Given I am a user browsing the website
    And there is a product associated with multiple categories
    When I navigate to the product page
    Then the breadcrumb trail should start from Home
    And each parent category in the path should be listed as a clickable link
    And the last item in the breadcrumb trail should be the product name

  Scenario: Display manufacturer breadcrumbs for products with manufacturers
    Given I am a user browsing the website
    And there is a product associated with a manufacturer
    When I navigate to the product page from the manufacturer's page
    Then the breadcrumb trail should start from Home
    And the next item should be "Brands" linking to the manufacturer list
    And the last item in the breadcrumb trail should be the manufacturer name

  Scenario: Display search breadcrumbs when product is found via search or tag
    Given I am a user browsing the website
    When I search for a product using specific keywords and navigate to its page
    Then the breadcrumb trail should start from Home
    And the next item should be "Search" with the appropriate query parameters
    And the last item in the breadcrumb trail should be the product name

  Scenario: Display correct image sizes for product main image and thumbnails
    Given I am a user browsing the website
    When I navigate to a product page that has an image
    Then the main popup image should be resized according to config_image_popup_width and config_image_popup_height
    And the thumbnail image should be resized according to config_image_thumb_width and config_image_thumb_height

  Scenario: Display stock status based on quantity and configuration settings
    Given I am a user browsing the website
    When I navigate to a product page with quantity less than or equal to zero
    Then the stock status should indicate out of stock

    Given I am a user browsing the website
    And the config_stock_display is disabled
    When I navigate to any product page
    Then the stock status should indicate in stock regardless of actual quantity

  Scenario: Display price and special offer prices if applicable
    Given I am a user browsing the website
    When I navigate to a product page with a regular price
    Then the price should be displayed based on tax settings

    Given I am a user browsing the website
    And there is a special offer price for the product
    When I navigate to the product page
    Then the special offer price should be displayed based on tax settings

  Scenario: Display discounts if applicable and customer is logged in or config_customer_price is disabled
    Given I am a registered user browsing the website
    And there are discount options available for the product
    When I navigate to the product page
    Then the discount prices should be displayed based on tax settings

  Scenario: Display subscription plans with appropriate descriptions
    Given I am a user browsing the website
    And there are subscription plans available for the product
    When I navigate to the product page
    Then each subscription plan should have a description that includes the price per cycle and duration or cancellation option based on tax settings

  Scenario: Display share link with current product URL parameters
    Given I am a user browsing the website
    And I am viewing a product page with specific filters and sorting applied
    When I navigate to the product page
    Then the share link should include all current URL parameters for reproduction of the same view

  Scenario: Display attribute groups when available
    Given I am a user browsing the website
    And there are attribute groups associated with the product
    When I navigate to the product page
    Then each attribute group and its attributes should be displayed on the product page
```
Note: The last scenario was cut off in the provided code, so it is assumed that attribute groups should be tested based on availability. If more details were available regarding the specific behavior of attribute groups, those could be included as well.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/product/review.php
# ==========================================

```gherkin
Feature: Product Review Functionality
  As a user,
  I want to interact with product reviews,
  So that I can provide feedback or read other customers' opinions.

Scenario Outline: User submits a valid review for a product
  Given the product with ID "<product_id>" exists in the catalog
  And the user is logged in as a customer
  When the user navigates to the product page
  And fills out the review form with rating "<rating>" and text "<review_text>"
  And submits the review
  Then the system should display a success message "<success_message>"
  And the review should be listed on the product page

  Examples:
    | product_id | rating | review_text     | success_message                       |
    | 123        | 5      | Great product!  | Thank you for your review. It has been submitted to the webmaster for approval. |
    | 456        | 3      | Average         | Thank you for your review. It has been submitted to the webmaster for approval. |

Scenario Outline: User submits an invalid review due to low rating and empty text
  Given the product with ID "<product_id>" exists in the catalog
  And the user is logged in as a customer
  When the user navigates to the product page
  And fills out the review form with rating "<rating>" and text "<review_text>"
  And submits the review
  Then the system should display an error message "<error_message>"

  Examples:
    | product_id | rating | review_text     | error_message                            |
    | 123        | 1      |                 | Warning: Review Text must be between 25 and 1000 characters! |
    | 456        | 2      | Short           | Warning: Review Text must be between 25 and 1000 characters! |

Scenario Outline: Guest user attempts to submit a review without logging in
  Given the product with ID "<product_id>" exists in the catalog
  And the user is not logged in
  When the user navigates to the product page
  And fills out the review form with rating "<rating>" and text "<review_text>"
  And submits the review
  Then the system should display a login prompt message "<login_prompt>"

  Examples:
    | product_id | rating | review_text     | login_prompt                                      |
    | 123        | 4      | Excellent       | You must <a href="https://example.com/index.php?route=account/login">log in</a> or <a href="https://example.com/index.php?route=account/register">create an account</a> to post a review. |

Scenario Outline: User attempts to submit multiple reviews for the same product
  Given the product with ID "<product_id>" exists in the catalog
  And the user is logged in as a customer
  And the user has already submitted a review for this product
  When the user navigates to the product page
  And fills out the review form with rating "<rating>" and text "<review_text>"
  And submits the review
  Then the system should display an error message "<error_message>"

  Examples:
    | product_id | rating | review_text     | error_message                                   |
    | 123        | 5      | Another review  | Warning: You have already reviewed this product! |

Scenario Outline: User attempts to submit a review with spam content
  Given the product with ID "<product_id>" exists in the catalog
  And the user is logged in as a customer
  When the user navigates to the product page
  And fills out the review form with rating "<rating>" and text containing spam "<review_text>"
  And submits the review
  Then the system should display an error message "<error_message>"

  Examples:
    | product_id | rating | review_text                         | error_message                            |
    | 123        | 5      | This is a good product. Buy now!    | Warning: Review Text must be between 25 and 1000 characters! |

Scenario Outline: User attempts to submit a review with HTML tags
  Given the product with ID "<product_id>" exists in the catalog
  And the user is logged in as a customer
  When the user navigates to the product page
  And fills out the review form with rating "<rating>" and text containing HTML tags "<review_text>"
  And submits the review
  Then the system should sanitize the input and save it without HTML tags

  Examples:
    | product_id | rating | review_text                         |
    | 123        | 5      | <b>This is a bold review</b>        |

Scenario Outline: User attempts to submit a review with special characters
  Given the product with ID "<product_id>" exists in the catalog
  And the user is logged in as a customer
  When the user navigates to the product page
  And fills out the review form with rating "<rating>" and text containing special characters "<review_text>"
  And submits the review
  Then the system should save the review with special characters intact

  Examples:
    | product_id | rating | review_text                         |
    | 123        | 5      | This is a "quoted" review!          |

Scenario Outline: User attempts to submit a review with maximum length text
  Given the product with ID "<product_id>" exists in the catalog
  And the user is logged in as a customer
  When the user navigates to the product page
  And fills out the review form with rating "<rating>" and text of maximum length "<review_text>"
  And submits the review
  Then the system should accept the review without any errors

  Examples:
    | product_id | rating | review_text                         |
    | 123        | 5      | Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum. |
```
This Gherkin feature file focuses on testing the capabilities of the `opencart/upload/catalog/controller/product/review.php` file by covering various scenarios related to product reviews, including valid submissions, invalid submissions due to different reasons, guest user behavior, duplicate review prevention, spam detection, HTML tag sanitization, handling special characters, and maximum length text submission.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/product/review.php
# ==========================================

```gherkin
Feature: Product Review Functionality

  Scenario: Display product reviews when product ID is provided
    Given the user navigates to the product review page with a valid product ID
    When the system loads the product review index
    Then the system should display the list of reviews for the specified product
    And the system should include pagination controls if there are more than 5 reviews

  Scenario: Display empty reviews when invalid or no product ID is provided
    Given the user navigates to the product review page without a valid product ID
    When the system loads the product review index
    Then the system should display an empty list of reviews

  Scenario: Allow guest reviews if enabled in configuration
    Given the user is not logged in and guest reviews are enabled
    When the system checks the review submission eligibility
    Then the system should allow the guest to submit a review

  Scenario: Restrict guest reviews if disabled in configuration
    Given the user is not logged in and guest reviews are disabled
    When the system checks the review submission eligibility
    Then the system should prevent the guest from submitting a review
    And the system should display an error message prompting login or registration

  Scenario: Display customer name for logged-in users
    Given the user is logged in to their account
    When the system loads the product review index
    Then the system should display the logged-in customer's full name

  Scenario: Generate and validate a review token to prevent brute force attacks
    Given the user navigates to the product review page
    When the system generates a review token
    Then the system should store the token in the session data
    And when the user submits a review, the system should validate the token against the session data

  Scenario: Display CAPTCHA if enabled for reviews
    Given the CAPTCHA is enabled and configured to appear on the review page
    When the system loads the product review index
    Then the system should display the CAPTCHA component

  Scenario: Handle successful review submission
    Given the user submits a valid review with all required fields
    And the system validates the input data
    When the system processes the review submission
    Then the system should save the review in the database
    And the system should return a success message to the user

  Scenario: Handle invalid author name during review submission
    Given the user submits a review with an author name shorter than 3 characters or longer than 25 characters
    When the system processes the review submission
    Then the system should display an error message for the author field

  Scenario: Handle invalid text content during review submission
    Given the user submits a review with text shorter than 25 characters or longer than 1000 characters
    When the system processes the review submission
    Then the system should display an error message for the text field

  Scenario: Handle invalid rating value during review submission
    Given the user submits a review with a rating outside the range of 1 to 5
    When the system processes the review submission
    Then the system should display an error message for the rating field

  Scenario: Restrict review submission if product reviews are disabled
    Given product reviews are disabled in the configuration
    When the user attempts to submit a review
    Then the system should display an error message indicating that reviews are not allowed

  Scenario: Require purchase before reviewing if configured
    Given the user is logged in but has not purchased the product
    And the configuration requires users to have purchased the product before submitting a review
    When the user attempts to submit a review
    Then the system should display an error message indicating that the user must have purchased the product

  Scenario: Handle CAPTCHA validation failure during review submission
    Given the CAPTCHA is enabled and configured for the review page
    And the user submits a review with incorrect CAPTCHA input
    When the system processes the review submission
    Then the system should display an error message related to the CAPTCHA
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/product/search.php
# ==========================================

```gherkin
Feature: Product Search Functionality
  As a user,
  I want to search for products in the catalog,
  So that I can find specific items.

  Background:
    Given I am on the OpenCart homepage

  Scenario: Searching for an existing product by name
    When I enter "Laptop" into the search bar
    And I click the search button
    Then I should be redirected to the search results page
    And I should see products related to "Laptop"
    And each product listed should contain "Laptop" in its name or description

  Scenario: Searching for a non-existing product
    When I enter "NonExistentProduct123" into the search bar
    And I click the search button
    Then I should be redirected to the search results page
    And I should see a message indicating no products were found

  Scenario: Searching using special characters
    When I enter "!@#$%" into the search bar
    And I click the search button
    Then I should be redirected to the search results page
    And I should see a message indicating no products were found

  Scenario: Searching with leading and trailing spaces
    When I enter "   Laptop   " into the search bar
    And I click the search button
    Then I should be redirected to the search results page
    And I should see products related to "Laptop"
    And each product listed should contain "Laptop" in its name or description

  Scenario: Searching for a product using part of the name
    When I enter "book" into the search bar
    And I click the search button
    Then I should be redirected to the search results page
    And I should see products related to "book"
    And each product listed should contain "book" in its name or description

  Scenario: Searching for a case-insensitive product name
    When I enter "lAPTOP" into the search bar
    And I click the search button
    Then I should be redirected to the search results page
    And I should see products related to "Laptop"
    And each product listed should contain "Laptop" in its name or description

  Scenario: Searching for a product using diacritical marks
    When I enter "café" into the search bar
    And I click the search button
    Then I should be redirected to the search results page
    And I should see products related to "café"
    And each product listed should contain "café" in its name or description

  Scenario: Searching for a product with multiple words
    When I enter "Wireless Mouse" into the search bar
    And I click the search button
    Then I should be redirected to the search results page
    And I should see products related to "Wireless Mouse"
    And each product listed should contain "Wireless Mouse" in its name or description

  Scenario: Searching for a product with category filter applied
    Given there is a product named "Gaming Laptop" in the "Electronics" category
    When I enter "Laptop" into the search bar
    And I select "Electronics" from the category dropdown
    And I click the search button
    Then I should be redirected to the search results page
    And I should see products related to "Laptop"
    And each product listed should be in the "Electronics" category

  Scenario: Searching for a product with price range filter applied
    Given there is a product named "Budget Laptop" priced at $300
    When I enter "Laptop" into the search bar
    And I set the price range from $200 to $400
    And I click the search button
    Then I should be redirected to the search results page
    And I should see products related to "Laptop"
    And each product listed should have a price between $200 and $400

  Scenario: Searching for a product with stock status filter applied
    Given there is an in-stock product named "Available Laptop"
    When I enter "Laptop" into the search bar
    And I select "In Stock" from the stock status dropdown
    And I click the search button
    Then I should be redirected to the search results page
    And I should see products related to "Laptop"
    And each product listed should have a stock status of "In Stock"

  Scenario: Searching for a product with rating filter applied
    Given there is a highly rated product named "Top Rated Laptop" with a rating of 5 stars
    When I enter "Laptop" into the search bar
    And I select products with a minimum rating of 4 stars
    And I click the search button
    Then I should be redirected to the search results page
    And I should see products related to "Laptop"
    And each product listed should have a rating of at least 4 stars

  Scenario: Searching for a product with manufacturer filter applied
    Given there is a product named "Manufacturer Laptop" by "TechCorp"
    When I enter "Laptop" into the search bar
    And I select "TechCorp" from the manufacturer dropdown
    And I click the search button
    Then I should be redirected to the search results page
    And I should see products related to "Laptop"
    And each product listed should be manufactured by "TechCorp"

  Scenario: Searching for a product with tag filter applied
    Given there is a product named "Gaming Laptop" tagged with "gaming"
    When I enter "Laptop" into the search bar
    And I select products tagged with "gaming"
    And I click the search button
    Then I should be redirected to the search results page
    And I should see products related to "Laptop"
    And each product listed should have the tag "gaming"

  Scenario: Searching for a product with sort order applied
    Given there are multiple laptops available in different price ranges
    When I enter "Laptop" into the search bar
    And I select "Price (Low > High)" from the sort by dropdown
    And I click the search button
    Then I should be redirected to the search results page
    And I should see products related to "Laptop"
    And the product list should be sorted in ascending order of price

  Scenario: Searching for a product with pagination applied
    Given there are more than 10 products related to "Laptop"
    When I enter "Laptop" into the search bar
    And I click the search button
    Then I should be redirected to the search results page
    And I should see products related to "Laptop"
    And I should see a pagination control at the bottom of the product list

  Scenario: Searching for a product with limit applied
    Given there are more than 10 products related to "Laptop"
    When I enter "Laptop" into the search bar
    And I select 5 from the show results dropdown
    And I click the search button
    Then I should be redirected to the search results page
    And I should see no more than 5 products related to "Laptop"

  Scenario: Searching for a product using autocomplete suggestions
    Given there is an autocomplete suggestion for "Smartphone"
    When I enter "Sm" into the search bar
    And I click on the autocomplete suggestion for "Smartphone"
    Then I should be redirected to the search results page
    And I should see products related to "Smartphone"
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/product/search.php
# ==========================================

```gherkin
Feature: Search Functionality in OpenCart

  Scenario Outline: Searching for products by keyword
    Given I am on the search page
    When I enter "<search_term>" in the search box
    And I click on the search button
    Then I should see a list of products related to "<search_term>"
    Examples:
      | search_term |
      | electronics |
      | gadgets     |

  Scenario Outline: Searching for products by tag
    Given I am on the search page
    When I enter "#<tag>" in the search box
    And I click on the search button
    Then I should see a list of products tagged with "<tag>"
    Examples:
      | tag        |
      | newarrival |
      | bestseller |

  Scenario Outline: Searching for products with description included
    Given I am on the search page
    When I enter "<search_term>" in the search box
    And I check the "Include product descriptions" option
    And I click on the search button
    Then I should see a list of products related to "<search_term>" including those matching the description
    Examples:
      | search_term |
      | battery     |

  Scenario Outline: Searching for products within a specific category
    Given I am on the search page
    When I enter "<search_term>" in the search box
    And I select the category "<category>"
    And I click on the search button
    Then I should see a list of products related to "<search_term>" within the "<category>" category
    Examples:
      | search_term | category     |
      | camera      | Photography  |

  Scenario Outline: Sorting products by different criteria
    Given I am on the search results page for "<search_term>"
    When I sort products by "<sort_criteria>"
    Then I should see the products sorted by "<sort_criteria>"
    Examples:
      | search_term | sort_criteria |
      | electronics | Price (Low > High)|
      | gadgets     | Name (Z - A)   |

  Scenario Outline: Paginating through search results
    Given I am on the search results page for "<search_term>"
    When I navigate to page <page_number>
    Then I should see products from page <page_number> of the search results
    Examples:
      | search_term | page_number |
      | electronics | 2           |

  Scenario Outline: Changing number of products per page
    Given I am on the search results page for "<search_term>"
    When I set the number of products per page to <number_of_products>
    Then I should see <number_of_products> products displayed per page
    Examples:
      | search_term | number_of_products |
      | electronics | 25                 |

  Scenario: Recording a customer's search query
    Given I am on the search page as a logged-in customer
    When I enter "<search_term>" in the search box
    And I click on the search button
    Then the system should record my search for "<search_term>"

  Scenario: Recording a guest customer's search query
    Given I am on the search page as a guest customer
    When I enter "<search_term>" in the search box
    And I click on the search button
    Then the system should record my search for "<search_term>"
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/product/special.php
# ==========================================

```gherkin
Feature: Special Product Listings
  As a user browsing the catalog,
  I want to see special products listed,
  So that I can take advantage of discounts or promotions.

Scenario: Display special products on the special products page
  Given I am on the special products page
  When I view the list of products
  Then I should see only products marked as special

Scenario: Check if a product is displayed with its special price
  Given I am on the special products page
  And there is at least one special product listed
  When I view the details of a special product
  Then I should see the special price displayed instead of the regular price

Scenario: Verify that non-special products are not listed on the special products page
  Given I am on the special products page
  And there are products in the catalog but none marked as special
  When I view the list of products
  Then I should not see any products listed

Scenario: Check pagination when there are multiple pages of special products
  Given there are more than one page worth of special products available
  And I am on the special products page
  When I navigate to the second page of special products
  Then I should see a different set of special products listed

Scenario: Verify that the sorting options affect the display order of special products
  Given I am on the special products page
  And there are multiple special products available
  When I change the sort order to price (ascending)
  Then I should see the list of special products sorted by ascending price

Scenario: Test the filtering functionality for special products
  Given I am on the special products page
  And there are multiple categories of special products available
  When I apply a filter to show only a specific category of special products
  Then I should see only the special products from that category listed

Scenario: Ensure that the search function works correctly when searching for special products
  Given I am on the special products page
  And there are multiple special products available with different names and descriptions
  When I enter a keyword that matches one or more special product names or descriptions in the search bar
  Then I should see only the special products matching the search criteria listed

Scenario: Verify that clicking on a special product leads to its details page
  Given I am on the special products page
  And there is at least one special product listed
  When I click on the link or image of a special product
  Then I should be taken to the details page of that special product

Scenario: Check if the "Add to Cart" button works for special products
  Given I am on the special products page
  And there is at least one special product listed
  When I click on the "Add to Cart" button for a special product
  Then the special product should be added to my shopping cart

Scenario: Ensure that the breadcrumbs navigation is correct on the special products page
  Given I am on the special products page
  When I look at the breadcrumb trail
  Then I should see a navigation path leading back to the home page and indicating "Specials"

Scenario: Verify that the rating stars are displayed correctly for special products with reviews
  Given I am on the special products page
  And there is at least one special product with customer reviews
  When I view the details of a special product with reviews
  Then I should see the average rating displayed as stars next to the product name

Scenario: Check that the availability status is shown for each special product
  Given I am on the special products page
  And there are multiple special products listed, some in stock and others out of stock
  When I view the list of special products
  Then I should see the availability status (in stock/out of stock) displayed for each product

Scenario: Ensure that the "Compare" functionality works for special products
  Given I am on the special products page
  And there are multiple special products listed
  When I click on the "Compare" button for a few special products
  Then those selected special products should be added to the compare list, and I should see a notification

Scenario: Verify that the "Wishlist" functionality works for special products
  Given I am logged in as a registered user
  And I am on the special products page
  When I click on the "Add to Wishlist" button for a special product
  Then the special product should be added to my wishlist, and I should see a notification

Scenario: Check that the discount is clearly indicated for each special product
  Given I am on the special products page
  And there are multiple special products listed with different discounts
  When I view the list of special products
  Then I should see the discount percentage or amount clearly displayed next to each special product price

Scenario: Ensure that special products are included in the sitemap.xml for SEO purposes
  Given I am an external crawler accessing the sitemap.xml file
  And there are special products available in the catalog
  When I request the sitemap.xml file from the server
  Then I should see URLs of all special products listed in the sitemap

Scenario: Verify that the "Continue Shopping" button redirects to a logical page after viewing special products
  Given I am on the special products page
  And there are multiple special products listed
  When I click on the "Continue Shopping" button after viewing or interacting with special products
  Then I should be redirected back to the homepage or another relevant page in the catalog

Scenario: Check that the mobile version of the special products page is responsive and user-friendly
  Given I am accessing the website from a mobile device
  And I navigate to the special products page
  When I view the special products list on my mobile screen
  Then the layout should be optimized for mobile, with all elements easily accessible and readable

Scenario: Ensure that the filters and sorting options are available in the mobile version of the special products page
  Given I am accessing the website from a mobile device
  And I navigate to the special products page
  When I attempt to use the filter or sort functionality on my mobile screen
  Then I should be able to apply filters and change sort orders without any issues

Scenario: Verify that clicking on pagination links works correctly in the mobile version of the special products page
  Given I am accessing the website from a mobile device
  And there are multiple pages of special products available
  When I click on a pagination link to navigate to another page of special products
  Then I should be taken to the correct page without any issues

Scenario: Ensure that the search bar is easily accessible and functional in the mobile version of the special products page
  Given I am accessing the website from a mobile device
  And I navigate to the special products page
  When I use the search bar to find a specific special product
  Then I should be able to enter keywords and see relevant results displayed

Scenario: Check that the "Add to Cart" button is prominently displayed for each special product in the mobile version of the special products page
  Given I am accessing the website from a mobile device
  And I navigate to the special products page
  When I view the list of special products on my mobile screen
  Then I should see an "Add to Cart" button clearly visible and easily tappable for each product

Scenario: Verify that the "Compare" functionality is available in the mobile version of the special products page
  Given I am accessing the website from a mobile device
  And I navigate to the special products page
  When I attempt to use the compare functionality on my mobile screen
  Then I should be able to select multiple special products for comparison without any issues

Scenario: Ensure that the "Wishlist" functionality is available in the mobile version of the special products page
  Given I am logged in as a registered user
  And I am accessing the website from a mobile device
  And I navigate to the special products page
  When I attempt to add a special product to my wishlist on my mobile screen
  Then the special product should be added to my wishlist, and I should see a notification

Scenario: Check that the breadcrumbs navigation is present and functional in the mobile version of the special products page
  Given I am accessing the website from a mobile device
  And I navigate to the special products page
  When I attempt to use the breadcrumb navigation on my mobile screen
  Then I should be able to click through the breadcrumb links to navigate back to previous pages or the homepage

Scenario: Verify that the "Continue Shopping" button is present and functional in the mobile version of the special products page
  Given I am accessing the website from a mobile device
  And I navigate to the special products page
  When I click on the "Continue Shopping" button after viewing or interacting with special products
  Then I should be redirected back to the homepage or another relevant page in the catalog

Scenario: Ensure that the mobile version of the special products page is optimized for fast loading times
  Given I am accessing the website from a mobile device with limited data
  And I navigate to the special products page
  When I load the special products page on my mobile device
  Then the page should load within an acceptable time frame without consuming excessive data
```



# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/product/special.php
# ==========================================

```gherkin
Feature: Special Products Page Functionality

  Scenario Outline: User navigates to special products page with default sorting and ordering
    Given the user accesses the special products page without any query parameters
    Then the products should be displayed in <default_sort> order, sorted by <default_order>
    And the pagination limit should be set to the default configuration value

  Examples:
    | default_sort   | default_order |
    | sort_order     | asc           |

  Scenario Outline: User navigates to special products page with specified sorting and ordering
    Given the user accesses the special products page with query parameters "sort=<sort>" and "order=<order>"
    Then the products should be displayed in <sort> order, sorted by <order>
  
  Examples:
    | sort        | order |
    | name        | asc   |
    | price       | desc  |
    | model       | asc   |

  Scenario Outline: User navigates to special products page with specified limit
    Given the user accesses the special products page with query parameter "limit=<limit>"
    Then the number of products displayed per page should be <limit>

  Examples:
    | limit |
    | 25    |
    | 50    |

  Scenario Outline: User navigates to special products page with specified page number
    Given the user accesses the special products page with query parameter "page=<page>"
    Then the correct set of products for page <page> should be displayed

  Examples:
    | page |
    | 2    |
    | 3    |

  Scenario: User clicks on a product from the special products page
    Given the user is on the special products page
    When the user clicks on a product thumbnail or name
    Then the user should be navigated to the individual product page of that product

  Scenario Outline: User sorts the products by different criteria
    Given the user is on the special products page with default sorting and ordering
    When the user selects "<sort> - <order>" from the sort dropdown
    Then the products should be displayed in <sort> order, sorted by <order>

  Examples:
    | sort        | order |
    | name        | asc   |
    | price       | desc  |

  Scenario Outline: User changes the number of products per page
    Given the user is on the special products page with default limit
    When the user selects "<limit>" from the limit dropdown
    Then the number of products displayed per page should be <limit>

  Examples:
    | limit |
    | 50    |
    | 100   |

  Scenario: User navigates through pagination links on special products page
    Given there are multiple pages of products on the special products page
    When the user clicks on "Next" link at the bottom of the page
    Then the next set of products should be displayed

  Scenario: User navigates back to previous page using pagination links on special products page
    Given the user is on a page other than the first page of the special products list
    When the user clicks on "Previous" link at the bottom of the page
    Then the previous set of products should be displayed

  Scenario: User navigates directly to a specific page using pagination links on special products page
    Given there are multiple pages of products on the special products page
    When the user clicks on a specific page number in the pagination links
    Then the products for that page should be displayed

  Scenario: Special products page displays correct canonical link tags
    Given the user is on the first page of the special products list
    Then the canonical link tag should point to the URL without any "page" parameter
    
    Given the user is on a subsequent page of the special products list
    Then the canonical link tag should point to the URL with the correct "page" parameter

  Scenario: Special products page displays prev and next links for pagination navigation
    Given there are multiple pages of products on the special products page
    When the user is on any page except the first one
    Then a "Previous" link should be displayed
    
    Given there are multiple pages of products on the special products page
    When the user is on any page except the last one
    Then a "Next" link should be displayed

  Scenario: Special products page displays total number of results and current pagination range
    Given there are multiple products listed on the special products page
    Then the page should display the correct total number of special products available
    
    And the page should display the correct range of product numbers being shown in the current view

  Scenario: Special products page shows truncated description for each product
    Given a product has a detailed description exceeding the configured length limit
    When the user views the product on the special products page
    Then the product description displayed should be truncated to the configured length with an ellipsis appended
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/product/related.php
# ==========================================

```gherkin
Feature: Product Related Functionality Testing

  Background:
    Given I am logged in as an admin user
    And I navigate to the product details page for "Test Product"

  Scenario: Displaying related products on the product details page
    When the product details page is loaded
    Then the system should display a section titled "Related Products"
    And the system should list at least one related product named "Related Product A"

  Scenario: No related products available
    Given there are no related products associated with "Test Product"
    When the product details page is loaded
    Then the system should not display a section titled "Related Products"

  Scenario: Clicking on a related product navigates to its detail page
    When I click on the link for "Related Product A" in the Related Products section
    Then I should be redirected to the product details page for "Related Product A"

  Scenario: Viewing related products as a guest user
    Given I am not logged in
    And I navigate to the product details page for "Test Product"
    When the product details page is loaded
    Then the system should display a section titled "Related Products"
    And the system should list at least one related product named "Related Product A"

  Scenario: Related products are displayed in alphabetical order
    Given there are multiple related products associated with "Test Product" named "Banana", "Apple", and "Cherry"
    When the product details page is loaded
    Then the related products should be listed in alphabetical order as follows:
      | Product Name |
      | Apple        |
      | Banana       |
      | Cherry       |

  Scenario: Related products are displayed with their respective images
    Given there are multiple related products associated with "Test Product"
    When the product details page is loaded
    Then each related product should have an image displayed alongside it

  Scenario: Filtering related products by category
    Given there are related products associated with "Test Product" in different categories
    And I navigate to the settings for "Related Products" in the admin panel
    When I filter related products by a specific category named "Fruits"
    Then only related products belonging to the "Fruits" category should be displayed on the product details page

  Scenario: Limiting the number of related products displayed
    Given there are more than five related products associated with "Test Product"
    And I navigate to the settings for "Related Products" in the admin panel
    When I set the limit to five related products
    Then only five related products should be displayed on the product details page

  Scenario: Related products have a "Add to Cart" button
    Given there is at least one related product associated with "Test Product"
    When the product details page is loaded
    Then each related product should have an "Add to Cart" button next to it

  Scenario: Adding a related product to cart from the product details page
    Given there is at least one related product associated with "Test Product"
    And I am on the product details page for "Test Product"
    When I click on the "Add to Cart" button for "Related Product A"
    Then the system should add "Related Product A" to my shopping cart
    And a success message should be displayed indicating that the item has been added to the cart

  Scenario: Related products have a price displayed
    Given there is at least one related product associated with "Test Product"
    When the product details page is loaded
    Then each related product should have its price displayed alongside it
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/product/related.php
# ==========================================

```gherkin
Feature: Related Products Display
  As a user viewing a product page,
  I want to see related products,
  So that I can explore additional items of interest.

  Background:
    Given the system is configured with valid product data
    And the "related.php" controller is updated with the latest logic

  Scenario: Displaying Related Products for a Valid Product ID
    Given a request to the related.php controller with a valid product_id parameter
    When the index method is invoked
    Then the system should retrieve related products associated with the given product_id
    And the system should generate thumbnails for each related product image
    And the system should format the description of each related product according to the configuration setting 'config_product_description_length'
    And the system should calculate the price and special price of each related product considering tax settings
    And the system should prepare an array of product data including thumbnail, description, price, special price, tax, minimum quantity, and hyperlink for each related product
    And the system should render the 'product/related' view with the prepared product data

  Scenario: Handling Missing Product ID Parameter
    Given a request to the related.php controller without a product_id parameter
    When the index method is invoked
    Then the system should treat the product_id as 0
    And the system should retrieve no related products associated with product_id 0
    And the system should render the 'product/related' view with an empty products array

  Scenario: Displaying Placeholder Image for Missing Product Image
    Given a request to the related.php controller with a valid product_id parameter
    And one of the related products has no image or the image file does not exist
    When the index method is invoked
    Then the system should use 'placeholder.png' as the image for that related product

  Scenario: Displaying Prices According to Customer Login Status and Configuration
    Given a request to the related.php controller with a valid product_id parameter
    And the customer is logged in or the configuration setting 'config_customer_price' is false
    When the index method is invoked
    Then the system should calculate and display the price and special price of each related product considering tax settings

  Scenario: Not Displaying Prices for Logged Out Customers with Price Setting Enabled
    Given a request to the related.php controller with a valid product_id parameter
    And the customer is not logged in
    And the configuration setting 'config_customer_price' is true
    When the index method is invoked
    Then the system should not display the price and special price of each related product

  Scenario: Calculating Tax Based on Configuration Setting
    Given a request to the related.php controller with a valid product_id parameter
    And the configuration setting 'config_tax' is true
    When the index method is invoked
    Then the system should calculate the tax for each related product based on its special price if available, otherwise on its regular price

  Scenario: Not Calculating Tax When Configuration Setting is Disabled
    Given a request to the related.php controller with a valid product_id parameter
    And the configuration setting 'config_tax' is false
    When the index method is invoked
    Then the system should not calculate tax for each related product and set tax to false

  Scenario: Handling Special Prices Correctly
    Given a request to the related.php controller with a valid product_id parameter
    And one of the related products has a special price
    When the index method is invoked
    Then the system should calculate the special price considering tax settings if applicable
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/product/manufacturer.php
# ==========================================

```gherkin
Feature: Manufacturer Page Functionality

  Background:
    Given I am logged in as a customer on the OpenCart website

  Scenario: Displaying Manufacturer Information
    When I navigate to the manufacturer page for 'ABC Manufacturer'
    Then I should see the title of the manufacturer 'ABC Manufacturer'
    And I should see a description about 'ABC Manufacturer'
    And I should see a list of products by 'ABC Manufacturer'

  Scenario: Filtering Products by Manufacturer
    When I navigate to the manufacturer page for 'XYZ Manufacturer'
    And I select the filter option 'Price' and set it between $10 and $50
    Then I should only see products within the price range of $10 to $50 from 'XYZ Manufacturer'

  Scenario: Sorting Products by Manufacturer
    When I navigate to the manufacturer page for 'DEF Manufacturer'
    And I select the sort option 'Price (Low > High)'
    Then the products should be listed in ascending order of price

  Scenario: Pagination on Manufacturer Page
    When I navigate to the manufacturer page for 'GHI Manufacturer' which has more than 20 products
    And I click on the second page link at the bottom of the product list
    Then I should see the next set of products from 'GHI Manufacturer'

  Scenario: Searching within Manufacturer's Products
    When I navigate to the manufacturer page for 'JKL Manufacturer'
    And I enter 'Special Product' in the search box and click search
    Then I should only see products that match the search term 'Special Product' by 'JKL Manufacturer'

  Scenario: Displaying Out of Stock Products Option on Manufacturer Page
    When I navigate to the manufacturer page for 'MNO Manufacturer'
    And I toggle the option to show out-of-stock products
    Then I should see both in-stock and out-of-stock products from 'MNO Manufacturer'

  Scenario: Viewing Product Details from Manufacturer Page
    When I navigate to the manufacturer page for 'PQR Manufacturer'
    And I click on a product named 'Featured Product'
    Then I should be redirected to the product detail page of 'Featured Product' by 'PQR Manufacturer'

  Scenario: Adding Product to Cart from Manufacturer Page
    When I navigate to the manufacturer page for 'STU Manufacturer'
    And I add 'Sample Product' to the shopping cart
    Then the item 'Sample Product' should be added to my cart

  Scenario: Comparing Products on Manufacturer Page
    When I navigate to the manufacturer page for 'VWX Manufacturer'
    And I check the compare option for 'Product A' and 'Product B'
    And I click on the 'Compare' button
    Then I should see a comparison table showing details of 'Product A' and 'Product B'

  Scenario: Writing Reviews on Manufacturer's Product Page
    When I navigate to the manufacturer page for 'YZA Manufacturer'
    And I click on 'Write a review' link for 'Reviewed Product'
    And I fill in the review form with title 'Great Product', rating 5 stars, and comment 'I love this product!'
    And I submit the review form
    Then my review should be displayed under the product 'Reviewed Product'

  Scenario: Manufacturer's Social Media Links on Manufacturer Page
    When I navigate to the manufacturer page for 'BCD Manufacturer'
    Then I should see social media links such as Facebook, Twitter, and Instagram for 'BCD Manufacturer'

  Scenario: Contacting Manufacturer via Form on Manufacturer Page
    When I navigate to the manufacturer page for 'EFG Manufacturer'
    And I fill in the contact form with name 'John Doe', email 'john.doe@example.com', and message 'Hello'
    And I submit the contact form
    Then a confirmation message should be displayed indicating that my message has been sent

  Scenario: Manufacturer's News Section on Manufacturer Page
    When I navigate to the manufacturer page for 'HIJ Manufacturer'
    Then I should see the latest news articles related to 'HIJ Manufacturer'

  Scenario: Manufacturer's Blog Section on Manufacturer Page
    When I navigate to the manufacturer page for 'KLM Manufacturer'
    Then I should see blog posts authored by or about 'KLM Manufacturer'

  Scenario: Manufacturer's Affiliate Program Information on Manufacturer Page
    When I navigate to the manufacturer page for 'NOP Manufacturer'
    Then I should see information regarding joining the affiliate program of 'NOP Manufacturer'

  Scenario: Manufacturer's Warranty and Support Section on Manufacturer Page
    When I navigate to the manufacturer page for 'QRS Manufacturer'
    Then I should see warranty details and customer support contact information for 'QRS Manufacturer'
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/product/manufacturer.php
# ==========================================

```gherkin
# Scenarios for Manufacturer Controller

## Index Functionality

### Scenario: Viewing the manufacturer list without any manufacturer_id
Given I am on the manufacturer page without specifying a manufacturer_id
When I request the manufacturer index page
Then I should see a list of manufacturers categorized by their first letter
And the breadcrumb should include links to Home and Brand
And each category should have a link to its corresponding manufacturer products

### Scenario: Viewing the manufacturer list with an invalid manufacturer_id
Given I am on the manufacturer page with an invalid manufacturer_id
When I request the manufacturer index page with an invalid manufacturer_id
Then I should see a list of manufacturers categorized by their first letter
And the breadcrumb should include links to Home and Brand
And each category should have a link to its corresponding manufacturer products

### Scenario: Accessing manufacturer info directly without manufacturer_id
Given I am on the manufacturer page
When I request the manufacturer index page with no manufacturer_id
Then I should see the list of manufacturers categorized by their first letter
And the breadcrumb should include links to Home and Brand

## Info Functionality

### Scenario: Viewing products for a specific manufacturer
Given I am on the manufacturer page
When I request the manufacturer info page with a valid manufacturer_id
Then I should see the products listed under that manufacturer
And the breadcrumb should include links to Home, Brand, and Manufacturer Name
And the page title should be the name of the manufacturer

### Scenario: Viewing products for a specific manufacturer with sorting by name in ascending order
Given I am on the manufacturer page
When I request the manufacturer info page with a valid manufacturer_id and sort=name&order=asc
Then I should see the products listed under that manufacturer sorted by name in ascending order
And the breadcrumb should include links to Home, Brand, and Manufacturer Name

### Scenario: Viewing products for a specific manufacturer with sorting by price in descending order
Given I am on the manufacturer page
When I request the manufacturer info page with a valid manufacturer_id and sort=price&order=desc
Then I should see the products listed under that manufacturer sorted by price in descending order
And the breadcrumb should include links to Home, Brand, and Manufacturer Name

### Scenario: Viewing products for a specific manufacturer with pagination
Given I am on the manufacturer page
When I request the manufacturer info page with a valid manufacturer_id and limit=10&page=2
Then I should see only 10 products listed from the second page of results
And the breadcrumb should include links to Home, Brand, and Manufacturer Name

### Scenario: Viewing an invalid manufacturer's product list
Given I am on the manufacturer page
When I request the manufacturer info page with an invalid manufacturer_id
Then I should be redirected to the not found error page

### Scenario: Accessing a single product directly from manufacturer page
Given I am on the manufacturer page
When I request the manufacturer info page with a valid manufacturer_id and product_id
Then I should be redirected to the product detail page of that specific product

### Scenario: Viewing products for a specific manufacturer with rating sorting if reviews are enabled
Given I am on the manufacturer page
And the review status is enabled
When I request the manufacturer info page with a valid manufacturer_id and sort=rating&order=asc
Then I should see the products listed under that manufacturer sorted by rating in ascending order
And the breadcrumb should include links to Home, Brand, and Manufacturer Name

### Scenario: Viewing products for a specific manufacturer with default sorting if reviews are disabled
Given I am on the manufacturer page
And the review status is disabled
When I request the manufacturer info page with a valid manufacturer_id and sort=rating&order=asc
Then I should see the products listed under that manufacturer sorted by default order
And the breadcrumb should include links to Home, Brand, and Manufacturer Name

### Scenario: Navigating through pages using pagination links
Given I am on the manufacturer page
When I request the manufacturer info page with a valid manufacturer_id and limit=10&page=2
Then I should see only 10 products listed from the second page of results
And there should be pagination controls to navigate to other pages

### Scenario: Navigating through sorting options
Given I am on the manufacturer page
When I request the manufacturer info page with a valid manufacturer_id and sort=model&order=desc
Then I should see the products listed under that manufacturer sorted by model in descending order
And there should be sorting controls to change the sort order

### Scenario: Navigating through limit options
Given I am on the manufacturer page
When I request the manufacturer info page with a valid manufacturer_id and limit=25
Then I should see 25 products listed per page
And there should be limit controls to change the number of products displayed per page
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/product/compare.php
# ==========================================

```gherkin
Feature: Product Comparison Functionality
  As a user,
  I want to compare products,
  So that I can make an informed decision.

Scenario: User adds two different products to the comparison list
  Given I am on the product listing page
  When I add "Product A" to the comparison list
  And I add "Product B" to the comparison list
  Then I should see a message indicating that both products have been added for comparison

Scenario: User views the product comparison page with two products
  Given I have "Product A" and "Product B" in my comparison list
  When I navigate to the product comparison page
  Then I should see details of "Product A" on the comparison table
  And I should see details of "Product B" on the comparison table

Scenario: User removes a product from the comparison list
  Given I have "Product A" and "Product B" in my comparison list
  When I navigate to the product comparison page
  And I remove "Product A" from the comparison list
  Then I should see a message indicating that "Product A" has been removed from comparison
  And I should not see details of "Product A" on the comparison table

Scenario: User attempts to add more than the allowed number of products for comparison
  Given the system allows a maximum of 3 products for comparison
  When I have added "Product A", "Product B", and "Product C" to the comparison list
  And I attempt to add "Product D" to the comparison list
  Then I should see an error message indicating that the limit has been reached

Scenario: User clears all products from the comparison list
  Given I have "Product A" and "Product B" in my comparison list
  When I navigate to the product comparison page
  And I clear all products from the comparison list
  Then I should see a message indicating that no products are available for comparison

Scenario: User navigates to an empty product comparison page
  Given there are no products in my comparison list
  When I navigate to the product comparison page
  Then I should see a message indicating that there are no products to compare

Scenario: User adds a product to the comparison list from a product detail page
  Given I am on the "Product A" detail page
  When I click the "Add to Compare" button
  Then I should see a message indicating that "Product A" has been added for comparison

Scenario: User attempts to add a duplicate product to the comparison list
  Given I have "Product A" in my comparison list
  When I attempt to add "Product A" again to the comparison list
  Then I should see a message indicating that "Product A" is already in the comparison list
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/product/compare.php
# ==========================================

```gherkin
Feature: Compare Product Functionality

  Background:
    Given the OpenCart environment is set up
    And the user has navigated to the product comparison page

  Scenario: Adding a new product to compare when no products are in comparison list
    Given the session data for 'compare' is not set
    When the user adds a product with ID 10 to the compare list via POST request
    Then the product with ID 10 should be added to the 'compare' session data
    And a success message should be returned indicating the product has been added
    And the total number of compared products should be updated to 1

  Scenario: Adding an existing product to compare list removes it and adds it back at the end
    Given there is already one product with ID 20 in the 'compare' session data
    When the user adds a product with ID 20 to the compare list via POST request
    Then the product with ID 20 should be removed from its previous position in the 'compare' session data
    And the product with ID 20 should be added back at the end of the 'compare' session data
    And a success message should be returned indicating the product has been added again
    And the total number of compared products should remain 1

  Scenario: Adding more than four products to compare list removes the oldest one
    Given there are already four products with IDs 30, 40, 50, and 60 in the 'compare' session data
    When the user adds a product with ID 70 to the compare list via POST request
    Then the oldest product with ID 30 should be removed from the 'compare' session data
    And the new product with ID 70 should be added to the end of the 'compare' session data
    And a success message should be returned indicating the product has been added
    And the total number of compared products should remain 4

  Scenario: Removing a product from compare list
    Given there are two products with IDs 80 and 90 in the 'compare' session data
    When the user removes the product with ID 80 from the compare list via GET request
    Then the product with ID 80 should be removed from the 'compare' session data
    And a success message should be returned indicating the product has been removed
    And the total number of compared products should be updated to 1

  Scenario: Attempting to remove a non-existent product from compare list
    Given there is one product with ID 100 in the 'compare' session data
    When the user attempts to remove a product with ID 110 (non-existent) from the compare list via GET request
    Then no changes should be made to the 'compare' session data
    And no success message should be returned

  Scenario: Viewing the comparison page with products in the compare list
    Given there are three products with IDs 120, 130, and 140 in the 'compare' session data
    When the user navigates to the product comparison page
    Then the comparison page should display information for products with IDs 120, 130, and 140
    And each product should have details such as description, image, price, manufacturer, availability, rating, reviews, weight, length, width, height, attributes, and links to view or remove the product

  Scenario: Viewing the comparison page with no products in the compare list
    Given there are no products in the 'compare' session data
    When the user navigates to the product comparison page
    Then the comparison page should display a message indicating that there are no products to compare
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/product/thumb.php
# ==========================================

```gherkin

Feature: Product Thumbnail Controller Functionality
  As a user,
  I want to ensure that the product thumbnail controller handles image requests correctly,
  So that the images are displayed accurately on the product pages.

Scenario Outline: Displaying Correct Product Thumbnails
  Given the system has a valid product with ID <product_id>
  And the product has an associated image at path <image_path>
  When the user requests the thumbnail of the product with ID <product_id>
  Then the system should return the image located at <expected_image_url>
  Examples:
    | product_id | image_path           | expected_image_url          |
    | 10         | catalog/image/test.jpg | http://example.com/image/test.jpg |
    | 20         | catalog/image/test2.png| http://example.com/image/test2.png|

Scenario: Handling Non-Existent Product IDs
  Given the system does not have a product with ID 999
  When the user requests the thumbnail of the product with ID 999
  Then the system should return a 404 Not Found response

Scenario: Handling Invalid Image Paths
  Given the system has a valid product with ID 10
  And the product's associated image path is invalid (e.g., catalog/image/nonexistent.jpg)
  When the user requests the thumbnail of the product with ID 10
  Then the system should return a default placeholder image

Scenario: Requesting Thumbnails with Different Sizes
  Given the system has a valid product with ID 10
  And the product has an associated image at path catalog/image/test.jpg
  When the user requests the thumbnail of the product with ID 10 and dimensions width=200&height=200
  Then the system should return a resized image with dimensions 200x200 pixels

Scenario: Handling Caching Mechanism for Thumbnails
  Given the system has a valid product with ID 10
  And the product has an associated image at path catalog/image/test.jpg
  When the user requests the thumbnail of the product with ID 10
  Then the system should store the generated thumbnail in cache
  And on subsequent requests for the same thumbnail, the system should serve it from cache

Scenario: Handling HTTPS Requests Correctly
  Given the system has a valid product with ID 10
  And the product has an associated image at path catalog/image/test.jpg
  When the user makes an HTTPS request for the thumbnail of the product with ID 10
  Then the system should return the thumbnail over a secure connection

Scenario: Handling Image Resizing Quality Settings
  Given the system has a valid product with ID 10
  And the product has an associated image at path catalog/image/test.jpg
  When the user requests the thumbnail of the product with ID 10 and quality setting q=85
  Then the system should return a resized image with quality set to 85

```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/product/thumb.php
# ==========================================

```gherkin
Feature: Product Thumbnail Functionality
  As a user, I want to ensure that the product thumbnail functionality is working correctly,
  So that I can interact with products as expected on the website.

  Scenario: Verify cart URL in data array
    Given the Thumb controller is initialized
    When the index method is called with an empty data array
    Then the 'cart' key in the data array should contain a valid URL pointing to 'common/cart.info'
    And the URL should include the current language parameter

  Scenario: Verify cart add URL in data array
    Given the Thumb controller is initialized
    When the index method is called with an empty data array
    Then the 'cart_add' key in the data array should contain a valid URL pointing to 'checkout/cart.add'
    And the URL should include the current language parameter

  Scenario: Verify wishlist add URL in data array
    Given the Thumb controller is initialized
    When the index method is called with an empty data array
    Then the 'wishlist_add' key in the data array should contain a valid URL pointing to 'account/wishlist.add'
    And the URL should include the current language parameter

  Scenario: Verify compare add URL in data array
    Given the Thumb controller is initialized
    When the index method is called with an empty data array
    Then the 'compare_add' key in the data array should contain a valid URL pointing to 'product/compare.add'
    And the URL should include the current language parameter

  Scenario: Verify review status in data array
    Given the Thumb controller is initialized
    And the configuration setting for 'config_review_status' is set to true
    When the index method is called with an empty data array
    Then the 'review_status' key in the data array should be equal to 1

  Scenario: Verify review status is false in data array
    Given the Thumb controller is initialized
    And the configuration setting for 'config_review_status' is set to false
    When the index method is called with an empty data array
    Then the 'review_status' key in the data array should be equal to 0

  Scenario: Verify currency in data array
    Given the Thumb controller is initialized
    And the session contains a currency setting of 'USD'
    When the index method is called with an empty data array
    Then the 'currency' key in the data array should be equal to 'USD'

  Scenario: Verify correct view file is loaded
    Given the Thumb controller is initialized
    When the index method is called with an empty data array
    Then the 'product/thumb' view file should be loaded and returned as a string
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/payment_method.php
# ==========================================

```gherkin
# Scenarios for Testing opencart/upload/catalog/controller/checkout/payment_method.php

Feature: Payment Method Selection in Checkout Process

  Background:
    Given I am on the payment method selection page during checkout

  @positive
  Scenario: User selects a valid payment method and proceeds to confirm order
    When I select "Credit Card" as my payment method
    And I provide valid credit card details
    Then I should see a success message indicating that the payment method is selected
    And I should be able to proceed to the order confirmation page

  @negative
  Scenario: User selects an invalid payment method and encounters an error
    When I select "Invalid Payment Method" as my payment method
    Then I should see an error message stating that the payment method is not available or valid

  @positive
  Scenario: User changes their mind about the payment method and selects a different one
    When I initially select "PayPal" as my payment method
    And then I change my selection to "Bank Transfer"
    Then I should see "Bank Transfer" selected as the current payment method
    And I should be able to proceed with bank transfer details

  @positive
  Scenario: User returns to previous step without selecting any payment method
    When I do not select any payment method and click on "Back"
    Then I should be redirected back to the shipping method selection page

  @negative
  Scenario: User tries to proceed without selecting a payment method
    When I do not select any payment method and click on "Continue"
    Then I should see an error message indicating that a payment method must be selected

  @positive
  Scenario: User views additional terms and conditions for the payment method
    When I click on the "Terms & Conditions" link under the payment method section
    Then I should see the Terms and Conditions modal or page opened

  @negative
  Scenario: User attempts to select a disabled payment method
    Given "Cheque" payment method is disabled in the admin settings
    When I try to select "Cheque" as my payment method
    Then I should not be able to select "Cheque"
    And I should see a message stating that the selected payment method is currently unavailable

  @positive
  Scenario: User selects a payment method with additional configuration required
    Given "Bitcoin" payment method requires an address input
    When I select "Bitcoin" as my payment method
    Then I should be prompted to enter a Bitcoin receiving address
    And when I provide a valid Bitcoin address and click "Continue"
    Then I should see a success message indicating that the Bitcoin payment details are accepted

  @positive
  Scenario: User selects a payment method with additional configuration required but cancels it
    Given "Google Pay" payment method requires Google authentication
    When I select "Google Pay" as my payment method
    And I click on "Cancel" during the Google authentication process
    Then I should be returned to the payment method selection page without selecting a payment method

  @positive
  Scenario: User selects a payment method that redirects to an external gateway for processing
    Given "Amazon Pay" is configured as a payment method with redirection
    When I select "Amazon Pay" as my payment method and click on "Continue"
    Then I should be redirected to the Amazon Pay external gateway page

  @positive
  Scenario: User selects a payment method that requires a login or registration prompt
    Given "PayPal Express Checkout" is configured to require user login
    When I select "PayPal Express Checkout" as my payment method and click on "Continue"
    Then I should be prompted to log in to my PayPal account

  @positive
  Scenario: User selects a payment method that provides multiple sub-options
    Given "Multi-Card Payment" is configured with Visa, Mastercard, and Discover options
    When I select "Multi-Card Payment" as my payment method
    Then I should see options to choose between Visa, Mastercard, or Discover
    And when I select "Visa" and provide valid visa card details
    Then I should be able to proceed with the order using the selected Visa card

  @negative
  Scenario: User selects a payment method that fails during configuration check
    Given there is an issue with the API connection for "Stripe"
    When I select "Stripe" as my payment method and click on "Continue"
    Then I should see an error message stating that Stripe payment processing is temporarily unavailable

  @positive
  Scenario: User selects a payment method that requires additional information after initial selection
    Given "Invoice" payment method requires billing address confirmation
    When I select "Invoice" as my payment method and click on "Continue"
    Then I should be prompted to confirm my billing address
    And when I confirm the address and click "Confirm Address"
    Then I should be able to proceed with the order using the Invoice payment method

  @positive
  Scenario: User selects a payment method that offers a discount upon selection
    Given "Store Credit" is configured to offer a $10 discount if selected
    When I select "Store Credit" as my payment method and click on "Continue"
    Then I should see the order total reduced by $10
    And I should be able to proceed with the discounted order

  @positive
  Scenario: User selects a payment method that requires a one-time security code entry
    Given "3D Secure" is enabled for "Credit Card" payments
    When I select "Credit Card" as my payment method and provide valid card details
    Then I should be prompted to enter a one-time security code sent to my mobile device
    And when I enter the correct security code and click "Submit"
    Then I should see a success message indicating that 3D Secure verification is complete

  @positive
  Scenario: User selects a payment method with additional fees
    Given "Gift Card" payment method incurs a $2 handling fee
    When I select "Gift Card" as my payment method and click on "Continue"
    Then I should see the order total increased by the $2 handling fee for Gift Card processing
    And I should be able to proceed with the order including the additional fee

  @negative
  Scenario: User selects a payment method that requires an update due to recent changes
    Given there are recent updates to the "Apple Pay" configuration affecting its availability
    When I select "Apple Pay" as my payment method and click on "Continue"
    Then I should see a warning message stating that Apple Pay is undergoing maintenance and will be available shortly

  @positive
  Scenario: User selects a payment method that requires additional user interaction
    Given "Klarna Installments" payment method requires agreement to installment terms
    When I select "Klarna Installments" as my payment method
    Then I should see the Klarna Installments agreement details
    And when I agree to the terms and click on "Accept Terms"
    Then I should be able to proceed with the order using Klarna Installments

  @positive
  Scenario: User selects a payment method that offers multiple currencies
    Given "Digital Currency" payment method supports Bitcoin, Ethereum, and Litecoin
    When I select "Digital Currency" as my payment method
    Then I should see options to choose between Bitcoin, Ethereum, or Litecoin
    And when I select "Ethereum" and provide valid Ethereum wallet details
    Then I should be able to proceed with the order using the selected Ethereum payment

  @positive
  Scenario: User selects a payment method that requires user confirmation for processing
    Given "Bank Transfer" payment method requires user confirmation of bank details
    When I select "Bank Transfer" as my payment method and click on "Continue"
    Then I should see a summary of the bank transfer details
    And when I confirm the details and click on "Confirm Details"
    Then I should be able to proceed with the order using Bank Transfer

  @positive
  Scenario: User selects a payment method that offers multiple installment options
    Given "Installment Plan" payment method offers 3, 6, or 12-month installments
    When I select "Installment Plan" as my payment method
    Then I should see options to choose between 3, 6, or 12-month installments
    And when I select the 6-month installment plan and click on "Continue"
    Then I should be able to proceed with the order using the selected installment plan

  @positive
  Scenario: User selects a payment method that requires user approval for processing
    Given "Mobile Wallet" payment method requires user approval via mobile app
    When I select "Mobile Wallet" as my payment method and click on "Continue"
    Then I should be prompted to approve the transaction in my mobile wallet app
    And when I approve the transaction in my mobile wallet app
    Then I should see a success message indicating that the payment is approved
```



# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/payment_method.php
# ==========================================

```gherkin
Feature: Payment Method Checkout Process

  Scenario Outline: Display payment method page with existing payment method
    Given the session data contains a payment method <payment_method> with code <code>
    When I access the payment method index
    Then the payment method name should be displayed as "<payment_method>"
    And the payment method code should be displayed as "<code>"

  Examples:
    | payment_method   | code |
    | Credit Card      | cc   |

  Scenario: Display payment method page without existing payment method
    Given the session data does not contain a payment method
    When I access the payment method index
    Then the payment method name should be an empty string
    And the payment method code should be an empty string

  Scenario Outline: Get available payment methods when cart has products and stock
    Given the cart contains <products> with stock status <stock_status>
    And the customer is logged in
    And a payment address is set in the session
    When I request to get payment methods
    Then the response should contain a list of available payment methods

  Examples:
    | products | stock_status |
    | 2        | true         |

  Scenario: Get available payment methods when cart has no products
    Given the cart contains 0 products
    And the customer is logged in
    And a payment address is set in the session
    When I request to get payment methods
    Then the response should contain a redirect to the cart page

  Scenario: Get available payment methods when customer is not logged in
    Given the cart contains 2 products with stock status true
    And the customer is not logged in
    And a payment address is set in the session
    When I request to get payment methods
    Then the response should contain an error message indicating customer session data is missing

  Scenario: Get available payment methods when payment address is not set and required
    Given the cart contains 2 products with stock status true
    And the customer is logged in
    And a payment address is not set in the session
    And config_checkout_payment_address is enabled
    When I request to get payment methods
    Then the response should contain an error message indicating payment address is missing

  Scenario: Get available payment methods when no shipping address is set and required
    Given the cart contains 2 products with stock status true
    And the customer is logged in
    And a payment address is set in the session
    And no shipping address is set in the session
    And the cart requires shipping
    When I request to get payment methods
    Then the response should contain an error message indicating shipping address is missing

  Scenario: Get available payment methods when no shipping method is set and required
    Given the cart contains 2 products with stock status true
    And the customer is logged in
    And a payment address is set in the session
    And a shipping address is set in the session
    And the cart requires shipping
    And no shipping method is set in the session
    When I request to get payment methods
    Then the response should contain an error message indicating shipping method is missing

  Scenario: Save selected payment method when all validations pass
    Given the cart contains 2 products with stock status true
    And the customer is logged in
    And a payment address is set in the session
    And available payment methods are loaded in the session
    When I save the payment method "<payment_method>"
    Then the selected payment method should be stored in the session as "<payment_method>"

  Examples:
    | payment_method |
    | Credit Card    |

  Scenario: Save selected payment method when invalid payment method is provided
    Given the cart contains 2 products with stock status true
    And the customer is logged in
    And a payment address is set in the session
    And available payment methods are loaded in the session
    When I save an invalid payment method "Invalid.Method"
    Then the response should contain an error message indicating the payment method is invalid

  Scenario: Add comment to order when order ID exists
    Given the session contains a valid order ID "<order_id>"
    When I add a comment "<comment>" to the order
    Then the comment should be stored in the session as "<comment>"

  Examples:
    | order_id | comment            |
    | 123      | Please deliver ASAP|

  Scenario: Add comment to order when order ID does not exist
    Given the session does not contain a valid order ID
    When I add a comment "Please deliver ASAP" to the order
    Then the response should contain an error message indicating the order is invalid

  Scenario Outline: Agree to terms and conditions
    Given the user agrees to terms and conditions as <agree>
    When I submit my agreement status
    Then the session should store the agreement status as <agree>

  Examples:
    | agree |
    | true  |
    | false |
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/cart.php
# ==========================================

```gherkin

Feature: Cart Functionality Testing for OpenCart
  As a user,
  I want to ensure that the cart functionality in OpenCart is working correctly after recent updates,
  So that I can add, modify, and remove items from my shopping cart seamlessly.

Scenario: User adds a product to the cart successfully
  Given the user is on the product page for "Test Product"
  When the user clicks on the "Add to Cart" button
  Then the system should display a success message indicating that "Test Product" has been added to the cart
  And the shopping cart icon in the header should show an updated count of items

Scenario: User updates the quantity of an item in the cart
  Given the user has added "Test Product" to the cart with a quantity of 1
  When the user navigates to the shopping cart page
  And changes the quantity of "Test Product" to 3
  And clicks on the update button for that product
  Then the system should display a success message indicating that the cart has been updated
  And the total price for "Test Product" in the cart should reflect the new quantity

Scenario: User removes an item from the cart
  Given the user has added "Test Product" to the cart
  When the user navigates to the shopping cart page
  And clicks on the remove button next to "Test Product"
  Then the system should display a success message indicating that "Test Product" has been removed from the cart
  And the total number of items in the cart should reflect the removal

Scenario: User tries to add a product with zero quantity
  Given the user is on the product page for "Test Product"
  When the user sets the quantity to 0 and clicks on the "Add to Cart" button
  Then the system should display an error message indicating that quantity must be greater than 0
  And the shopping cart icon in the header should not show any change

Scenario: User updates a product's quantity to zero, which removes it from the cart
  Given the user has added "Test Product" to the cart with a quantity of 1
  When the user navigates to the shopping cart page
  And sets the quantity of "Test Product" to 0
  And clicks on the update button for that product
  Then the system should display a success message indicating that "Test Product" has been removed from the cart
  And the total number of items in the cart should reflect the removal

Scenario: User updates multiple products' quantities in the cart
  Given the user has added "Test Product A" and "Test Product B" to the cart with quantities of 1 each
  When the user navigates to the shopping cart page
  And changes the quantity of "Test Product A" to 2
  And changes the quantity of "Test Product B" to 3
  And clicks on the update button for all products
  Then the system should display a success message indicating that the cart has been updated
  And the total price for each product in the cart should reflect their new quantities

Scenario: User checks out with items in the cart
  Given the user has added "Test Product" to the cart
  When the user navigates to the shopping cart page
  And clicks on the "Proceed to Checkout" button
  Then the user should be redirected to the checkout page
  And the product details in the checkout page should match those in the cart

Scenario: User checks out with an empty cart
  Given the user has no items in their cart
  When the user navigates to the shopping cart page
  And clicks on the "Proceed to Checkout" button
  Then the system should display a warning message indicating that the cart is empty
  And the user should remain on the shopping cart page

```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/cart.php
# ==========================================

```gherkin
Feature: Shopping Cart Functionality

  Background:
    Given I am on the OpenCart website
    And my shopping cart is empty

  Scenario: Displaying an empty shopping cart
    When I navigate to the shopping cart page
    Then I should see a message indicating that my cart is empty
    And I should be able to continue shopping by clicking a link to the home page

  Scenario: Adding a product to the shopping cart
    Given there is a product available for purchase with ID "123"
    When I add this product to my shopping cart with quantity "1"
    Then the product should appear in my shopping cart
    And I should see a success message confirming the addition of the product
    And I should be able to continue shopping by clicking a link to the home page

  Scenario: Adding a product with required options to the shopping cart
    Given there is a product available for purchase with ID "123" that requires an option
    When I select the required option and add the product to my shopping cart with quantity "1"
    Then the product should appear in my shopping cart
    And I should see a success message confirming the addition of the product

  Scenario: Adding a product without selecting a required option
    Given there is a product available for purchase with ID "123" that requires an option
    When I attempt to add the product to my shopping cart without selecting the required option
    Then I should see an error message indicating that the required option is not selected

  Scenario: Editing the quantity of a product in the shopping cart
    Given there is a product with ID "123" already added to my shopping cart with quantity "1"
    When I update the quantity of this product to "2"
    Then the updated quantity should be reflected in the shopping cart
    And I should see a success message confirming the edit

  Scenario: Removing a product from the shopping cart
    Given there is a product with ID "123" already added to my shopping cart
    When I remove this product from the shopping cart
    Then the product should no longer appear in the shopping cart
    And I should see a message indicating that the product has been removed

  Scenario: Displaying stock warnings for products in the shopping cart
    Given there is a product with ID "123" already added to my shopping cart and it is out of stock
    When I navigate to the shopping cart page
    Then I should see a warning message indicating that the product is out of stock

  Scenario: Displaying subscription details for products in the shopping cart
    Given there is a product with ID "123" already added to my shopping cart that has a subscription plan
    When I navigate to the shopping cart page
    Then I should see the subscription details for this product displayed correctly

  Scenario: Viewing the shopping cart as JSON
    Given there is a product with ID "123" already added to my shopping cart
    When I request the shopping cart information in JSON format
    Then I should receive a JSON response containing the product details and totals
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/shipping_method.php
# ==========================================

```gherkin
Feature: Shipping Method Selection in Checkout

  Background:
    Given I am logged into the OpenCart store as a registered customer
    And I have items in my shopping cart
    And I have navigated to the checkout process
    And I have entered and confirmed my billing details

  Scenario: Display available shipping methods for a specific location
    Given I have selected "United States" as my country during the address step
    And I have selected "California" as my state/region
    And I have provided my postcode
    When I proceed to the shipping method step
    Then I should see at least one shipping method option available

  Scenario: Display estimated shipping cost for each method
    Given there are multiple shipping methods available
    When I view the shipping methods options
    Then I should see an estimated cost displayed next to each shipping method

  Scenario: Select a preferred shipping method
    Given there are multiple shipping methods available
    And I can see the estimated costs for each option
    When I select "Standard Shipping" as my preferred shipping method
    Then "Standard Shipping" should be marked as selected

  Scenario: Update total cost when selecting a different shipping method
    Given I have initially selected "Standard Shipping"
    And the total checkout amount is displayed
    When I change my selection to "Express Shipping"
    Then the total checkout amount should update to include the new shipping cost

  Scenario: Display error message if no shipping methods are available
    Given I have selected a remote location where no shipping services operate
    When I proceed to the shipping method step
    Then I should see an error message indicating that no shipping methods are available

  Scenario: Continue to payment method after selecting a shipping method
    Given I have selected "Standard Shipping" as my preferred shipping method
    When I click on the "Continue" button
    Then I should be redirected to the payment method step of the checkout process

  Scenario: Remember selected shipping method for future checkouts (if feature is implemented)
    Given I have previously selected "Express Shipping"
    And I completed the purchase
    When I start a new checkout with the same address details
    Then "Express Shipping" should be pre-selected as my shipping method

  Scenario: Handle changes in available shipping methods based on cart content (if feature is implemented)
    Given there are multiple items in my cart from different vendors requiring different shipping options
    When I proceed to the shipping method step
    Then I should see a combined list of all applicable shipping methods for the entire order
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/shipping_method.php
# ==========================================

```gherkin
Feature: Shipping Method Management

  Background:
    Given I am a user in the checkout process

  Scenario: Displaying shipping method when available
    When I visit the shipping method page
    And a shipping method is selected in the session data
    Then I should see the name of the selected shipping method
    And I should see the code of the selected shipping method

  Scenario: Displaying empty shipping method details when none selected
    When I visit the shipping method page
    And no shipping method is selected in the session data
    Then I should not see any selected shipping method name
    And I should not see any selected shipping method code

  Scenario: Getting shipping quotes with valid cart and customer data
    Given my shopping cart has products and meets minimum requirements
    And stock levels are sufficient for all items or stock checkout is enabled
    And I am a logged-in customer
    And my payment address is set if required by settings
    And my shipping address is set if shipping is required
    When I request shipping quotes
    Then I should receive a list of available shipping methods

  Scenario: Getting error when cart has no products or insufficient stock and stock checkout is disabled
    Given my shopping cart does not have products or has insufficient stock and stock checkout is disabled
    And I am a logged-in customer
    And my payment address is set if required by settings
    And my shipping address is set if shipping is required
    When I request shipping quotes
    Then I should be redirected to the cart page

  Scenario: Getting error when no customer data is set
    Given my shopping cart has products and meets minimum requirements
    And stock levels are sufficient for all items or stock checkout is enabled
    And no customer data is set in session
    And my payment address is set if required by settings
    And my shipping address is set if shipping is required
    When I request shipping quotes
    Then I should receive an error indicating no customer data

  Scenario: Getting error when payment address is not set and required
    Given my shopping cart has products and meets minimum requirements
    And stock levels are sufficient for all items or stock checkout is enabled
    And I am a logged-in customer
    And the setting to require payment address is enabled
    And no payment address is set in session
    And my shipping address is set if shipping is required
    When I request shipping quotes
    Then I should receive an error indicating no payment address

  Scenario: Getting error when shipping address is not set and shipping is required
    Given my shopping cart has products and meets minimum requirements
    And stock levels are sufficient for all items or stock checkout is enabled
    And I am a logged-in customer
    And my payment address is set if required by settings
    And no shipping address is set in session
    And shipping is required
    When I request shipping quotes
    Then I should receive an error indicating no shipping address

  Scenario: Getting error when no shipping methods are available
    Given my shopping cart has products and meets minimum requirements
    And stock levels are sufficient for all items or stock checkout is enabled
    And I am a logged-in customer
    And my payment address is set if required by settings
    And my shipping address is set if shipping is required
    When I request shipping quotes
    And no shipping methods are available
    Then I should receive an error indicating no shipping methods are available

  Scenario: Saving selected shipping method with valid data
    Given my shopping cart has products and meets minimum requirements
    And stock levels are sufficient for all items or stock checkout is enabled
    And I am a logged-in customer
    And my payment address is set if required by settings
    And my shipping address is set if shipping is required
    When I save a selected shipping method
    Then the selected shipping method should be saved in session data
    And I should receive a success message indicating the shipping method was saved

  Scenario: Saving shipping method with no customer data
    Given my shopping cart has products and meets minimum requirements
    And stock levels are sufficient for all items or stock checkout is enabled
    And no customer data is set in session
    And my payment address is set if required by settings
    And my shipping address is set if shipping is required
    When I save a selected shipping method
    Then I should receive an error indicating no customer data

  Scenario: Saving shipping method with no payment address when required
    Given my shopping cart has products and meets minimum requirements
    And stock levels are sufficient for all items or stock checkout is enabled
    And I am a logged-in customer
    And the setting to require payment address is enabled
    And no payment address is set in session
    And my shipping address is set if shipping is required
    When I save a selected shipping method
    Then I should receive an error indicating no payment address

  Scenario: Saving shipping method with no shipping address when required
    Given my shopping cart has products and meets minimum requirements
    And stock levels are sufficient for all items or stock checkout is enabled
    And I am a logged-in customer
    And my payment address is set if required by settings
    And no shipping address is set in session
    And shipping is required
    When I save a selected shipping method
    Then I should receive an error indicating no shipping address

  Scenario: Saving invalid or non-existent shipping method
    Given my shopping cart has products and meets minimum requirements
    And stock levels are sufficient for all items or stock checkout is enabled
    And I am a logged-in customer
    And my payment address is set if required by settings
    And my shipping address is set if shipping is required
    When I save a non-existent or invalid shipping method
    Then I should receive an error indicating the selected shipping method is invalid

  Scenario: Saving shipping method clears previous payment methods
    Given my shopping cart has products and meets minimum requirements
    And stock levels are sufficient for all items or stock checkout is enabled
    And I am a logged-in customer
    And my payment address is set if required by settings
    And my shipping address is set if shipping is required
    When I save a selected shipping method
    Then the previous payment methods data should be cleared from session
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/register.php
# ==========================================

```gherkin
Feature: Customer Registration during Checkout

  Background:
    Given I am on the checkout registration page

  @happy_path
  Scenario: A new customer registers successfully
    When I provide valid personal details including email, first name, last name, and password
    And I confirm the password by entering it in the confirm password field
    And I accept the terms and conditions
    Then I should be able to click the register button
    And I should be redirected to the checkout payment page
    And a success message should be displayed indicating that my account has been created

  @invalid_email
  Scenario: A customer attempts to register with an invalid email format
    When I provide an invalid email address
    And I fill in all other required fields with valid data
    Then I should see an error message indicating the email is not valid

  @mismatched_passwords
  Scenario: A customer attempts to register with mismatched passwords
    When I enter a password in the password field
    And I enter a different password in the confirm password field
    Then I should see an error message indicating that the passwords do not match

  @missing_required_field
  Scenario Outline: A customer attempts to register without providing <field>
    Given I leave the <field> blank
    And I fill in all other required fields with valid data
    When I click the register button
    Then I should see an error message indicating that the <field> is required

    Examples:
      | field         |
      | email         |
      | first name    |
      | last name     |
      | password      |

  @terms_and_conditions_not_accepted
  Scenario: A customer attempts to register without accepting the terms and conditions
    When I provide all valid personal details including email, first name, last name, and password
    And I do not accept the terms and conditions
    Then I should see an error message indicating that I must agree to the terms and conditions

  @existing_email
  Scenario: A customer attempts to register with an already existing email address
    When I provide an email address that is already registered
    And I fill in all other required fields with valid data
    Then I should see an error message indicating that this email address is already registered

  @password_strength_policy
  Scenario Outline: A customer attempts to register with a password that does not meet the <policy>
    When I enter a password that does not meet the <policy>
    And I fill in all other required fields with valid data
    Then I should see an error message indicating that the password does not meet the <policy> requirement

    Examples:
      | policy         |
      | minimum length |
      | includes number|
      | includes symbol|

  @captcha_verification
  Scenario: A customer attempts to register without passing captcha verification
    When I provide all valid personal details including email, first name, last name, and password
    And the captcha is displayed on the form
    And I do not correctly solve the captcha
    Then I should see an error message indicating that the captcha was not solved correctly

  @newsletter_subscription
  Scenario Outline: A customer registers with or without newsletter subscription
    When I provide all valid personal details including email, first name, last name, and password
    And I <action> the subscribe to newsletter checkbox
    Then I should be registered successfully
    And my subscription status for the newsletter should be <status>

    Examples:
      | action   | status |
      | check    | active |
      | uncheck  | inactive |

```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/register.php
# ==========================================

```gherkin
Feature: Customer Registration and Checkout Process

  Scenario Outline: Customer registration should display required fields based on configuration
    Given I am on the customer registration page
    And the configuration for guest checkout is <guest_checkout>
    And the configuration for requiring telephone number is <telephone_required>
    Then the payment address section should be <payment_address_visible>
    And the telephone field should be <telephone_field_visible>

    Examples:
      | guest_checkout | telephone_required | payment_address_visible | telephone_field_visible |
      | true           | false              | visible                 | optional                |
      | false          | true               | visible                 | required                |

  Scenario: Customer registration should pre-fill fields if customer is logged in
    Given I am a registered customer with the following details:
      | firstname | lastname | email         | telephone |
      | John      | Doe      | john@example.com | 1234567890 |
    And I have successfully logged in to my account
    When I navigate to the customer registration page
    Then the first name field should be pre-filled with "John"
    And the last name field should be pre-filled with "Doe"
    And the email field should be pre-filled with "john@example.com"
    And the telephone field should be pre-filled with "1234567890"

  Scenario: Customer registration should display customer group options based on configuration
    Given I am on the customer registration page
    And the following customer groups are available in the system:
      | customer_group_id | name       |
      | 1                 | Default    |
      | 2                 | Wholesale  |
    And the configuration allows only the "Default" group for new registrations
    Then I should see only one option for customer group named "Default"
    And I should not see an option for customer group named "Wholesale"

  Scenario: Customer registration should validate required fields
    Given I am on the customer registration page
    When I submit the form without filling in the first name, last name, email, and password
    Then I should see validation errors for the following fields:
      | field     |
      | firstname |
      | lastname  |
      | email     |
      | password  |

  Scenario: Customer registration should validate custom fields based on their rules
    Given I am on the customer registration page
    And there is a required text custom field named "Nickname" with regex validation for alphabetic characters only
    When I submit the form with the following details:
      | firstname | lastname | email         | password | nickname |
      | John      | Doe      | john@example.com | 123456   | 123abc |
    Then I should see a validation error for the "Nickname" field indicating it must contain only alphabetic characters

  Scenario: Customer registration should enforce unique email addresses
    Given I am on the customer registration page
    And there is already an account registered with the email "jane@example.com"
    When I submit the form with the following details:
      | firstname | lastname | email         | password |
      | Jane      | Doe      | jane@example.com | 123456   |
    Then I should see a validation error stating that the email address is already registered

  Scenario: Customer registration should handle guest checkout based on cart contents
    Given my shopping cart contains downloadable products
    And I am on the customer registration page
    When I submit the form as a guest user
    Then I should see an error message indicating that account creation is required for purchasing downloads

  Scenario: Customer registration should validate payment address fields if required
    Given I am on the customer registration page
    And the configuration requires payment address details
    When I submit the form without filling in the payment address, city, postcode, country, and zone
    Then I should see validation errors for the following fields:
      | field          |
      | payment_address_1  |
      | payment_city     |
      | payment_postcode   |
      | payment_country_id |
      | payment_zone_id    |

  Scenario: Customer registration should validate shipping address fields if required and shipping is needed
    Given I am on the customer registration page
    And my shopping cart requires shipping
    When I submit the form without filling in the shipping address, city, postcode, country, and zone
    Then I should see validation errors for the following fields:
      | field          |
      | shipping_address_1  |
      | shipping_city     |
      | shipping_postcode   |
      | shipping_country_id |
      | shipping_zone_id    |

  Scenario: Customer registration should handle captcha if enabled
    Given I am on the customer registration page
    And captcha is enabled for the register page
    When I submit the form without providing a valid captcha response
    Then I should see an error message indicating that the captcha verification failed

  Scenario: Customer registration should display terms and conditions information link
    Given there is an account agreement information with ID 5
    And the configuration points to this information ID for the account agreement
    When I am on the customer registration page
    Then I should see a link to view the account agreement information titled "Terms & Conditions"

  Scenario: Customer registration should redirect to cart if validation fails and cart is invalid
    Given my shopping cart does not meet minimum requirements
    And I am on the customer registration page
    When I submit the form
    Then I should be redirected to the cart page with an appropriate error message

  Scenario: Customer registration should handle file uploads correctly based on configuration
    Given I am on the customer registration page
    And there is a file upload field for profile pictures
    When I attempt to upload a file larger than the maximum allowed size
    Then I should see a validation error indicating that the file exceeds the maximum size of <config_file_max_size> MB

  Scenario: Customer registration should save user details and redirect to checkout if successful
    Given I am on the customer registration page
    And I fill in all required fields with valid information
    When I submit the form
    Then my account should be created successfully
    And I should be redirected to the checkout page

  Scenario: Customer registration should allow guest checkout if enabled and applicable
    Given I am on the customer registration page
    And the configuration allows guest checkout
    And my shopping cart does not contain downloadable products or subscriptions
    When I select the option to continue as a guest
    And I fill in all required fields with valid information
    Then I should be able to proceed to checkout without creating an account

  Scenario: Customer registration should handle agreement to terms and conditions
    Given I am on the customer registration page
    And there is an agreement for terms and conditions
    When I submit the form without agreeing to the terms and conditions
    Then I should see a validation error indicating that I must agree to the terms and conditions

  Scenario: Customer registration should validate custom fields in shipping address if required
    Given I am on the customer registration page
    And there is a required text custom field named "Shipping Instructions" for shipping addresses
    When I submit the form without filling in the "Shipping Instructions" field
    Then I should see a validation error for the "Shipping Instructions" field indicating it is required

  Scenario: Customer registration should handle different customer group settings correctly
    Given there are multiple customer groups available
    And each customer group has different configurations (e.g., price visibility, downloadable product access)
    When I register with a specific customer group
    Then my account should be created with the appropriate settings for that customer group

  Scenario: Customer registration should handle country and zone selection correctly
    Given I am on the customer registration page
    And there are multiple countries available in the system
    When I select a country that requires a postcode
    Then I should see the postcode field as required
    And when I select a country that does not require a postcode
    Then the postcode field should be optional

  Scenario: Customer registration should handle custom fields with regex validation correctly
    Given I am on the customer registration page
    And there is a text custom field with regex validation for phone numbers (e.g., must contain only digits)
    When I submit the form with an invalid phone number containing letters or special characters
    Then I should see a validation error indicating that the phone number must contain only digits

  Scenario: Customer registration should handle customer group selection correctly based on configuration
    Given there are multiple customer groups available in the system
    And the configuration allows only specific customer groups for new registrations
    When I attempt to register with a customer group not allowed by the configuration
    Then I should see an error message indicating that the selected customer group is invalid

  Scenario: Customer registration should handle agreement to terms and conditions correctly if enabled
    Given there are multiple terms and conditions agreements available
    And the configuration specifies which agreement should be shown during registration
    When I am on the customer registration page
    Then I should see a link or text for the specified terms and conditions agreement
    And when I submit the form without agreeing to the terms and conditions
    Then I should see a validation error indicating that I must agree to the terms and conditions

  Scenario: Customer registration should handle file uploads with valid files correctly
    Given I am on the customer registration page
    And there is a file upload field for profile pictures
    When I upload a valid file within the allowed size limit
    Then the file should be uploaded successfully without any errors
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/payment_address.php
# ==========================================

```gherkin
Feature: Payment Address Functionality in Checkout Process

  Background:
    Given I am logged into the Opencart system as a customer
    And I have items added to my shopping cart
    And I am on the payment address page during checkout

  @payment_address_update
  Scenario: Customer updates their payment address
    When I enter a new address in the "Address 1" field with value "123 New Street"
    And I update the "City" field to "New City"
    And I select "New State" from the "State" dropdown
    And I enter "12345" in the "Post Code" field
    And I click on the "Continue" button
    Then I should be redirected to the shipping method page
    And the payment address should be updated with "123 New Street, New City, New State, 12345"

  @payment_address_guest
  Scenario: Guest customer enters a new payment address during checkout
    Given I am on the payment address page as a guest customer
    When I enter "Guest Customer" in the "First Name" field
    And I enter "Last Name" in the "Last Name" field
    And I enter "guest@example.com" in the "E-Mail" field
    And I enter "123 Guest Street" in the "Address 1" field
    And I update the "City" field to "Guest City"
    And I select "Guest State" from the "State" dropdown
    And I enter "54321" in the "Post Code" field
    And I click on the "Continue" button
    Then I should be redirected to the shipping method page
    And the payment address should be updated with "123 Guest Street, Guest City, Guest State, 54321"

  @payment_address_default
  Scenario: Customer selects their default address as payment address
    Given I have a default address set in my account
    When I click on the radio button next to "My Default Address"
    And I click on the "Continue" button
    Then I should be redirected to the shipping method page
    And the payment address should be pre-filled with my default address details

  @payment_address_validation
  Scenario: Customer submits invalid payment address data
    When I leave the "Address 1" field empty
    And I click on the "Continue" button
    Then I should see a validation error message indicating that Address 1 is required
    And I should remain on the payment address page

  @payment_address_different_shipping
  Scenario: Customer selects to use a different shipping address
    Given I have entered a payment address
    When I check the box next to "My delivery and billing addresses are different"
    Then I should be redirected to the shipping address page

  @payment_address_same_as_delivery
  Scenario: Customer uses the same address for both payment and delivery
    Given I have entered a payment address
    And I have entered a separate shipping address
    When I uncheck the box next to "My delivery and billing addresses are different"
    Then the payment address should be set to match the shipping address

  @payment_address_country_change
  Scenario: Customer changes country on payment address page
    Given I am on the payment address page
    When I change the "Country" dropdown to "France"
    And I click on the "Continue" button
    Then the "State" dropdown should be updated with regions of France
```

This Gherkin feature file outlines detailed scenarios for testing various functionalities related to the `payment_address.php` controller in the Opencart checkout process. Each scenario focuses on specific behaviors and interactions expected from this file, including updating addresses, handling guest customers, using default addresses, validating input, and managing different address options.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/payment_address.php
# ==========================================

```gherkin
Feature: Payment Address Management
  As a customer,
  I want to manage my payment address during checkout,
  So that I can ensure correct billing information is used.

  Scenario: Display payment address form with pre-filled data
    Given the customer is logged in
    And there are addresses associated with the customer account
    When the customer accesses the payment address page
    Then the payment address form should be displayed
    And the existing addresses should be listed
    And the first name field should have the default value from the session if available
    And the last name field should have the default value from the session if available
    And the company field should have the default value from the session if available
    And the address line 1 field should have the default value from the session if available
    And the address line 2 field should have the default value from the session if available
    And the city field should have the default value from the session if available
    And the postcode field should have the default value from the session if available
    And the country dropdown should be pre-selected with the default country ID from the configuration
    And custom fields relevant to the address location should be displayed

  Scenario: Save a new payment address
    Given the customer is logged in
    When the customer fills out the payment address form with valid data
    And submits the form
    Then a new address should be created for the customer account
    And the new address ID should be returned in the JSON response
    And the session should store the newly added address as the payment address
    And a success message should be displayed in the JSON response

  Scenario: Save an existing payment address
    Given the customer is logged in
    When the customer selects an existing address from the list and submits it
    Then the selected address should be set as the payment address in the session
    And a success message should be displayed in the JSON response

  Scenario: Handling errors during payment address save
    Given the customer is logged in
    When the customer fills out the payment address form with invalid data
    And submits the form
    Then the appropriate error messages should be returned in the JSON response

  Scenario: Redirect to cart if no products or insufficient stock
    Given the customer's cart is empty
    Or there are insufficient stock items in the cart
    When the customer attempts to access the payment address page
    Then they should be redirected to the shopping cart page

  Scenario: Redirect to login if not logged in
    Given the customer is not logged in
    When the customer attempts to access the payment address page
    Then they should be redirected to the login page

  Scenario: Redirect to cart if payment address is not required
    Given the payment address requirement setting is disabled in configuration
    When the customer accesses the payment address page
    Then they should be redirected to the shopping cart page

  Scenario: Upload token generation and link creation
    Given the customer accesses the payment address page
    When the system generates an upload token
    And creates a URL for file uploads
    Then the upload token should be stored in the session
    And the upload URL should include the language and upload token as query parameters

  Scenario: Custom field validation during payment address save
    Given there are custom fields associated with the customer group
    When the customer fills out the payment address form with invalid custom field data
    And submits the form
    Then appropriate error messages for the custom fields should be returned in the JSON response
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/checkout.php
# ==========================================

```gherkin
Feature: Checkout Process Functionality
  As a user, I want to go through the checkout process so that I can place an order.

  Background:
    Given I am on the homepage of the OpenCart store

  @happy_path
  Scenario: User completes the checkout process successfully
    When I navigate to the shopping cart page
    And I proceed to the checkout page
    Then I should see the billing address form
    When I fill in the billing address details with valid information
    And I click on continue
    Then I should see the shipping address form
    When I fill in the shipping address details with valid information
    And I click on continue
    Then I should see the delivery method options
    When I select a delivery method and click on continue
    Then I should see the payment method options
    When I select a payment method and click on continue
    Then I should see the confirm order page
    When I agree to terms and conditions and click on confirm order
    Then my order should be placed successfully
    And I should see an order confirmation message

  @guest_checkout
  Scenario: Guest user completes the checkout process without creating an account
    Given I am a guest user
    When I navigate to the shopping cart page
    And I proceed to the checkout page
    Then I should see the billing address form with a guest checkout option
    When I select guest checkout and click on continue
    Then I should be prompted to fill in the billing details without account creation
    When I fill in the billing address details with valid information
    And I click on continue
    Then I should see the shipping address form
    When I choose to use a different address for delivery and fill in the shipping address details with valid information
    And I click on continue
    Then I should see the delivery method options
    When I select a delivery method and click on continue
    Then I should see the payment method options
    When I select a payment method and agree to terms and conditions, then click on confirm order
    Then my order should be placed successfully as a guest
    And I should see an order confirmation message

  @login_checkout
  Scenario: Registered user logs in during checkout process
    Given I have an existing account with OpenCart store
    When I navigate to the shopping cart page
    And I proceed to the checkout page
    Then I should see the billing address form with a login option
    When I log in with my valid credentials
    Then I should be redirected to the next step of the checkout process with my saved addresses populated
    When I select an existing shipping address or add a new one and click on continue
    Then I should see the delivery method options
    When I select a delivery method and click on continue
    Then I should see the payment method options
    When I select a payment method and agree to terms and conditions, then click on confirm order
    Then my order should be placed successfully as a registered user
    And I should see an order confirmation message

  @invalid_data_handling
  Scenario: User provides invalid data during checkout process
    Given I am on the checkout page
    When I fill in the billing address details with invalid information (e.g., missing required fields)
    And I click on continue
    Then I should see validation error messages indicating which fields need to be corrected

  @terms_and_conditions
  Scenario: User does not agree to terms and conditions before placing order
    Given I am on the confirm order page
    When I do not check the box agreeing to the terms and conditions
    And I click on confirm order
    Then I should see an error message indicating that I must agree to the terms and conditions

  @payment_method_failure
  Scenario: Selected payment method fails during checkout process
    Given I am on the payment method page with a selected payment option
    When I attempt to proceed to the next step without meeting the requirements of the selected payment method (e.g., insufficient balance, declined card)
    Then I should see an error message indicating that there was an issue with the payment method

  @delivery_method_failure
  Scenario: Selected delivery method is unavailable for the shipping address provided
    Given I am on the delivery method page with a selected shipping address
    When I select a delivery method and click on continue
    Then I should see an error message indicating that the chosen delivery method is not available for my shipping location

  @return_to_cart
  Scenario: User returns to shopping cart from checkout process
    Given I am on the billing address form during checkout
    When I click on the link to return to the shopping cart
    Then I should be redirected back to the shopping cart page
```

This Gherkin document includes a variety of scenarios that focus on testing different aspects and functionalities provided by the `checkout.php` file in OpenCart. Each scenario outlines steps from navigating to the checkout process, filling out forms with valid or invalid data, handling payment and delivery methods, agreeing to terms and conditions, and placing an order successfully or encountering errors during the process.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/checkout.php
# ==========================================

```gherkin
Feature: Checkout Page Functionality

  Background:
    Given I am viewing the checkout page

  Scenario: Cart is empty, redirect to cart page
    Given my shopping cart is empty
    When I visit the checkout page
    Then I should be redirected to the cart page

  Scenario: Cart has products but no stock and stock checkout is disabled, redirect to cart page
    Given my shopping cart contains products that are out of stock
    And the configuration for stock checkout is disabled
    When I visit the checkout page
    Then I should be redirected to the cart page

  Scenario: Cart total does not meet minimum order requirement, redirect to cart page
    Given my shopping cart total does not meet the minimum order requirement
    When I visit the checkout page
    Then I should be redirected to the cart page

  Scenario: User is not logged in and registration form is displayed
    Given I am not logged in as a customer
    When I visit the checkout page
    Then I should see the registration form

  Scenario: User is logged in, payment address section is displayed if enabled
    Given I am logged in as a customer
    And the configuration for checkout payment address is enabled
    When I visit the checkout page
    Then I should see the payment address section

  Scenario: User is logged in and has items requiring shipping, shipping address section is displayed
    Given I am logged in as a customer
    And my shopping cart contains items that require shipping
    When I visit the checkout page
    Then I should see the shipping address section

  Scenario: Cart contains items requiring shipping, shipping method section is displayed
    Given my shopping cart contains items that require shipping
    When I visit the checkout page
    Then I should see the shipping method section

  Scenario: Payment method selection section is always displayed
    When I visit the checkout page
    Then I should see the payment method selection section

  Scenario: Order confirmation section is always displayed
    When I visit the checkout page
    Then I should see the order confirmation section

  Scenario: Page includes all necessary common components
    When I visit the checkout page
    Then I should see the left column
    And I should see the right column
    And I should see the content top section
    And I should see the content bottom section
    And I should see the footer
    And I should see the header
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/confirm.php
# ==========================================

```gherkin
Feature: Checkout Confirmation Logic
  As a user going through the checkout process,
  I want to ensure that my order confirmation is processed correctly,
  So that I can complete my purchase without any issues.

Scenario: User confirms order successfully
  Given I have items in my shopping cart
  And I navigate to the checkout page
  When I fill in all required billing and shipping information
  And I select a payment method
  And I review my order details on the confirm page
  Then I should see a summary of my order including total amount, tax, and shipping costs
  And I should have the option to agree to terms and conditions
  When I click the confirm button
  Then I should be redirected to the success page indicating that my order has been placed

Scenario: User attempts to confirm order without agreeing to terms and conditions
  Given I am on the checkout confirmation page with all details filled in
  And I have not agreed to the terms and conditions
  When I click the confirm button
  Then I should see an error message stating that I must agree to the terms and conditions

Scenario: User navigates away from the confirmation page after filling details
  Given I am on the checkout confirmation page with all details filled in
  And I have agreed to the terms and conditions
  When I navigate away from the confirmation page
  Then my cart should still contain the items I was trying to purchase

Scenario: User confirms order with a gift voucher applied
  Given I have added a valid gift voucher to my cart
  And I am on the checkout confirmation page with all details filled in
  When I click the confirm button
  Then I should see the gift voucher amount deducted from the total amount on the success page

Scenario: User confirms order with a discount coupon applied
  Given I have added a valid discount coupon to my cart
  And I am on the checkout confirmation page with all details filled in
  When I click the confirm button
  Then I should see the discount amount deducted from the total amount on the success page

Scenario: User confirms order with multiple items including taxes and shipping costs
  Given I have multiple items in my cart, some taxable and others non-taxable
  And I am on the checkout confirmation page with all details filled in
  When I click the confirm button
  Then I should see a breakdown of the total amount, including individual item prices, tax amounts, and shipping costs

Scenario: User confirms order with free shipping
  Given my cart qualifies for free shipping based on certain criteria
  And I am on the checkout confirmation page with all details filled in
  When I click the confirm button
  Then I should see that the shipping cost is zero on the success page

Scenario: User confirms order with additional costs (e.g., gift wrapping)
  Given there are additional costs such as gift wrapping available and selected during checkout
  And I am on the checkout confirmation page with all details filled in
  When I click the confirm button
  Then I should see the additional costs reflected in the total amount on the success page

Scenario: User confirms order with a payment method requiring additional steps (e.g., PayPal)
  Given I have selected a payment method that requires additional steps, such as PayPal
  And I am on the checkout confirmation page with all details filled in
  When I click the confirm button
  Then I should be redirected to the payment gateway's website to complete the transaction

Scenario: User confirms order but payment fails
  Given I have selected a payment method that will fail for testing purposes
  And I am on the checkout confirmation page with all details filled in
  When I click the confirm button
  Then I should see an error message indicating that the payment has failed
  And I should still be able to go back and try another payment method

Scenario: User confirms order with a partial stock situation (some items out of stock)
  Given my cart contains some items that are out of stock but others are available
  And I am on the checkout confirmation page with all details filled in
  When I click the confirm button
  Then I should see an error message indicating which items are out of stock
  And those out-of-stock items should be removed from my cart

Scenario: User confirms order with a product that has weight and requires shipping insurance
  Given my cart contains a product that has weight and requires shipping insurance
  And the shipping insurance option is available and selected during checkout
  And I am on the checkout confirmation page with all details filled in
  When I click the confirm button
  Then I should see the shipping insurance cost included in the total amount on the success page

Scenario: User confirms order with a digital product only
  Given my cart contains only digital products that do not require shipping
  And I am on the checkout confirmation page with all details filled in
  When I click the confirm button
  Then I should not see any shipping costs listed on the success page
```



# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/confirm.php
# ==========================================

```gherkin

Feature: Checkout Confirmation Process
  As a customer,
  I want to confirm my order details before placing it,
  So that I can ensure everything is correct before finalizing the purchase.

  Scenario Outline: Order confirmation fails when required session data is missing
    Given the customer is logged in with ID <customer_id>
    And the cart contains products
    And the shipping address has been set with address ID <shipping_address_id>
    And the payment method has been set to <payment_method>
    But the <missing_data> is not provided
    When the checkout confirmation page is accessed
    Then the order should not be generated
    And an error message should be displayed indicating that <error_message>

    Examples:
      | customer_id | shipping_address_id | payment_method         | missing_data             | error_message                           |
      |-------------|---------------------|------------------------|--------------------------|-----------------------------------------|
      | 12345       | 67890               | cod                    | customer data            | Customer details are required           |
      | 12345       |                     | cod                    | shipping address         | Shipping address is required          |
      | 12345       | 67890               |                        | payment method           | Payment method is required            |

  Scenario: Order confirmation succeeds with all necessary data provided
    Given the customer is logged in with ID 12345
    And the cart contains products
    And the shipping address has been set with address ID 67890
    And the payment method has been set to cod
    And the checkout terms have been agreed upon
    When the checkout confirmation page is accessed
    Then an order should be generated with a unique order ID
    And the customer details in the order should match the session data
    And the shipping and payment details in the order should match the session data

  Scenario: Order confirmation succeeds when customer is not logged in but prices are visible to guests
    Given the customer is not logged in
    And the cart contains products
    And the checkout setting allows guest checkout with prices visible
    And the shipping address has been set with address ID 67890
    And the payment method has been set to cod
    And the checkout terms have been agreed upon
    When the checkout confirmation page is accessed
    Then an order should be generated with a unique order ID
    And the customer details in the order should match the session data
    And the shipping and payment details in the order should match the session data

  Scenario: Order confirmation fails when cart has no products or insufficient stock
    Given the customer is logged in with ID 12345
    And the cart does not contain any products
    Or the cart contains products but one of them is out of stock and checkout is not allowed without stock
    When the checkout confirmation page is accessed
    Then the order should not be generated
    And an error message should be displayed indicating that the cart is empty or stock is insufficient

  Scenario: Order confirmation fails when payment address is required but not provided
    Given the customer is logged in with ID 12345
    And the checkout setting requires a separate payment address
    And the shipping address has been set with address ID 67890
    And the payment method has been set to cod
    But the payment address is not provided
    When the checkout confirmation page is accessed
    Then the order should not be generated
    And an error message should be displayed indicating that a payment address is required

  Scenario: Order confirmation fails when checkout terms are required but not agreed upon
    Given the customer is logged in with ID 12345
    And the checkout setting requires agreement to terms and conditions
    And the shipping address has been set with address ID 67890
    And the payment method has been set to cod
    But the terms and conditions have not been agreed upon
    When the checkout confirmation page is accessed
    Then the order should not be generated
    And an error message should be displayed indicating that terms and conditions must be accepted

  Scenario: Order confirmation generates a new order if no existing order ID is present in session data
    Given the customer is logged in with ID 12345
    And the cart contains products
    And the shipping address has been set with address ID 67890
    And the payment method has been set to cod
    And there is no existing order ID in the session data
    When the checkout confirmation page is accessed
    Then a new order should be generated and assigned an order ID
    And the order details should match the session data

  Scenario: Order confirmation updates an existing order if an order ID is present in session data but has not been processed
    Given the customer is logged in with ID 12345
    And the cart contains products
    And the shipping address has been set with address ID 67890
    And the payment method has been set to cod
    And an existing order ID is present in the session data but the corresponding order status is not processed
    When the checkout confirmation page is accessed
    Then the existing order should be updated with the new order details
    And the order ID should remain the same

  Scenario: Order confirmation does not generate or update an order if an order ID in session data corresponds to a processed order
    Given the customer is logged in with ID 12345
    And the cart contains products
    And the shipping address has been set with address ID 67890
    And the payment method has been set to cod
    And an existing order ID is present in the session data and the corresponding order status is processed
    When the checkout confirmation page is accessed
    Then no new order should be generated or updated

```



# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/success.php
# ==========================================

```gherkin
Feature: Checkout Success Page Functionality

  As a user who has completed a purchase,
  I want to see a confirmation message on the checkout success page,
  So that I can verify my order was processed successfully.

  Background:
    Given I have completed a successful checkout process

  Scenario: Displaying an Order Confirmation Message
    When I navigate to the checkout success page
    Then I should see a message indicating my order has been placed successfully

  Scenario: Showing the Order ID on Success Page
    When I navigate to the checkout success page
    Then I should see the order ID displayed on the page

  Scenario: Providing a Link to View Order Details
    When I navigate to the checkout success page
    Then I should see a link to view my order details

  Scenario: Displaying Customer Name on Success Page
    Given I have completed the checkout process with customer name "John Doe"
    When I navigate to the checkout success page
    Then I should see "John Doe" displayed as the customer name

  Scenario: Providing Links for Further Actions
    When I navigate to the checkout success page
    Then I should see a link to continue shopping
    And I should see a link to view my order history

  Scenario: Ensuring No Cart Items are Displayed
    Given I have completed the checkout process and cleared my cart
    When I navigate to the checkout success page
    Then I should not see any items listed as being in my cart

  Scenario: Handling Guest Checkout Successfully
    Given I have completed a guest checkout process
    When I navigate to the checkout success page
    Then I should see a message indicating that I can check the status of my order by logging into the account with the email address used during checkout

  Scenario: Displaying Payment Method Information
    When I navigate to the checkout success page
    Then I should see the payment method used for the transaction displayed on the page

  Scenario: Displaying Shipping Method Information
    When I navigate to the checkout success page
    Then I should see the shipping method chosen for delivering my order displayed on the page

  Scenario: Handling Special Order Instructions
    Given I have provided special instructions "Please leave at the door" during checkout
    When I navigate to the checkout success page
    Then I should see "Please leave at the door" listed as a special instruction on the page

  Scenario: Displaying Total Amount Paid
    When I navigate to the checkout success page
    Then I should see the total amount paid for my order displayed on the page

  Scenario: Providing Contact Information for Support
    When I navigate to the checkout success page
    Then I should see contact information (email or phone number) for customer support

  Scenario: Displaying Estimated Delivery Date
    When I navigate to the checkout success page
    Then I should see an estimated delivery date displayed on the page

  Scenario: Ensuring Page Title Reflects Checkout Success
    When I navigate to the checkout success page
    Then the page title should be "Checkout Successful" or similar

  Scenario: Testing Accessibility Features on Success Page
    When I navigate to the checkout success page
    Then all links and buttons should be keyboard accessible
    And all text should be readable with a screen reader

  Scenario: Ensuring Compliance with Privacy Policy Links
    When I navigate to the checkout success page
    Then I should see a link to the privacy policy
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/success.php
# ==========================================

```gherkin
Feature: Checkout Success Page Functionality

  Scenario: Successful Order Completion for Logged-in Customer
    Given the user has completed an order and is redirected to the checkout success page
    And the user is logged in
    Then the cart should be cleared
    And the session data related to the order, payment, shipping, comments, agreements, coupons, and rewards should be unset
    And the document title should be set to "Order Success"
    And the breadcrumbs navigation should include links for Home, Basket, Checkout, and Success
    And the success message should direct the customer to their account page, order history, download page, and contact information

  Scenario: Successful Order Completion for Guest Customer
    Given the user has completed an order as a guest and is redirected to the checkout success page
    And the user is not logged in
    Then the cart should be cleared
    And the session data related to the order, payment, shipping, comments, agreements, coupons, and rewards should be unset
    And the document title should be set to "Order Success"
    And the breadcrumbs navigation should include links for Home, Basket, Checkout, and Success
    And the success message should direct the guest customer to contact information

  Scenario: Successful Order Completion with Language Parameter
    Given the user has completed an order and is redirected to the checkout success page in a specific language
    Then the document title should be set to the translated "Order Success" for that language
    And the breadcrumb links should include the language parameter in their URLs
    And the success message should include the language parameter in its URLs

  Scenario: Order Completion with No Previous Order ID in Session
    Given the user is redirected to the checkout success page without an order_id in the session
    Then the cart should not be cleared
    And no session data related to the order, payment, shipping, comments, agreements, coupons, and rewards should be unset
    And the document title should still be set to "Order Success"
    And the breadcrumbs navigation should include links for Home, Basket, Checkout, and Success

  Scenario: User Accessing Checkout Success Page Directly Without Order Completion
    Given the user navigates directly to the checkout success page without completing an order
    Then the cart should not be cleared
    And no session data related to the order, payment, shipping, comments, agreements, coupons, and rewards should be unset
    And the document title should still be set to "Order Success"
    And the breadcrumbs navigation should include links for Home, Basket, Checkout, and Success
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/failure.php
# ==========================================

```gherkin

Feature: Checkout Failure Handling
  As a user who encounters an issue during checkout,
  I want to be informed about the failure,
  So that I can take appropriate action to resolve it.

Scenario: User is directed to the checkout failure page after a failed transaction
  Given the user has attempted to complete a purchase
  And the payment gateway returns a failure response
  When the system redirects to the checkout failure page
  Then the URL should be "/index.php?route=checkout/failure"
  And the page title should contain "Checkout Failure"

Scenario: User sees a generic error message on the failure page
  Given the user is on the checkout failure page
  Then a generic error message should be displayed
  And the message should indicate that the transaction could not be completed

Scenario: User is provided with options to retry or contact support after a failure
  Given the user is on the checkout failure page
  Then there should be a button or link labeled "Retry"
  And there should be a button or link labeled "Contact Support"

Scenario: Retry functionality redirects the user back to the payment method selection page
  Given the user is on the checkout failure page
  When the user clicks on the "Retry" button
  Then the system should redirect to the payment method selection page

Scenario: Contact support option includes a contact form or email link
  Given the user is on the checkout failure page
  When the user clicks on the "Contact Support" button
  Then either a contact form should be displayed on the same page
  Or an email client should open with a pre-filled support email address

Scenario: Checkout failure page preserves order details for further reference
  Given the user has attempted to complete a purchase
  And the payment gateway returns a failure response
  When the system redirects to the checkout failure page
  Then the order details should be preserved and displayed on the failure page
  And the order number should be visible

Scenario: Checkout failure page does not display sensitive payment information
  Given the user is on the checkout failure page
  Then no credit card numbers or other sensitive payment information should be displayed
  And all payment fields should be blank or masked

Scenario: User is informed about potential causes of the transaction failure
  Given the user is on the checkout failure page
  When a specific error code is returned by the payment gateway
  Then a detailed explanation for that error code should be displayed
  And if no specific error code is provided, a generic troubleshooting guide should be shown

Scenario: Checkout failure page logs the transaction details securely
  Given the user has attempted to complete a purchase
  And the payment gateway returns a failure response
  When the system redirects to the checkout failure page
  Then all relevant transaction details should be logged securely for administrative review
  And sensitive data should not be exposed in the log files

Scenario: Checkout failure page is responsive and accessible on various devices
  Given the user is on a mobile device
  When the user navigates to the checkout failure page
  Then the page should display correctly without horizontal scrolling
  And all interactive elements should be easily tappable
  And the text should be readable

Scenario: Checkout failure page includes links to other relevant sections of the site
  Given the user is on the checkout failure page
  When the user scrolls down or navigates through the options
  Then there should be links to the product pages, cart, or home page
  And these links should maintain the user's session data

Scenario: Checkout failure page supports multiple languages if enabled in the system settings
  Given the store supports multiple languages and the user has selected a preferred language
  When the user navigates to the checkout failure page
  Then all text on the page should be displayed in the selected language
  And any error messages or instructions should also be translated

Scenario: Checkout failure page complies with accessibility standards for visually impaired users
  Given the user is using a screen reader and has navigated to the checkout failure page
  When the screen reader processes the content
  Then all text should be properly announced in a logical order
  And interactive elements should be focusable and have descriptive labels

Scenario: Checkout failure page does not allow unauthorized access via direct URL entry
  Given no user is logged in or has completed a checkout process
  When an unauthenticated user directly enters the "/index.php?route=checkout/failure" URL
  Then the system should redirect to the login page or show an appropriate error message

Scenario: Checkout failure page handles edge cases such as missing parameters or invalid session data gracefully
  Given the user is on the checkout failure page
  And some required session data is missing or corrupted
  When the page attempts to load and display information
  Then the system should handle the issue gracefully without crashing
  And a generic error message should be displayed indicating that something went wrong

```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/failure.php
# ==========================================

```gherkin
Feature: Checkout Failure Page Functionality

  Scenario: Verify the title of the checkout failure page
    Given I navigate to the checkout failure page
    Then the page title should be "Checkout Failure"

  Scenario: Verify the breadcrumbs on the checkout failure page
    Given I navigate to the checkout failure page
    Then I should see a breadcrumb with text "Home" linking to "/index.php?route=common/home&language=en-gb"
    And I should see a breadcrumb with text "Basket" linking to "/index.php?route=checkout/cart&language=en-gb"
    And I should see a breadcrumb with text "Checkout" linking to "/index.php?route=checkout/checkout&language=en-gb"
    And I should see a breadcrumb with text "Checkout Failure" linking to "/index.php?route=checkout/failure&language=en-gb"

  Scenario: Verify the failure message on the checkout failure page
    Given I navigate to the checkout failure page
    Then I should see a message that includes a link to the contact page

  Scenario: Verify the continue button functionality on the checkout failure page
    Given I navigate to the checkout failure page
    When I click on the "Continue" button
    Then I should be redirected to the home page at "/index.php?route=common/home&language=en-gb"

  Scenario: Verify that the checkout failure page includes common layout components
    Given I navigate to the checkout failure page
    Then I should see the left column layout
    And I should see the right column layout
    And I should see the content top layout
    And I should see the content bottom layout
    And I should see the footer layout
    And I should see the header layout

  Scenario: Verify that the checkout failure page uses the success view template
    Given I navigate to the checkout failure page
    Then the page should render using the "common/success" view template with the provided data
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/shipping_address.php
# ==========================================

```gherkin
Feature: Shipping Address Management in Checkout Process

  Background:
    Given I am logged into my Opencart account
    And I have navigated to the checkout process
    And I am on the shipping address step

  Scenario: Customer selects an existing shipping address from their address book
    Given there are multiple addresses available in my address book
    When I select an existing address from the list
    Then the selected address should be populated in the shipping address form fields
    And the "Use this Address" button should be enabled

  Scenario: Customer enters a new shipping address
    Given no existing addresses match my current delivery location
    When I fill out all required fields with a new address
    Then the "Use this Address" button should be enabled
    And the entered information should be correctly displayed in the form fields

  Scenario: Customer fails to fill in a required field when entering a new shipping address
    Given I am on the shipping address page
    When I leave a required field empty and attempt to proceed
    Then an error message should be displayed indicating which field is missing

  Scenario: Customer modifies an existing shipping address from the checkout process
    Given I have selected an existing shipping address from my address book
    When I modify one or more fields of the pre-filled form
    And I click the "Use this Address" button
    Then the updated address should be confirmed as the shipping address

  Scenario: Customer cancels modification of an existing shipping address and retains the original
    Given I have selected an existing shipping address from my address book
    When I modify one or more fields of the pre-filled form
    And I click the "Cancel" button
    Then the original address should remain as the shipping address without any changes

  Scenario: Customer confirms a shipping address to proceed to the next step
    Given I have selected or entered a valid shipping address
    When I click the "Use this Address" button
    Then I should be redirected to the shipping method selection page
    And the chosen shipping address should be displayed on the confirmation screen

  Scenario: Customer navigates back to the cart from the shipping address step
    Given I am on the shipping address page
    When I click the "Back" button
    Then I should be redirected to the shopping cart page
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/checkout/shipping_address.php
# ==========================================

```gherkin
Feature: Shipping Address Management in OpenCart

  Scenario: Display shipping address form for logged-in customer with existing addresses
    Given I am a logged-in customer with multiple saved addresses
    When I navigate to the shipping address page
    Then I should see a list of my saved addresses
    And I should not see any error messages

  Scenario: Display shipping address form for logged-in customer without any addresses
    Given I am a logged-in customer with no saved addresses
    When I navigate to the shipping address page
    Then I should not see any saved addresses listed
    And I should see fields for entering new shipping information

  Scenario: Save new shipping address successfully
    Given I am a logged-in customer
    When I fill out all required fields on the shipping address form with valid data
    And I submit the form
    Then the system should save the new shipping address
    And I should receive a success message indicating the address was added

  Scenario: Save new shipping address fails due to missing required field
    Given I am a logged-in customer
    When I fill out all required fields on the shipping address form except for "First Name"
    And I submit the form
    Then the system should not save the new shipping address
    And I should see an error message indicating that "First Name" is required

  Scenario: Save new shipping address fails due to invalid data in a field
    Given I am a logged-in customer
    When I fill out all required fields on the shipping address form with invalid data for "Postcode"
    And I submit the form
    Then the system should not save the new shipping address
    And I should see an error message indicating that "Postcode" is invalid

  Scenario: Select existing shipping address successfully
    Given I am a logged-in customer with multiple saved addresses
    When I select one of my saved addresses from the list
    And I confirm my selection
    Then the system should update the session data to use the selected shipping address
    And I should receive a success message indicating the address was set

  Scenario: Select non-existent shipping address fails
    Given I am a logged-in customer
    When I attempt to select an address ID that does not exist in my list of saved addresses
    Then the system should not update the session data with the invalid address ID
    And I should receive an error message indicating that the address could not be found

  Scenario: Display shipping address form for guest customer redirects to login page
    Given I am a guest user (not logged in)
    When I navigate to the shipping address page
    Then I should be redirected to the account login page
    And I should see an error message indicating that login is required

  Scenario: Save new shipping address as default when no default exists
    Given I am a logged-in customer with no existing default address
    When I fill out all required fields on the shipping address form with valid data
    And I submit the form without selecting any existing addresses
    Then the system should save the new shipping address and set it as my default address

  Scenario: Redirect to cart page if there are no products in the cart
    Given I am a logged-in customer with multiple saved addresses
    When I clear all products from my shopping cart
    And I navigate to the shipping address page
    Then I should be redirected to the cart page
    And I should see an error message indicating that the cart is empty

  Scenario: Redirect to cart page if there are insufficient stock items in the cart
    Given I am a logged-in customer with multiple saved addresses
    When my shopping cart contains products with insufficient stock
    And I navigate to the shipping address page
    Then I should be redirected to the cart page
    And I should see an error message indicating that there is insufficient stock

  Scenario: Redirect to cart page if the order does not meet the minimum requirements
    Given I am a logged-in customer with multiple saved addresses
    When my shopping cart contains products that do not meet the minimum order requirement
    And I navigate to the shipping address page
    Then I should be redirected to the cart page
    And I should see an error message indicating that the order does not meet the minimum requirements

  Scenario: Clear payment and shipping methods when a new shipping address is selected
    Given I am a logged-in customer with multiple saved addresses and previously selected payment and shipping methods
    When I select a different shipping address from the list
    And I confirm my selection
    Then the system should clear all previously set payment and shipping methods from the session data
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/maintenance.php
# ==========================================

```gherkin

Feature: Maintenance Mode Functionality
  As an administrator,
  I want to ensure that maintenance mode works as expected,
  So that users are informed when the site is under maintenance.

Scenario Outline: Admin should be able to access the store during maintenance mode
  Given the store is in maintenance mode
  And I am logged in as an admin user with username "<admin_username>" and password "<admin_password>"
  When I navigate to the homepage
  Then I should be able to view the homepage content

  Examples:
    | admin_username | admin_password |
    | admin          | admin123       |

Scenario: Regular users should see a maintenance message when trying to access the store
  Given the store is in maintenance mode
  And I am not logged in as an admin user
  When I navigate to the homepage
  Then I should be redirected to the maintenance page
  And I should see a maintenance message indicating that the site is down for maintenance

Scenario: Regular users should receive a custom maintenance message when available
  Given the store is in maintenance mode with a custom message "Our website is currently undergoing maintenance. We will be back shortly."
  And I am not logged in as an admin user
  When I navigate to the homepage
  Then I should see the custom maintenance message "Our website is currently undergoing maintenance. We will be back shortly."

Scenario: Maintenance mode should handle SEO URLs correctly
  Given the store is in maintenance mode
  And SEO URLs are enabled
  And I am not logged in as an admin user
  When I navigate to a product page using its SEO URL
  Then I should be redirected to the maintenance page

Scenario: Regular users should be able to access static resources like images and CSS during maintenance mode
  Given the store is in maintenance mode
  And I am not logged in as an admin user
  When I request an image from the server
  Then the image should load successfully without any errors

Scenario: Regular users should receive a 503 HTTP status code when accessing the site during maintenance mode
  Given the store is in maintenance mode
  And I am not logged in as an admin user
  When I make a request to the homepage
  Then the response status code should be 503

Scenario: Maintenance mode should redirect users to the login page if they try to access the admin panel while the site is down
  Given the store is in maintenance mode
  And I am not logged in as an admin user
  When I navigate to the admin login page
  Then I should be redirected to the maintenance page

Scenario: Admin users should be able to log in during maintenance mode without being redirected
  Given the store is in maintenance mode
  And I am on the admin login page
  When I enter valid admin credentials and submit the form
  Then I should be logged in successfully and directed to the dashboard

```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/maintenance.php
# ==========================================

```gherkin
Feature: Maintenance Mode Functionality

  Scenario: Verify page title is set correctly in maintenance mode
    Given the system is in maintenance mode
    When the maintenance controller is accessed
    Then the document title should be "Maintenance"

  Scenario: Verify HTTP header for HTTP/1.1 protocol
    Given the server protocol is HTTP/1.1
    And the maintenance controller is accessed
    Then the response should include a "HTTP/1.1 503 Service Unavailable" header

  Scenario: Verify HTTP header for HTTP/1.0 protocol
    Given the server protocol is HTTP/1.0
    And the maintenance controller is accessed
    Then the response should include a "HTTP/1.0 503 Service Unavailable" header

  Scenario: Verify Retry-After header is set correctly
    Given the maintenance controller is accessed
    Then the response should include a "Retry-After: 3600" header

  Scenario: Verify breadcrumbs are set correctly on the maintenance page
    Given the maintenance controller is accessed
    Then the breadcrumbs array should contain one item with text "Maintenance"
    And the href of the breadcrumb item should point to 'common/maintenance' with language parameter set to the current configuration language

  Scenario: Verify message displayed in maintenance mode
    Given the maintenance controller is accessed
    Then the message displayed on the page should be the localized string for 'text_message'

  Scenario: Verify header and footer are included in the output
    Given the maintenance controller is accessed
    When the response is generated
    Then the response should include the output of the 'common/header' controller
    And the response should include the output of the 'common/footer' controller

  Scenario: Verify correct view file is loaded for maintenance page
    Given the maintenance controller is accessed
    When the response is generated
    Then the system should load and render the 'common/maintenance' view file with the provided data
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/cart.php
# ==========================================

```gherkin

Feature: Cart Functionality Testing
  As a user,
  I want to interact with the cart in OpenCart,
  So that I can manage my shopping items effectively.

Scenario: User views an empty cart
  Given the user navigates to the cart page
  When the cart is empty
  Then the message "Your shopping cart is empty!" should be displayed

Scenario: User adds a product to the cart from the product page
  Given the user is on a product details page for a valid product
  And the product quantity is set to 1
  When the user clicks on the "Add to Cart" button
  Then the success message "Success: You have added [Product Name] to your shopping cart!" should be displayed
  And the cart icon should show 1 item

Scenario: User updates the quantity of a product in the cart
  Given the user has added a product to their cart with a quantity of 1
  When the user changes the quantity to 2 and clicks on the update button
  Then the success message "Success: You have modified [Product Name] quantity!" should be displayed
  And the item's total price in the cart should reflect the updated quantity

Scenario: User removes a product from the cart
  Given the user has added a product to their cart
  When the user clicks on the remove button next to the product
  Then the success message "Success: You have modified your shopping cart!" should be displayed
  And the product should no longer appear in the cart

Scenario: User attempts to add an out-of-stock product to the cart
  Given the user is on a product details page for an out-of-stock product
  When the user clicks on the "Add to Cart" button
  Then the warning message "Warning: [Product Name] is not available in the desired quantity or not in stock!" should be displayed

Scenario: User views the cart summary with multiple products
  Given the user has added multiple products to their cart
  When the user navigates to the cart page
  Then the cart should display a list of all added products with individual quantities and prices
  And the total price at the bottom should reflect the sum of all items

Scenario: User checks out from the cart page
  Given the user has one or more products in their cart
  When the user clicks on the "Checkout" button
  Then the user should be redirected to the checkout process starting with the shipping address step

Scenario: User clears the entire cart
  Given the user has multiple products in their cart
  When the user clicks on the "Clear Cart" button or equivalent functionality
  Then all items should be removed from the cart
  And the message "Your shopping cart is empty!" should be displayed

```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/cart.php
# ==========================================

```gherkin
Feature: Cart Functionality Testing

  Background:
    Given I have accessed the OpenCart application
    And I am logged in as a customer
    And products are added to the cart

  Scenario: Displaying Cart Summary for Logged-in User
    When I visit the cart page
    Then I should see the total number of items in the cart
    And I should see the total price of the items in the cart
    And I should see a list of products with their thumbnails, prices, and totals

  Scenario: Displaying Cart Summary for Guest User with Customer Price Setting Enabled
    Given I am not logged in as a customer
    And the customer price setting is enabled
    When I visit the cart page
    Then I should see the total number of items in the cart
    And I should see the total price of the items in the cart
    And I should see a list of products with their thumbnails, prices, and totals

  Scenario: Displaying Cart Summary for Guest User with Customer Price Setting Disabled
    Given I am not logged in as a customer
    And the customer price setting is disabled
    When I visit the cart page
    Then I should see the total number of items in the cart
    But I should not see the prices or totals of the products

  Scenario: Displaying Subscription Details for Subscribed Products
    Given there are subscribed products in the cart
    When I visit the cart page
    Then I should see subscription details for each subscribed product including duration and frequency

  Scenario: Removing a Product from the Cart
    Given there is at least one product in the cart
    When I remove a product from the cart using its key
    Then the product should be removed from the cart
    And I should receive a success message indicating the product was removed

  Scenario: Attempting to Remove a Non-existent Product from the Cart
    Given there are no products in the cart
    When I attempt to remove a product using an invalid key
    Then I should receive an error message indicating the product could not be found

  Scenario: Accessing Cart Info via AJAX Request
    Given there is at least one product in the cart
    When I make an AJAX request for cart info
    Then I should receive the same information as displayed on the cart page

  Scenario: Displaying Currency Symbol in Prices and Totals
    Given the currency symbol is set to USD
    When I visit the cart page
    Then all prices and totals should display with the USD symbol

  Scenario: Handling File Options for Products
    Given a product in the cart has a file option
    When I visit the cart page
    Then the file option value should be displayed as the file name, truncated if necessary
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/pagination.php
# ==========================================

```gherkin
Feature: Pagination Controller Functionality

  Scenario: Verify pagination links are generated correctly for a given number of pages
    Given the total number of items is 100
    And the limit per page is set to 25
    When the pagination controller generates the links
    Then the total number of pages should be 4
    And the pagination links should include "Page 1", "Page 2", "Page 3", and "Page 4"
    And the current page should be highlighted

  Scenario: Verify pagination links are generated correctly for a single page of items
    Given the total number of items is 10
    And the limit per page is set to 25
    When the pagination controller generates the links
    Then the total number of pages should be 1
    And the pagination links should not include any page numbers
    And no pagination links should be displayed

  Scenario: Verify pagination links are generated correctly for a large number of pages
    Given the total number of items is 2000
    And the limit per page is set to 50
    When the pagination controller generates the links
    Then the total number of pages should be 40
    And the pagination links should include "Page 1", "...", "Page 38", "Page 39", and "Page 40"
    And the current page should be highlighted

  Scenario: Verify pagination links are generated correctly when on the first page
    Given the total number of items is 250
    And the limit per page is set to 50
    When the pagination controller generates the links for page 1
    Then the pagination links should include "Page 1", "Page 2", "Page 3", and "Next"
    And the previous link should not be displayed

  Scenario: Verify pagination links are generated correctly when on the last page
    Given the total number of items is 250
    And the limit per page is set to 50
    When the pagination controller generates the links for page 5
    Then the pagination links should include "Previous", "Page 3", "Page 4", and "Page 5"
    And the next link should not be displayed

  Scenario: Verify pagination links are generated correctly when on a middle page
    Given the total number of items is 250
    And the limit per page is set to 50
    When the pagination controller generates the links for page 3
    Then the pagination links should include "Previous", "Page 2", "Page 3", "Page 4", and "Next"
    And the current page should be highlighted

  Scenario: Verify URL parameters are correctly appended to pagination links
    Given the total number of items is 150
    And the limit per page is set to 50
    When the pagination controller generates the links with existing query parameter "?sort=name"
    Then the pagination link for "Page 2" should be "/path/to/page?sort=name&page=2"

  Scenario: Verify URL parameters are correctly appended when no existing query parameters are present
    Given the total number of items is 150
    And the limit per page is set to 50
    When the pagination controller generates the links without any existing query parameters
    Then the pagination link for "Page 2" should be "/path/to/page?page=2"
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/pagination.php
# ==========================================

```gherkin
Feature: Pagination Controller Testing

  Scenario: Display no pagination when total items are zero
    Given the pagination setting is initialized with total as 0, page as 1, limit as 10, and url as "/product?page={page}"
    When the index method of Pagination class is called
    Then the returned string should be an empty string

  Scenario: Display no pagination when there is only one page
    Given the pagination setting is initialized with total as 5, page as 1, limit as 10, and url as "/product?page={page}"
    When the index method of Pagination class is called
    Then the returned string should be an empty string

  Scenario: Display correct links for a single page when total items are less than limit
    Given the pagination setting is initialized with total as 5, page as 1, limit as 10, and url as "/product?page={page}"
    When the index method of Pagination class is called
    Then the returned string should be an empty string

  Scenario: Display correct first, previous, next, last links for multiple pages
    Given the pagination setting is initialized with total as 50, page as 3, limit as 10, and url as "/product?page={page}"
    When the index method of Pagination class is called
    Then the returned data should contain:
      | key   | value                |
      | first | /product?page=0      |
      | prev  | /product?page=2      |
      | next  | /product?page=4      |
      | last  | /product?page=4      |

  Scenario: Display correct links when on the first page
    Given the pagination setting is initialized with total as 50, page as 1, limit as 10, and url as "/product?page={page}"
    When the index method of Pagination class is called
    Then the returned data should contain:
      | key   | value                |
      | first |                      |
      | prev  |                      |
      | next  | /product?page=2      |
      | last  | /product?page=4      |

  Scenario: Display correct links when on the last page
    Given the pagination setting is initialized with total as 50, page as 5, limit as 10, and url as "/product?page={page}"
    When the index method of Pagination class is called
    Then the returned data should contain:
      | key   | value                |
      | first | /product?page=0      |
      | prev  | /product?page=3      |
      | next  |                      |
      | last  |                      |

  Scenario: Display correct set of links in the middle of pagination
    Given the pagination setting is initialized with total as 100, page as 5, limit as 10, and url as "/product?page={page}"
    When the index method of Pagination class is called
    Then the returned data should contain links array with pages:
      | page |
      | 2    |
      | 3    |
      | 4    |
      | 5    |
      | 6    |
      | 7    |

  Scenario: Display correct set of links when at the start of pagination
    Given the pagination setting is initialized with total as 100, page as 2, limit as 10, and url as "/product?page={page}"
    When the index method of Pagination class is called
    Then the returned data should contain links array with pages:
      | page |
      | 1    |
      | 2    |
      | 3    |
      | 4    |
      | 5    |
      | 6    |

  Scenario: Display correct set of links when at the end of pagination
    Given the pagination setting is initialized with total as 100, page as 9, limit as 10, and url as "/product?page={page}"
    When the index method of Pagination class is called
    Then the returned data should contain links array with pages:
      | page |
      | 4    |
      | 5    |
      | 6    |
      | 7    |
      | 8    |
      | 9    |

  Scenario: Display correct set of links when total items are less than num_links
    Given the pagination setting is initialized with total as 30, page as 2, limit as 10, and url as "/product?page={page}"
    When the index method of Pagination class is called
    Then the returned data should contain links array with pages:
      | page |
      | 1    |
      | 2    |
      | 3    |

  Scenario: Display correct set of links when total items are exactly a multiple of num_links
    Given the pagination setting is initialized with total as 80, page as 5, limit as 10, and url as "/product?page={page}"
    When the index method of Pagination class is called
    Then the returned data should contain links array with pages:
      | page |
      | 2    |
      | 3    |
      | 4    |
      | 5    |
      | 6    |
      | 7    |

  Scenario: Handle missing or invalid input values gracefully
    Given the pagination setting is initialized with total as null, page as -1, limit as 0, and url as "/product?page={page}"
    When the index method of Pagination class is called
    Then the returned string should be an empty string
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/cookie.php
# ==========================================

```gherkin
Feature: Cookie Management Functionality in OpenCart

  Background:
    Given I am logged into the OpenCart admin panel
    And I have navigated to the site where the updated cookie.php file is deployed

  Scenario: Display of Cookie Consent Banner on First Visit
    Given a user visits the website for the first time
    When the homepage loads
    Then a cookie consent banner should be displayed
    And the banner should contain an "Accept" button and a "Learn More" link

  Scenario: Accepting Cookies via the Consent Banner
    Given a user sees the cookie consent banner on their first visit
    When they click on the "Accept" button
    Then the cookie consent banner should disappear
    And a cookie with the acceptance status should be set in the user's browser

  Scenario: Display of Cookie Policy Page from Consent Banner
    Given a user sees the cookie consent banner on their first visit
    When they click on the "Learn More" link
    Then they should be redirected to the cookie policy page
    And the cookie consent banner should remain visible until an action is taken

  Scenario: Automatic Display of Cookie Consent Banner Based on Browser Cookie Absence
    Given a user has cleared their browser cookies
    When they visit the website
    Then the cookie consent banner should be displayed again

  Scenario: No Display of Cookie Consent Banner for Returning Visitors with Accepted Cookies
    Given a user has previously accepted cookies and the acceptance status is stored in their browser cookies
    When they revisit the website
    Then the cookie consent banner should not be displayed

  Scenario: Cookie Acceptance Persistence Across Different Pages
    Given a user has accepted cookies on the homepage
    When they navigate to different pages within the site
    Then the cookie consent banner should not reappear on any subsequent page visits

  Scenario: Display of Cookie Consent Banner in Multiple Languages
    Given the website supports multiple languages
    And a user selects a language other than the default
    When they visit the website for the first time
    Then the cookie consent banner should be displayed in the selected language
```

These Gherkin scenarios are designed to thoroughly test the updated logic in the `cookie.php` file, ensuring that all functionalities related to cookie management and user consent are functioning as expected.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/cookie.php
# ==========================================

```gherkin
Feature: Cookie Policy Management
  As a user visiting an OpenCart store,
  I want to be informed about cookie usage,
  So that I can make an informed decision about accepting or declining cookies.

Scenario: Display Cookie Information When Not Accepted
  Given the configuration setting 'config_cookie_id' is set to a valid information ID
  And the policy cookie has not been set
  When the cookie controller's index method is called
  Then the system should load the language file for common/cookie
  And the system should fetch the information related to the cookie policy using the config_cookie_id
  And the system should prepare data with a formatted text including the link to the full cookie policy page
  And the system should prepare data with URLs for agreeing and disagreeing with the cookie policy
  And the system should return the view 'common/cookie' populated with the prepared data

Scenario: Do Not Display Cookie Information When Already Accepted
  Given the configuration setting 'config_cookie_id' is set to a valid information ID
  And the policy cookie has been set to agree (1)
  When the cookie controller's index method is called
  Then the system should return an empty string

Scenario: Do Not Display Cookie Information When Configuration Setting Is Invalid
  Given the configuration setting 'config_cookie_id' is not set or invalid
  And the policy cookie has not been set
  When the cookie controller's index method is called
  Then the system should return an empty string

Scenario: Accept Cookie Policy and Set Cookie
  Given the configuration setting 'config_cookie_id' is set to a valid information ID
  And the policy cookie has not been set
  When the cookie controller's confirm method is called with agree parameter as 1
  Then the system should load the language file for common/cookie
  And the system should set a cookie named 'policy' with value 1 that expires in one year and follows secure settings
  And the system should return a JSON response with a success message

Scenario: Decline Cookie Policy and Set Cookie
  Given the configuration setting 'config_cookie_id' is set to a valid information ID
  And the policy cookie has not been set
  When the cookie controller's confirm method is called without agree parameter (defaults to 0)
  Then the system should load the language file for common/cookie
  And the system should set a cookie named 'policy' with value 0 that expires in one year and follows secure settings
  And the system should return a JSON response with a success message

Scenario: Do Not Set Cookie When Already Accepted or Declined
  Given the configuration setting 'config_cookie_id' is set to a valid information ID
  And the policy cookie has already been set (either agree or disagree)
  When the cookie controller's confirm method is called
  Then the system should not set any new cookies
  And the system should return an empty JSON response

Scenario: Do Not Set Cookie When Configuration Setting Is Invalid
  Given the configuration setting 'config_cookie_id' is not set or invalid
  And the policy cookie has not been set
  When the cookie controller's confirm method is called with agree parameter as 1
  Then the system should not set any new cookies
  And the system should return an empty JSON response
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/home.php
# ==========================================

```gherkin
Feature: Home Page Functionality Testing

  Background:
    Given I am on the Opencart homepage

  Scenario: Verify that the home page displays the correct meta title, description, and keywords
    Then the home page should have a meta title of "Your Store"
    And the home page should have a meta description containing "The best place to shop for electronics"
    And the home page should have meta keywords including "electronics", "shop", "online"

  Scenario: Verify that the home page displays featured products
    Given there are featured products configured in the backend
    Then the home page should display a section titled "Featured"
    And the featured products should be listed under this section

  Scenario: Verify that clicking on a featured product redirects to its product detail page
    When I click on one of the featured products
    Then I should be redirected to the product detail page for that product

  Scenario: Verify that the home page displays latest products
    Given there are latest products configured in the backend
    Then the home page should display a section titled "Latest"
    And the latest products should be listed under this section

  Scenario: Verify that clicking on a latest product redirects to its product detail page
    When I click on one of the latest products
    Then I should be redirected to the product detail page for that product

  Scenario: Verify that the home page displays best selling products
    Given there are best selling products configured in the backend
    Then the home page should display a section titled "Best Sellers"
    And the best selling products should be listed under this section

  Scenario: Verify that clicking on a best selling product redirects to its product detail page
    When I click on one of the best selling products
    Then I should be redirected to the product detail page for that product

  Scenario: Verify that the home page displays special offer products
    Given there are special offer products configured in the backend
    Then the home page should display a section titled "Special Offers"
    And the special offer products should be listed under this section

  Scenario: Verify that clicking on a special offer product redirects to its product detail page
    When I click on one of the special offer products
    Then I should be redirected to the product detail page for that product

  Scenario: Verify that the home page displays banner images
    Given there are banner images configured in the backend
    Then the home page should display a slider with banner images

  Scenario: Verify that clicking on a banner image redirects to the correct URL
    When I click on one of the banner images
    Then I should be redirected to the URL associated with that banner image

  Scenario: Verify that the home page displays categories in the left sidebar
    Given there are categories configured in the backend
    Then the home page should display a section titled "Categories" in the left sidebar
    And the main categories should be listed under this section

  Scenario: Verify that clicking on a category in the left sidebar redirects to its category page
    When I click on one of the categories in the left sidebar
    Then I should be redirected to the category page for that product category
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/home.php
# ==========================================

```gherkin
Feature: Home Page Functionality Testing
  As a user,
  I want to ensure that the home page displays the correct meta information based on the selected language,
  So that the SEO settings are properly reflected on the homepage.

  Background:
    Given the OpenCart application is running and accessible
    And the 'config_description' configuration contains meta details for multiple languages

  Scenario: Home Page Loads with Correct Meta Title for Default Language
    Given I navigate to the home page of the OpenCart store
    When the default language is set to English (language_id = 1)
    Then the browser's title should be "English Meta Title"
    And the meta description should be "English Meta Description"
    And the meta keywords should be "English Meta Keywords"

  Scenario: Home Page Loads with Correct Meta Title for Non-Default Language
    Given I navigate to the home page of the OpenCart store
    When a non-default language is set to Spanish (language_id = 2)
    Then the browser's title should be "Spanish Meta Title"
    And the meta description should be "Spanish Meta Description"
    And the meta keywords should be "Spanish Meta Keywords"

  Scenario: Home Page Loads with Default Meta Information if Language ID Missing
    Given I navigate to the home page of the OpenCart store
    When the configuration does not contain a description for the current language_id (language_id = 3)
    Then the browser's title should be an empty string
    And the meta description should be an empty string
    And the meta keywords should be an empty string

  Scenario: Home Page Loads with Header and Footer Controllers
    Given I navigate to the home page of the OpenCart store
    When the homepage loads
    Then the header controller should be loaded and displayed on the page
    And the footer controller should be loaded and displayed on the page
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/search.php
# ==========================================

```gherkin
Feature: Search Functionality in OpenCart

  Background:
    Given I am on the homepage of the OpenCart store

  Scenario: Searching for an existing product by name
    When I enter "iPhone" into the search bar
    And I click the search button
    Then I should be redirected to the search results page
    And the search results should include products with "iPhone" in their names

  Scenario: Searching for a non-existing product
    When I enter "NonExistentProduct123" into the search bar
    And I click the search button
    Then I should be redirected to the search results page
    And the search results page should display a message indicating no products were found

  Scenario: Searching with special characters in the query
    When I enter "@#%&*" into the search bar
    And I click the search button
    Then I should be redirected to the search results page
    And the search results page should display a message indicating no products were found

  Scenario: Searching for a product by part of its name
    When I enter "Galax" into the search bar
    And I click the search button
    Then I should be redirected to the search results page
    And the search results should include products with names containing "Galax"

  Scenario: Searching for a product using exact match option if available (assuming feature exists)
    When I enter "Samsung Galaxy S21" into the search bar
    And I select the exact match option
    And I click the search button
    Then I should be redirected to the search results page
    And the search results should include only products that exactly match "Samsung Galaxy S21"

  Scenario: Searching for a product with case insensitivity
    When I enter "samsung galaxy s21" into the search bar in lowercase
    And I click the search button
    Then I should be redirected to the search results page
    And the search results should include products named "Samsung Galaxy S21"

  Scenario: Searching for a product with multiple keywords
    When I enter "Samsung Galaxy S21 Blue" into the search bar
    And I click the search button
    Then I should be redirected to the search results page
    And the search results should include products containing all keywords "Samsung", "Galaxy", "S21", and "Blue"

  Scenario: Searching for a product with diacritical marks in the query (assuming feature exists)
    When I enter "café" into the search bar
    And I click the search button
    Then I should be redirected to the search results page
    And the search results should include products named "Café"

  Scenario: Searching for a product with accented characters in the query (assuming feature exists)
    When I enter "café" into the search bar using accented characters
    And I click the search button
    Then I should be redirected to the search results page
    And the search results should include products named "Cafe"

  Scenario: Searching for a product with special characters in the product name (assuming feature exists)
    When I enter "&" into the search bar
    And I click the search button
    Then I should be redirected to the search results page
    And the search results should include products that have "&" in their names

  Scenario: Searching for a product with spaces at the beginning and end of the query
    When I enter "   iPhone   " into the search bar with leading and trailing spaces
    And I click the search button
    Then I should be redirected to the search results page
    And the search results should include products named "iPhone"

  Scenario: Searching for a product while being logged in as a customer
    Given I am logged in as a registered customer
    When I enter "Samsung Galaxy S21" into the search bar
    And I click the search button
    Then I should be redirected to the search results page
    And the search results should include products named "Samsung Galaxy S21"
```

This Gherkin feature file provides detailed scenarios for testing various aspects of the updated `search.php` functionality in OpenCart. It covers common use cases, edge cases, and potential special conditions that might be relevant to the search functionality provided by this controller.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/search.php
# ==========================================

```gherkin
Feature: Search Functionality in OpenCart

  Scenario: Displaying the search form without any search query
    Given I am on a page that includes the common search component
    When the search controller's index method is called without a 'search' parameter
    Then the search form should be displayed with an empty input field
    And the action URL for the form submission should point to the search redirect method

  Scenario: Displaying the search form with a pre-filled search query
    Given I am on a page that includes the common search component
    When the search controller's index method is called with a 'search' parameter set to 'laptop'
    Then the search form should be displayed with the input field containing 'laptop'
    And the action URL for the form submission should point to the search redirect method

  Scenario: Redirecting after submitting an empty search query
    Given I am on the page with the common search component
    When I submit the search form without entering any text
    Then I should be redirected to the product search results page with no search parameter

  Scenario: Redirecting after submitting a non-empty search query
    Given I am on the page with the common search component
    When I enter 'laptop' into the search field and submit the form
    Then I should be redirected to the product search results page with the search parameter set to 'laptop'

  Scenario: Handling special characters in the search query
    Given I am on the page with the common search component
    When I enter "lapt&op" into the search field and submit the form
    Then I should be redirected to the product search results page with the search parameter set to 'lapt%26op'

  Scenario: Redirect URL includes the current language configuration
    Given I am on the page with the common search component in English (language code 'en')
    When I enter 'laptop' into the search field and submit the form
    Then I should be redirected to a URL that includes 'language=en'

  Scenario: Redirect URL includes the current language configuration for another language
    Given I am on the page with the common search component in German (language code 'de')
    When I enter 'laptop' into the search field and submit the form
    Then I should be redirected to a URL that includes 'language=de'
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/menu.php
# ==========================================

```gherkin
Feature: Common Menu Controller Functionalities

  Scenario: Verify Main Menu Items Are Displayed Correctly
    Given I am on the homepage of the Opencart store
    Then I should see the main menu items displayed in the header
    And the main menu items should include "Home", "Specials", "Account", and "Checkout"

  Scenario: Verify Dropdown Submenu Displays On Hover
    Given I am on the homepage of the Opencart store
    When I hover over the "Components" menu item
    Then I should see a dropdown submenu with subcategories such as "Mice and Trackballs", "Monitors", etc.

  Scenario: Verify Menu Item Links Are Correct
    Given I am on the homepage of the Opencart store
    When I click on the "Specials" menu item
    Then I should be redirected to the Special Products page

  Scenario: Verify Mobile Menu Button Displays On Small Screens
    Given I resize my browser window to a width less than 768 pixels
    Then I should see the mobile menu button displayed in the header

  Scenario: Verify Mobile Menu Toggles When Clicked
    Given I am on the homepage of the Opencart store with a screen width less than 768 pixels
    And the mobile menu is initially closed
    When I click the mobile menu button
    Then the mobile menu should be displayed
    When I click the mobile menu button again
    Then the mobile menu should be hidden

  Scenario: Verify Account Menu Items Are Displayed For Guest Users
    Given I am on the homepage of the Opencart store as a guest user
    And I hover over the "Account" menu item
    Then I should see submenu items such as "Register", "Login", and "Wishlist"

  Scenario: Verify Account Menu Items Change After User Logs In
    Given I am on the homepage of the Opencart store as a registered user
    When I log in with valid credentials
    And I hover over the "Account" menu item
    Then I should see submenu items such as "Edit Account", "Order History", and "Logout"

  Scenario: Verify Currency Switcher Functionality In Menu
    Given I am on the homepage of the Opencart store
    When I click on the currency symbol in the menu
    Then I should see a dropdown with available currencies
    When I select the "USD" currency from the dropdown
    Then all product prices on the page should be displayed in USD

  Scenario: Verify Language Switcher Functionality In Menu
    Given I am on the homepage of the Opencart store
    When I click on the language icon in the menu
    Then I should see a dropdown with available languages
    When I select the "German" language from the dropdown
    Then all text content on the page should be displayed in German

  Scenario: Verify Search Functionality From Menu
    Given I am on the homepage of the Opencart store
    When I type "laptop" into the search bar in the menu and press enter
    Then I should be redirected to the search results page with products related to "laptop"
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/menu.php
# ==========================================

```gherkin
Feature: Menu Controller Functionality Testing

  Scenario Outline: Displaying Categories and Subcategories in the Menu
    Given the system is configured to display product counts <config_product_count>
    And there are categories and subcategories available in the catalog
    When the menu index function is called
    Then the menu should contain a category named "<category_name>"
    And the category "<category_name>" should have a subcategory named "<subcategory_name>"
    And the subcategory "<subcategory_name>" should link to "<expected_subcategory_link>"
    And if product counts are enabled, the subcategory name should include the product count "<product_count>"

    Examples:
      | config_product_count | category_name  | subcategory_name | expected_subcategory_link                                      | product_count |
      | true                 | Electronics  | Laptops          | /index.php?route=product/category&language=en-gb&path=1_5      | (3)           |
      | false                | Fashion      | Men's Clothing   | /index.php?route=product/category&language=en-gb&path=2_6      |               |

  Scenario: Displaying Categories with No Subcategories
    Given there are categories available in the catalog but no subcategories
    When the menu index function is called
    Then the menu should contain a category named "<category_name>"
    And the category "<category_name>" should not have any subcategories

    Examples:
      | category_name |
      | Accessories   |

  Scenario: Handling No Categories Available
    Given there are no categories available in the catalog
    When the menu index function is called
    Then the menu should not contain any categories

  Scenario: Correct URL Generation for Categories and Subcategories
    Given there are categories and subcategories available in the catalog
    And the system configuration language is set to "<config_language>"
    When the menu index function is called
    Then the category link for "<category_name>" should be "<expected_category_link>"
    And the subcategory link for "<subcategory_name>" under "<category_name>" should be "<expected_subcategory_link>"

    Examples:
      | config_language | category_name  | expected_category_link                                     | subcategory_name | expected_subcategory_link                                      |
      | en-gb           | Electronics  | /index.php?route=product/category&language=en-gb&path=1      | Laptops          | /index.php?route=product/category&language=en-gb&path=1_5      |
      | es-es           | Moda         | /index.php?route=product/category&language=es-es&path=2      | Ropa Hombre      | /index.php?route=product/category&language=es-es&path=2_6      |

  Scenario: Displaying Categories with Subcategories When Product Count is Enabled
    Given the system is configured to display product counts
    And there are categories and subcategories available in the catalog
    And each subcategory has products associated with it
    When the menu index function is called
    Then the menu should contain a category named "<category_name>"
    And the category "<category_name>" should have a subcategory named "<subcategory_name> (<product_count>)"
    And the subcategory name should include the product count

    Examples:
      | category_name  | subcategory_name | product_count |
      | Electronics  | Laptops          | (3)           |
      | Fashion      | Men's Clothing   | (5)           |

  Scenario: Displaying Categories with Subcategories When Product Count is Disabled
    Given the system is configured not to display product counts
    And there are categories and subcategories available in the catalog
    When the menu index function is called
    Then the menu should contain a category named "<category_name>"
    And the category "<category_name>" should have a subcategory named "<subcategory_name>"
    And the subcategory name should not include any product count

    Examples:
      | category_name  | subcategory_name |
      | Electronics  | Laptops          |
      | Fashion      | Men's Clothing   |

```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/header.php
# ==========================================

```gherkin

Feature: Header Controller Functionalities
  As a user browsing the Opencart website,
  I want to ensure that the header controller behaves as expected,
  So that I can have a consistent and functional navigation experience.

  Background:
    Given I am on any page of the Opencart website

  Scenario: Verify logo is displayed in the header
    When I view the header section
    Then I should see the Opencart logo displayed correctly

  Scenario: Verify main menu items are displayed
    When I view the header section
    Then I should see the main menu items such as "Home", "Catalog", "My Account"

  Scenario: Verify currency dropdown is functional
    When I view the header section
    And I click on the currency dropdown
    Then I should see a list of available currencies to select from

  Scenario: Verify currency selection updates the displayed prices
    Given I am browsing a product page
    When I change the currency in the header
    Then I should see the product prices updated according to the selected currency

  Scenario: Verify language dropdown is functional
    When I view the header section
    And I click on the language dropdown
    Then I should see a list of available languages to select from

  Scenario: Verify language selection updates the website content
    Given I am browsing any page of the Opencart website
    When I change the language in the header
    Then I should see all text content updated according to the selected language

  Scenario: Verify search bar is present and functional
    When I view the header section
    Then I should see a search bar present
    And when I enter "example" in the search bar and click on search button
    Then I should be redirected to the search results page showing products related to "example"

  Scenario: Verify shopping cart icon is displayed with item count
    Given there are no items in my cart
    When I view the header section
    Then I should see an empty shopping cart icon with a count of 0
    And when I add one product to the cart
    Then I should see the shopping cart icon with a count of 1

  Scenario: Verify user login/logout functionality in header
    Given I am not logged into my account
    When I view the header section
    Then I should see "Login" and "Register" options
    And when I log in to my account using valid credentials
    Then I should see "My Account" and "Logout" options instead of "Login" and "Register"
    And when I click on "Logout"
    Then I should be logged out and the header should display "Login" and "Register" again

  Scenario: Verify guest checkout option is displayed in header
    Given there are items in my cart
    When I view the header section
    Then I should see a "Checkout" button that directs to guest checkout options when clicked

  Scenario: Verify user account menu links are correct
    Given I am logged into my account
    When I click on "My Account"
    And I hover over the dropdown
    Then I should see links such as "My Orders", "Wish List", "Newsletter"

```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/header.php
# ==========================================

```gherkin
Feature: Header Controller Functionality Testing

  Scenario: Displaying Language and Direction Information
    Given the Opencart system is running
    When the header controller's index method is called
    Then the 'lang' variable should be set to the current language code
    And the 'direction' variable should be set to the current text direction

  Scenario: Displaying Document Metadata
    Given the Opencart system is running
    When the header controller's index method is called
    Then the 'title', 'base', 'description', and 'keywords' variables should be populated with respective document values

  Scenario: Loading Styles, Links, and Scripts
    Given the Opencart system is running
    When the header controller's index method is called
    Then the 'styles', 'links', and 'scripts' arrays should contain all added stylesheets, links, and scripts respectively

  Scenario: Displaying Store Name
    Given the Opencart system is running
    When the header controller's index method is called
    Then the 'name' variable should be set to the store name from configuration settings

  Scenario: Setting Fav Icon Path
    Given the Opencart system has a valid fav icon configured
    When the header controller's index method is called
    Then the 'icon' variable should contain the URL of the fav icon image
    And when the Opencart system does not have a valid fav icon configured
    Then the 'icon' variable should be an empty string

  Scenario: Setting Logo Path
    Given the Opencart system has a valid logo configured
    When the header controller's index method is called
    Then the 'logo' variable should contain the URL of the logo image
    And when the Opencart system does not have a valid logo configured
    Then the 'logo' variable should be an empty string

  Scenario: Displaying Wishlist Count for Logged-in Customers
    Given the customer is logged in and has items in their wishlist
    When the header controller's index method is called
    Then the 'text_wishlist' variable should contain the count of items in the customer's wishlist
    And when the customer is logged in but has no items in their wishlist
    Then the 'text_wishlist' variable should be set to zero

  Scenario: Displaying Wishlist Count for Guest Customers
    Given a guest user with items in their session-based wishlist
    When the header controller's index method is called
    Then the 'text_wishlist' variable should contain the count of items in the session-based wishlist
    And when a guest user has no items in their session-based wishlist
    Then the 'text_wishlist' variable should be set to zero

  Scenario: Setting URLs for Home, Wishlist, and Shopping Cart Pages
    Given the Opencart system is running
    When the header controller's index method is called
    Then the 'home', 'wishlist', and 'shopping_cart' variables should contain the correct URLs with language parameters

  Scenario: Setting User Account Links for Logged-in Customers
    Given a logged-in customer
    When the header controller's index method is called
    Then the 'account', 'order', 'transaction', 'download', and 'logout' links should be set correctly with language and customer token parameters
    And the 'register' and 'login' links should not be present

  Scenario: Setting User Account Links for Guest Customers
    Given a guest user
    When the header controller's index method is called
    Then the 'register' and 'login' links should be set correctly with language parameters
    And the 'account', 'order', 'transaction', 'download', and 'logout' links should not be present

  Scenario: Setting Checkout URL
    Given the Opencart system is running
    When the header controller's index method is called
    Then the 'checkout' variable should contain the correct URL with language parameters

  Scenario: Setting Contact Page URL and Telephone Number
    Given the Opencart system is running
    When the header controller's index method is called
    Then the 'contact' variable should contain the correct URL with language parameters
    And the 'telephone' variable should be set to the store telephone number from configuration settings

  Scenario: Including Language, Currency, Search, Cart, and Menu Controllers in Header Data
    Given the Opencart system is running
    When the header controller's index method is called
    Then the 'language', 'currency', 'search', 'cart', and 'menu' variables should contain output from their respective controllers
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/footer.php
# ==========================================

```gherkin
Feature: Footer Functionalities in OpenCart

  Background:
    Given I am on the homepage of an OpenCart store

  Scenario: Verify that the footer contains links to important pages
    Then I should see a link to "About Us"
    And I should see a link to "Contact Us"
    And I should see a link to "Privacy Policy"
    And I should see a link to "Terms & Conditions"

  Scenario: Verify that the footer includes social media icons
    Then I should see a Facebook icon in the footer
    And I should see a Twitter icon in the footer
    And I should see an Instagram icon in the footer

  Scenario: Verify that the footer displays payment method icons
    Then I should see icons for accepted payment methods such as PayPal, Visa, and MasterCard

  Scenario: Verify that the footer contains copyright information
    Then I should see the copyright text "© [Current Year] Your Store Name"

  Scenario: Verify that the footer has a subscription form
    When I scroll down to the footer section
    Then I should see a field for entering an email address for subscriptions
    And I should see a "Subscribe" button

  Scenario: Verify that clicking on the "About Us" link navigates to the About Us page
    When I click on the "About Us" link in the footer
    Then I should be redirected to the About Us page

  Scenario: Verify that clicking on the "Contact Us" link navigates to the Contact Us form
    When I click on the "Contact Us" link in the footer
    Then I should be redirected to the Contact Us form page

  Scenario: Verify that clicking on the "Privacy Policy" link navigates to the Privacy Policy page
    When I click on the "Privacy Policy" link in the footer
    Then I should be redirected to the Privacy Policy page

  Scenario: Verify that clicking on the "Terms & Conditions" link navigates to the Terms & Conditions page
    When I click on the "Terms & Conditions" link in the footer
    Then I should be redirected to the Terms & Conditions page

  Scenario: Verify that subscribing to the newsletter through the footer form is successful
    Given I scroll down to the footer section
    When I enter a valid email address in the subscription field
    And I click on the "Subscribe" button
    Then I should see a success message confirming my subscription

  Scenario: Verify that subscribing with an invalid email address results in an error message
    Given I scroll down to the footer section
    When I enter an invalid email address in the subscription field
    And I click on the "Subscribe" button
    Then I should see an error message indicating that the email address is invalid

  Scenario: Verify that social media icons are clickable and open in a new tab
    Given I scroll down to the footer section
    When I hover over the Facebook icon
    Then the cursor should change to a pointer
    And when I click on the Facebook icon, it should open in a new tab
    When I hover over the Twitter icon
    Then the cursor should change to a pointer
    And when I click on the Twitter icon, it should open in a new tab
    When I hover over the Instagram icon
    Then the cursor should change to a pointer
    And when I click on the Instagram icon, it should open in a new tab

  Scenario: Verify that the footer is responsive and displays correctly on mobile devices
    Given I am using a mobile device
    When I navigate to the homepage
    Then the footer should be visible and properly aligned
    And all links and icons in the footer should be clickable and functional
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/footer.php
# ==========================================

```gherkin
# Scenarios for Testing Footer Functionality

## Articles Section

### Scenario: Display blog link when articles are available
Given there are articles in the CMS
When I access the footer
Then I should see a link to "Blog" pointing to "/cms/topic?language=<current_language>"

### Scenario: Hide blog link when no articles are available
Given there are no articles in the CMS
When I access the footer
Then I should not see a link to "Blog"

## Information Section

### Scenario: Display information links in the footer
Given there are informations available
When I access the footer
Then I should see each information item with a correct link pointing to "/information/information?language=<current_language>&information_id=<id>"

## Contact and Return Links

### Scenario: Display contact link in the footer
When I access the footer
Then I should see a link to "Contact" pointing to "/information/contact?language=<current_language>"

### Scenario: Display return link in the footer
When I access the footer
Then I should see a link to "Returns" pointing to "/account/returns.add?language=<current_language>"

## GDPR Link

### Scenario: Display GDPR link when configured
Given GDPR configuration is set with an ID
When I access the footer
Then I should see a link to "GDPR" pointing to "/information/gdpr?language=<current_language>"

### Scenario: Hide GDPR link when not configured
Given GDPR configuration is not set
When I access the footer
Then I should not see a link to "GDPR"

## Sitemap, Manufacturer Links

### Scenario: Display sitemap link in the footer
When I access the footer
Then I should see a link to "Sitemap" pointing to "/information/sitemap?language=<current_language>"

### Scenario: Display manufacturer link in the footer
When I access the footer
Then I should see a link to "Brands" pointing to "/product/manufacturer?language=<current_language>"

## Affiliate and Special Links

### Scenario: Display affiliate link when enabled
Given affiliate functionality is enabled
When I access the footer
Then I should see a link to "Affiliate" pointing to "/account/affiliate?language=<current_language>&customer_token=<token>" if logged in, or "/account/affiliate?language=<current_language>" otherwise

### Scenario: Hide affiliate link when disabled
Given affiliate functionality is disabled
When I access the footer
Then I should not see a link to "Affiliate"

## Special Offers Link

### Scenario: Display special offers link in the footer
When I access the footer
Then I should see a link to "Specials" pointing to "/product/special?language=<current_language>&customer_token=<token>" if logged in, or "/product/special?language=<current_language>" otherwise

## Account Related Links

### Scenario: Display account link in the footer
When I access the footer
Then I should see a link to "My Account" pointing to "/account/account?language=<current_language>&customer_token=<token>" if logged in, or "/account/account?language=<current_language>" otherwise

### Scenario: Display order history link in the footer
When I access the footer
Then I should see a link to "Order History" pointing to "/account/order?language=<current_language>&customer_token=<token>" if logged in, or "/account/order?language=<current_language>" otherwise

### Scenario: Display wishlist link in the footer
When I access the footer
Then I should see a link to "Wish List" pointing to "/account/wishlist?language=<current_language>&customer_token=<token>" if logged in, or "/account/wishlist?language=<current_language>" otherwise

## Newsletter Link

### Scenario: Display newsletter subscription link in the footer
When I access the footer
Then I should see a link to "Newsletter" pointing to "/account/newsletter?language=<current_language>&customer_token=<token>" if logged in, or "/account/newsletter?language=<current_language>" otherwise

## Powered By Information

### Scenario: Display powered by text with store name and current year
When I access the footer
Then I should see a "Powered By" text stating "<store_name> © <current_year>"

## Who's Online Tracking

### Scenario: Track visitor online when enabled
Given who's online tracking is enabled
When I access the footer
Then the system should track my visit with IP, customer ID (if logged in), URL and referrer

## Cookie Management

### Scenario: Display cookie management functionality in the footer
When I access the footer
Then I should see the cookie management component embedded via the event's system
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/currency.php
# ==========================================

```gherkin
Feature: Currency Selection Functionality
  As a user,
  I want to be able to select my preferred currency,
  So that all prices are displayed in the currency of my choice.

Scenario: User views available currencies
  Given I am on the homepage of the OpenCart store
  When I navigate to the currency dropdown menu
  Then I should see a list of available currencies

Scenario: User selects a different currency
  Given I am on the homepage of the OpenCart store
  And I see prices in USD
  When I select EUR from the currency dropdown menu
  Then all displayed prices should be updated to reflect the new currency (EUR)

Scenario: User remains on the same page after changing currency
  Given I am viewing a specific product page
  And the current price is displayed in USD
  When I change the currency to GBP from the currency dropdown menu
  Then I should still be on the same product page
  And the product's price should now be displayed in GBP

Scenario: Currency selection persists across different pages
  Given I have selected CAD as my preferred currency
  And I am currently viewing a category page
  When I navigate to another category page
  Then all prices should still be displayed in CAD

Scenario: User sees correct default currency on first visit
  Given this is my first visit to the store
  When I land on the homepage
  Then the default currency should be pre-selected (e.g., USD)

Scenario: Currency change affects cart totals
  Given I have added a product priced at 10 USD to my shopping cart
  And the current currency is set to USD
  When I change the currency to AUD from the currency dropdown menu
  Then the price of the item in the cart should be updated to reflect the new currency (AUD)
  And the total amount displayed in the cart summary should also be converted to AUD

Scenario: Currency selection updates after clearing browser cache
  Given I have selected JPY as my preferred currency
  When I clear my browser's cache and cookies
  And I revisit the store
  Then the previously selected currency (JPY) should still be active
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/currency.php
# ==========================================

```gherkin
Feature: Currency Management in OpenCart

  Background:
    Given I am an authenticated user on the OpenCart platform

  Scenario: Displaying currency selection form with available currencies
    When I navigate to the currency management page
    Then I should see a form with an action URL pointing to "common/currency.save"
    And I should see the current currency code populated in the form
    And I should see a list of active currencies listed on the form

  Scenario: Saving a valid currency selection
    When I submit the currency form with a valid currency code "USD" and a redirect URL "/checkout/cart"
    Then I expect the server to return a JSON response without errors
    And the session data should have the currency set to "USD"
    And the "currency" cookie should be set with value "USD" and options including 'expires', 'path', and 'SameSite'
    And the JSON response should contain a redirect URL pointing to "/checkout/cart"

  Scenario: Saving an invalid currency selection
    When I submit the currency form with an invalid currency code "XYZ" and a valid redirect URL "/checkout/cart"
    Then I expect the server to return a JSON response containing an error message related to currency

  Scenario: Redirecting after saving a valid currency selection
    When I submit the currency form with a valid currency code "EUR" and a redirect URL "/checkout/confirm"
    And the submission is successful
    Then I should be redirected to the URL "/checkout/confirm"

  Scenario: Handling invalid redirection URLs
    When I submit the currency form with a valid currency code "GBP" but an invalid redirect URL "http://malicious.com"
    And the submission is processed
    Then the JSON response should contain a redirect URL pointing to the default action page of the OpenCart platform

  Scenario: Clearing session data on successful currency change
    When I submit the currency form with a valid currency code "CAD" and any redirect URL
    And the submission is successful
    Then the session data for 'order_id', 'shipping_method', and 'shipping_methods' should be unset

  Scenario: Currency selection form includes current currency details
    When I navigate to the currency management page
    And the current currency is set to "AUD"
    Then I should see the title, symbol_left, and symbol_right of the AUD currency displayed on the form
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/language.php
# ==========================================

```gherkin
Feature: Language Selection Functionality
  As a user visiting an OpenCart store,
  I want to be able to select my preferred language,
  So that I can interact with the site in a language I understand.

Scenario: User selects a different language from the dropdown menu
  Given the website supports multiple languages including English and Spanish
  And I am on any page of the website
  When I click on the language selection dropdown
  Then I should see a list of available languages including English and Spanish
  When I select "Spanish" from the dropdown
  Then the text on the page should be displayed in Spanish
  And the URL should include a query parameter indicating the selected language, e.g., "?language_code=es"

Scenario: User selects their preferred language through a link
  Given the website supports multiple languages including English and French
  And I am on any page of the website
  When I click on the "Français" link next to the current language
  Then the text on the page should be displayed in French
  And the URL should include a query parameter indicating the selected language, e.g., "?language_code=fr"

Scenario: Language selection persists across pages
  Given I have previously selected German as my preferred language
  And the website supports multiple languages including English and German
  When I navigate to a different page within the site
  Then the text on the new page should be displayed in German

Scenario: Default language is set when no preference is specified
  Given I have not previously selected a language
  And the default language of the website is set to Italian
  When I visit any page of the website for the first time
  Then the text on the page should be displayed in Italian

Scenario: User selects a language that is not supported by the site
  Given the website supports multiple languages including English and Japanese
  And I am on any page of the website
  When I click on the language selection dropdown
  Then I should see a list of available languages excluding unsupported ones like Korean
  When I attempt to select "Korean" from the dropdown
  Then an error message should not be displayed, as Korean is not an option

Scenario: Language change affects currency and prices if applicable
  Given the website supports multiple languages including English (USD) and Eurozone (EUR)
  And I am on a product page viewing prices in USD
  When I select "Euro" from the language selection dropdown
  Then the displayed currency should change to EUR
  And the product prices should be updated to reflect the current exchange rate

Scenario: User selects language with RTL support
  Given the website supports multiple languages including English and Arabic (RTL)
  And I am on any page of the website
  When I select "Arabic" from the language selection dropdown
  Then the text direction should change to right-to-left (RTL)

Scenario: Language change updates meta tags appropriately
  Given the website supports multiple languages including English and Spanish
  And I am on a product page with title, description, and keywords in English
  When I select "Spanish" from the language selection dropdown
  Then the <title>, <meta name="description">, and <meta name="keywords"> tags should be updated to reflect the content in Spanish

Scenario: Language change does not affect user account data
  Given I have an account with a username and password set in English
  And I am logged into my account on a page displayed in English
  When I select "Spanish" from the language selection dropdown
  Then my username and other personal information should remain unchanged and still be visible

Scenario: Language change updates error messages appropriately
  Given the website supports multiple languages including English and French
  And I am on a checkout page that displays an error message in English
  When I select "French" from the language selection dropdown
  Then the error message should be displayed in French
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/common/language.php
# ==========================================

```gherkin
Feature: Language Controller Functionality
  As a user,
  I want to interact with the language selection and saving functionalities,
  So that I can change the language of the website and be redirected appropriately.

  Scenario Outline: Displaying available languages in the language selector
    Given the system has loaded the language controller
    And the following languages are available:
      | code | name     | status |
      | en   | English  | true   |
      | fr   | French   | false  |
      | es   | Spanish  | true   |
    When I request the index action
    Then I should see the language selector with options:
      | code | name    |
      | en   | English |
      | es   | Spanish |

  Scenario: Requesting a non-existent language defaults to configured language
    Given the system has loaded the language controller
    And the following languages are available:
      | code | name     | status |
      | de   | German   | true   |
      | it   | Italian  | true   |
    And the default configured language is "it"
    When I request the index action with an invalid language code "xx"
    Then I should see the language selector highlighting "Italian"

  Scenario: Saving a valid language change and redirection
    Given the system has loaded the language controller
    And the following languages are available:
      | code | name     | status |
      | nl   | Dutch    | true   |
      | pl   | Polish   | true   |
    When I post to save action with the following data:
      | key       | value                  |
      | code      | nl                     |
      | redirect  | index.php?route=home   |
    Then a JSON response should be returned with:
      | key       | value                  |
      | redirect  | index.php?route=home&language=nl |

  Scenario: Saving an invalid language change returns an error
    Given the system has loaded the language controller
    And the following languages are available:
      | code | name     | status |
      | se   | Swedish  | true   |
    When I post to save action with the following data:
      | key       | value                  |
      | code      | fr                     |
      | redirect  | index.php?route=home   |
    Then a JSON response should be returned with:
      | key       | value                                    |
      | error     | The selected language is not available. |

  Scenario: Saving a language change with an external URL redirects to default route
    Given the system has loaded the language controller
    And the following languages are available:
      | code | name     | status |
      | ru   | Russian  | true   |
    When I post to save action with the following data:
      | key       | value                  |
      | code      | ru                     |
      | redirect  | https://external.com   |
    Then a JSON response should be returned with:
      | key       | value                           |
      | redirect  | index.php?route=common/home&language=ru |

  Scenario: Unsetting session data on language change
    Given the system has loaded the language controller
    And the following languages are available:
      | code | name     | status |
      | pt   | Portuguese | true |
    When I post to save action with the following data:
      | key       | value                  |
      | code      | pt                     |
      | redirect  | index.php?route=home   |
    Then the session should have unset keys: order_id, shipping_method, shipping_methods

  Scenario: Handling SEO URLs when saving language
    Given the system has loaded the language controller
    And the following languages are available:
      | code | name     | status |
      | zh   | Chinese  | true   |
    When I post to save action with the following data:
      | key       | value                  |
      | code      | zh                     |
      | redirect  | home?_route_=products  |
    Then a JSON response should be returned with:
      | key       | value                           |
      | redirect  | index.php?route=home&language=zh |
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/cms/comment.php
# ==========================================

```gherkin
Feature: Comment Management for CMS Pages
  As a user or administrator,
  I want to be able to add, view, edit, and delete comments on CMS pages,
  So that I can interact with the content and manage user interactions.

Scenario: User submits a new comment successfully
  Given I am viewing a CMS page
  When I submit a comment with valid details including "John Doe" as name, "john@example.com" as email, and "Great content!" as message
  Then the comment should be displayed on the CMS page pending moderation
  And I should receive a confirmation message stating that my comment is awaiting approval

Scenario: User submits a comment with invalid data
  Given I am viewing a CMS page
  When I submit a comment with an empty name field, "invalid-email", and "Short"
  Then I should see validation errors indicating the issues with the submitted data
  And the comment should not be displayed on the CMS page

Scenario: Administrator approves a pending comment
  Given I am logged in as an administrator
  And there is a comment pending moderation on a CMS page
  When I approve the pending comment from the admin panel
  Then the comment should be visible on the front-end of the CMS page
  And I should receive a notification email to the user that their comment has been approved

Scenario: Administrator deletes a comment
  Given I am logged in as an administrator
  And there is a comment posted on a CMS page
  When I delete the comment from the admin panel
  Then the comment should no longer be visible on both the front-end and back-end of the CMS page
  And I should receive a notification email to the user that their comment has been deleted

Scenario: User edits an existing comment
  Given I am viewing a CMS page where my comment is posted and awaiting approval
  When I edit my comment from the front-end by changing "Great content!" to "Excellent content!"
  Then the updated comment should be displayed on the CMS page pending moderation
  And I should receive a confirmation message stating that my edited comment is awaiting approval

Scenario: Administrator rejects a pending comment
  Given I am logged in as an administrator
  And there is a comment pending moderation on a CMS page
  When I reject the pending comment from the admin panel with a reason "Inappropriate content"
  Then the comment should no longer be visible on the front-end of the CMS page
  And I should receive a notification email to the user that their comment has been rejected along with the reason

Scenario: User submits a spam comment and it gets detected
  Given I am viewing a CMS page
  When I submit a comment containing common spam keywords like "buy now", "cheap", and "discount"
  Then the comment should be flagged as spam and hidden from view
  And the user should receive a confirmation message indicating that their comment needs to be reviewed due to potential spam

Scenario: User submits multiple comments in quick succession
  Given I am viewing a CMS page
  When I submit multiple comments within a short time frame
  Then subsequent comments after the first one should be flagged as potential spam or rate-limited
  And I should receive an error message informing me that too many comments were submitted in a short period

Scenario: Comment notification email is sent to administrator on new comment submission
  Given there are administrators subscribed to comment notifications
  When a user submits a new comment on a CMS page
  Then the administrators should receive an email notification about the new comment awaiting approval

Scenario: User submits a comment with HTML content
  Given I am viewing a CMS page
  When I submit a comment containing HTML tags like <b>bold text</b>
  Then the HTML content should be sanitized and displayed as plain text on the CMS page
```

This Gherkin file covers various scenarios related to comment management on CMS pages, ensuring that the updated `opencart/upload/catalog/controller/cms/comment.php` handles different user interactions and administrator actions effectively.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/cms/comment.php
# ==========================================

```gherkin
Feature: Comment Management for Articles

  Background:
    Given I am logged in as a customer
    And I have navigated to an article page with ID "123"

  Scenario: Viewing comments on an article
    When I view the comments section of the article
    Then I should see a list of comments sorted by default date added descending
    And I should see pagination controls if there are more than 5 comments
    And I should see options to sort comments by different criteria

  Scenario: Sorting comments by date added ascending
    When I click on "Date Added Asc"
    Then the comments should be displayed in ascending order of their date added

  Scenario: Sorting comments by date added descending
    When I click on "Date Added Desc"
    Then the comments should be displayed in descending order of their date added

  Scenario: Sorting comments by rating ascending
    When I click on "Rating Asc"
    Then the comments should be displayed in ascending order of their ratings

  Scenario: Sorting comments by rating descending
    When I click on "Rating Desc"
    Then the comments should be displayed in descending order of their ratings

  Scenario: Adding a new comment to an article
    Given I am logged in as a customer
    And I have navigated to an article page with ID "123"
    When I enter a valid author name and comment text
    And I submit the form
    Then my comment should be added to the article's comments list
    And I should see a success message indicating that my comment has been posted

  Scenario: Adding a new reply to an existing comment
    Given there is a comment with ID "456" on the article
    When I click on "Reply" for the comment with ID "456"
    And I enter a valid author name and reply text
    And I submit the form
    Then my reply should be added to the replies list of the comment with ID "456"

  Scenario: Rating a comment positively
    Given there is a comment with ID "456" on the article
    When I click on "Like" for the comment with ID "456"
    Then the like count for the comment should be incremented by one

  Scenario: Rating a comment negatively
    Given there is a comment with ID "456" on the article
    When I click on "Dislike" for the comment with ID "456"
    Then the dislike count for the comment should be incremented by one

  Scenario: Attempting to add a comment without being logged in
    Given I am not logged in
    And I have navigated to an article page with ID "123"
    When I try to add a comment
    Then I should see an error message indicating that I need to log in

  Scenario: Attempting to add a comment with invalid author name
    Given I am logged in as a customer
    And I have navigated to an article page with ID "123"
    When I enter an invalid author name and valid comment text
    And I submit the form
    Then I should see an error message indicating that the author name is invalid

  Scenario: Attempting to add a comment with invalid comment text
    Given I am logged in as a customer
    And I have navigated to an article page with ID "123"
    When I enter a valid author name and invalid comment text
    And I submit the form
    Then I should see an error message indicating that the comment text is invalid

  Scenario: Attempting to add a comment within the interval restriction
    Given there is a comment added by me within the last minute on the article
    When I try to add another comment within the same article
    Then I should see an error message indicating that I cannot post comments so frequently

  Scenario: Adding a comment with captcha enabled and valid input
    Given captcha is enabled for comment form
    And I enter a valid author name, comment text, and solve the captcha
    When I submit the form
    Then my comment should be added to the article's comments list
    And I should see a success message indicating that my comment has been posted

  Scenario: Adding a comment with captcha enabled and invalid input
    Given captcha is enabled for comment form
    And I enter a valid author name, comment text, but do not solve the captcha correctly
    When I submit the form
    Then I should see an error message indicating that the captcha was not solved correctly

  Scenario: Attempting to rate a comment without being logged in
    Given there is a comment with ID "456" on the article
    And I am not logged in
    When I click on "Like" for the comment with ID "456"
    Then I should see an error message indicating that I need to log in

  Scenario: Attempting to rate a non-existent comment
    Given there is no comment with ID "999" on the article
    When I click on "Like" for the comment with ID "999"
    Then I should see an error message indicating that the comment does not exist
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/cms/topic.php
# ==========================================

```gherkin
Feature: CMS Topic Controller Functionalities
  As a user interacting with the OpenCart platform,
  I want to ensure that the CMS Topic controller behaves as expected,
  So that I can manage topics effectively.

  Scenario: View a specific topic by ID
    Given I am an authenticated administrator
    When I navigate to the URL for viewing a topic with ID '1'
    Then I should see the topic details page with correct title, description, and metadata

  Scenario: Create a new CMS topic
    Given I am an authenticated administrator
    And I am on the CMS Topic creation page
    When I fill in the topic form with valid data:
      | Field         | Value             |
      | Name          | New Test Topic    |
      | Description   | This is a test.   |
      | Meta Title    | Test Topic        |
      | Meta Description| Test description|
      | Meta Keyword  | keyword1,keyword2 |
      | Status        | Enabled           |
    And I submit the form
    Then I should be redirected to the CMS Topic list page with a success message
    And the new topic should be listed in the CMS Topic list

  Scenario: Edit an existing CMS topic
    Given I am an authenticated administrator
    And there is an existing CMS topic with ID '1'
    When I navigate to the edit page for topic ID '1'
    Then I should see the topic form populated with the existing data
    When I update the following fields:
      | Field         | Value             |
      | Name          | Updated Test Topic|
      | Description   | Updated description|
    And I submit the form
    Then I should be redirected to the CMS Topic list page with a success message
    And the updated topic details should reflect on the CMS Topic list

  Scenario: Delete an existing CMS topic
    Given I am an authenticated administrator
    And there is an existing CMS topic with ID '1'
    When I navigate to the CMS Topic list page
    And I select the topic with ID '1' for deletion
    And I confirm the deletion
    Then I should be redirected to the CMS Topic list page with a success message
    And the topic with ID '1' should no longer appear in the CMS Topic list

  Scenario: View all CMS topics paginated
    Given there are multiple CMS topics exceeding one page limit
    When I navigate to the CMS Topic list page
    Then I should see pagination controls
    When I click on the next page link
    Then I should be taken to the second page of CMS topics

  Scenario: Filter CMS topics by name
    Given there are multiple CMS topics with various names
    When I navigate to the CMS Topic list page
    And I enter a partial topic name in the search field and submit
    Then I should see only the CMS topics matching the search criteria

  Scenario: Sort CMS topics by name in ascending order
    Given there are multiple CMS topics with various names
    When I navigate to the CMS Topic list page
    And I click on the 'Name' column header for sorting in ascending order
    Then I should see the CMS topics listed in alphabetical order by name

  Scenario: Sort CMS topics by status in descending order
    Given there are multiple CMS topics with various statuses (enabled/disabled)
    When I navigate to the CMS Topic list page
    And I click on the 'Status' column header twice for sorting in descending order
    Then I should see the CMS topics listed first with enabled and then disabled

  Scenario: Attempt to create a CMS topic with missing required fields
    Given I am an authenticated administrator
    And I am on the CMS Topic creation page
    When I submit the form without filling in any data
    Then I should see validation error messages for the required fields

  Scenario: Attempt to delete multiple selected CMS topics
    Given I am an authenticated administrator
    And there are at least two existing CMS topics
    When I navigate to the CMS Topic list page
    And I select multiple topics using checkboxes
    And I click on the delete button and confirm
    Then I should be redirected to the CMS Topic list page with a success message
    And the selected topics should no longer appear in the CMS Topic list

  Scenario: View topic details by slug
    Given there is an existing CMS topic with a unique slug 'test-topic'
    When I navigate to the URL for viewing the topic using its slug 'test-topic'
    Then I should see the topic details page with correct title, description, and metadata

  Scenario: Attempt to edit a non-existent CMS topic
    Given there is no CMS topic with ID '999'
    When I attempt to access the edit page for topic ID '999'
    Then I should be redirected to the CMS Topic list page with an error message indicating the topic does not exist

  Scenario: Attempt to delete a non-existent CMS topic
    Given there is no CMS topic with ID '999'
    When I attempt to delete the topic with ID '999'
    And I confirm the deletion
    Then I should be redirected to the CMS Topic list page with an error message indicating the topic does not exist

  Scenario: Attempt to view a non-existent CMS topic by slug
    Given there is no CMS topic with slug 'nonexistent-topic'
    When I navigate to the URL for viewing the topic using its slug 'nonexistent-topic'
    Then I should be redirected to the home page or shown a 404 error page indicating the topic does not exist

  Scenario: Toggle status of a CMS topic
    Given there is an existing CMS topic with ID '1' and status 'Enabled'
    When I navigate to the edit page for topic ID '1'
    And I toggle the status to 'Disabled'
    And I submit the form
    Then I should be redirected to the CMS Topic list page with a success message
    And the status of the topic with ID '1' should now be 'Disabled'

  Scenario: Bulk enable multiple CMS topics
    Given there are multiple CMS topics with various statuses (enabled/disabled)
    When I navigate to the CMS Topic list page
    And I select multiple disabled topics using checkboxes
    And I choose 'Enable' from the action dropdown and confirm
    Then I should be redirected to the CMS Topic list page with a success message
    And the selected topics should now have their status set to 'Enabled'

  Scenario: Bulk disable multiple CMS topics
    Given there are multiple CMS topics with various statuses (enabled/disabled)
    When I navigate to the CMS Topic list page
    And I select multiple enabled topics using checkboxes
    And I choose 'Disable' from the action dropdown and confirm
    Then I should be redirected to the CMS Topic list page with a success message
    And the selected topics should now have their status set to 'Disabled'
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/cms/topic.php
# ==========================================

```gherkin
Feature: CMS Topic Page Functionality
  As a user,
  I want to interact with the CMS topic page,
  So that I can view topics, articles, and related information.

  Scenario: Displaying the correct heading title when no specific topic is selected
    Given I am on the CMS topic page without specifying a topic_id
    Then I should see the default "heading_title" from language file

  Scenario: Redirect to article page when article_id is provided in query parameters
    Given I am on the CMS topic page with an article_id in the URL
    When the page loads
    Then I should be redirected to the article page corresponding to the article_id

  Scenario: Filtering articles by search keyword
    Given I am on the CMS topic page
    When I enter a search term "example" and submit
    Then I should see only articles that contain "example" in their title or description

  Scenario: Filtering articles by tag
    Given I am on the CMS topic page
    When I select a tag "news"
    Then I should see only articles tagged with "news"

  Scenario: Displaying articles for a specific topic
    Given I am on the CMS topic page
    When I specify a topic_id in the URL
    Then I should see articles related to the specified topic

  Scenario: Filtering articles by author
    Given I am on the CMS topic page
    When I enter an author name "John Doe"
    Then I should see only articles authored by "John Doe"

  Scenario: Sorting articles by date added in ascending order
    Given I am on the CMS topic page
    When I select "Date Added (Ascending)" from sort options
    Then articles should be displayed sorted by date added in ascending order

  Scenario: Sorting articles by date added in descending order
    Given I am on the CMS topic page
    When I select "Date Added (Descending)" from sort options
    Then articles should be displayed sorted by date added in descending order

  Scenario: Sorting articles by rating in ascending order
    Given I am on the CMS topic page
    When I select "Rating (Ascending)" from sort options
    Then articles should be displayed sorted by rating in ascending order

  Scenario: Sorting articles by rating in descending order
    Given I am on the CMS topic page
    When I select "Rating (Descending)" from sort options
    Then articles should be displayed sorted by rating in descending order

  Scenario: Paginating through articles
    Given there are more than 10 articles available
    When I navigate to the second page of results
    Then I should see a subset of articles starting from the 11th article

  Scenario: Displaying pagination controls when multiple pages exist
    Given there are more than 10 articles available
    When I am on the first page of results
    Then I should see "Next" pagination link

  Scenario: Displaying previous and next links for pagination
    Given there are multiple pages of articles
    When I navigate to a middle page
    Then I should see both "Previous" and "Next" pagination links

  Scenario: Showing canonical link tag for SEO on the first page
    Given I am on the first page of the CMS topic page
    When the page loads
    Then the canonical link tag should point to the current URL without the page parameter

  Scenario: Showing canonical link tag for SEO on subsequent pages
    Given I am on a subsequent page of the CMS topic page
    When the page loads
    Then the canonical link tag should point to the current URL including the page parameter

  Scenario: Displaying topics in sidebar or menu
    Given I am on the CMS topic page
    When the page loads
    Then I should see a list of all available topics in the sidebar or menu

  Scenario: Truncating long article descriptions with ellipsis
    Given there is an article with a description longer than the configured limit
    When the page loads
    Then the article description should be truncated with "..." at the end
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/cms/article.php
# ==========================================

```gherkin
Feature: CMS Article Controller Functionality
  As a user interacting with the OpenCart CMS,
  I want to ensure that the article controller functions as expected,
  So that I can manage articles smoothly.

  Background:
    Given I am logged into the Opencart admin panel
    And I have navigated to the Articles section

  Scenario: Viewing an existing article
    Given there is an article with ID "1" in the database
    When I visit the URL "/index.php?route=cms/article&article_id=1"
    Then I should see the title of the article displayed on the page
    And I should see the content of the article displayed on the page

  Scenario: Viewing an non-existing article
    Given there is no article with ID "999" in the database
    When I visit the URL "/index.php?route=cms/article&article_id=999"
    Then I should see a "404 Not Found" error message on the page

  Scenario: Viewing an article with special characters in its content
    Given there is an article with ID "2" containing special characters like "<script>alert('XSS')</script>" in the database
    When I visit the URL "/index.php?route=cms/article&article_id=2"
    Then I should see the article's title displayed on the page
    And I should not see the raw HTML script tags in the content of the article

  Scenario: Viewing an article with SEO keywords
    Given there is an article with ID "3" and SEO keyword "sample-article" in the database
    When I visit the URL "/index.php?route=cms/article&article_id=3"
    Then I should see the title of the article displayed on the page
    And the URL should reflect the SEO keyword, e.g., "/sample-article"

  Scenario: Viewing an article with tags
    Given there is an article with ID "4" associated with tags "news", "update" in the database
    When I visit the URL "/index.php?route=cms/article&article_id=4"
    Then I should see the title of the article displayed on the page
    And I should see the list of associated tags below the article content

  Scenario: Viewing an article with a custom layout
    Given there is an article with ID "5" assigned to a custom layout in the database
    When I visit the URL "/index.php?route=cms/article&article_id=5"
    Then I should see the title of the article displayed on the page
    And I should see additional blocks or modules as per the custom layout configuration

  Scenario: Viewing an article with a disabled status
    Given there is an article with ID "6" that has its status set to disabled in the database
    When I visit the URL "/index.php?route=cms/article&article_id=6"
    Then I should see a "404 Not Found" error message on the page

  Scenario: Viewing an article with a future publish date
    Given there is an article with ID "7" that has its publish date set to a future date in the database
    When I visit the URL "/index.php?route=cms/article&article_id=7"
    Then I should see a "404 Not Found" error message on the page

  Scenario: Viewing an article with a past expiry date
    Given there is an article with ID "8" that has its expiry date set to a past date in the database
    When I visit the URL "/index.php?route=cms/article&article_id=8"
    Then I should see a "404 Not Found" error message on the page

  Scenario: Viewing an article in a different language
    Given there is an article with ID "9" translated into German in the database
    And my browser's preferred language is set to German
    When I visit the URL "/index.php?route=cms/article&article_id=9"
    Then I should see the title of the article in German on the page
    And I should see the content of the article in German on the page

  Scenario: Viewing an article with a related product link
    Given there is an article with ID "10" linked to a product in the database
    When I visit the URL "/index.php?route=cms/article&article_id=10"
    Then I should see the title of the article displayed on the page
    And I should see a link or button directing me to the related product

  Scenario: Viewing an article with a comment section enabled
    Given there is an article with ID "11" that has comments enabled in the database
    When I visit the URL "/index.php?route=cms/article&article_id=11"
    Then I should see the title of the article displayed on the page
    And I should see a comment section at the bottom of the article content

  Scenario: Viewing an article with a comment section disabled
    Given there is an article with ID "12" that has comments disabled in the database
    When I visit the URL "/index.php?route=cms/article&article_id=12"
    Then I should see the title of the article displayed on the page
    And I should not see a comment section at the bottom of the article content

  Scenario: Viewing an article with a custom meta description and keywords
    Given there is an article with ID "13" that has custom meta description and keywords set in the database
    When I visit the URL "/index.php?route=cms/article&article_id=13"
    Then I should see the title of the article displayed on the page
    And the page's meta description tag should match the one set for this article
    And the page's meta keywords tag should match the ones set for this article

  Scenario: Viewing an article with a related articles section
    Given there is an article with ID "14" that has related articles configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=14"
    Then I should see the title of the article displayed on the page
    And I should see a section listing related articles below the content

  Scenario: Viewing an article with breadcrumbs enabled
    Given there is an article with ID "15" that has breadcrumbs enabled in the database
    When I visit the URL "/index.php?route=cms/article&article_id=15"
    Then I should see the title of the article displayed on the page
    And I should see a breadcrumb trail at the top of the page leading back to the homepage

  Scenario: Viewing an article with breadcrumbs disabled
    Given there is an article with ID "16" that has breadcrumbs disabled in the database
    When I visit the URL "/index.php?route=cms/article&article_id=16"
    Then I should see the title of the article displayed on the page
    And I should not see a breadcrumb trail at the top of the page

  Scenario: Viewing an article with a share buttons section enabled
    Given there is an article with ID "17" that has share buttons enabled in the database
    When I visit the URL "/index.php?route=cms/article&article_id=17"
    Then I should see the title of the article displayed on the page
    And I should see a section with social media sharing buttons at the bottom of the page

  Scenario: Viewing an article with a share buttons section disabled
    Given there is an article with ID "18" that has share buttons disabled in the database
    When I visit the URL "/index.php?route=cms/article&article_id=18"
    Then I should see the title of the article displayed on the page
    And I should not see a section with social media sharing buttons at the bottom of the page

  Scenario: Viewing an article with a print button enabled
    Given there is an article with ID "19" that has a print button enabled in the database
    When I visit the URL "/index.php?route=cms/article&article_id=19"
    Then I should see the title of the article displayed on the page
    And I should see a print button at the top or bottom of the article content

  Scenario: Viewing an article with a print button disabled
    Given there is an article with ID "20" that has a print button disabled in the database
    When I visit the URL "/index.php?route=cms/article&article_id=20"
    Then I should see the title of the article displayed on the page
    And I should not see a print button at the top or bottom of the article content

  Scenario: Viewing an article with a read more link to another article
    Given there is an article with ID "21" that has a read more link configured in the database pointing to article ID "22"
    When I visit the URL "/index.php?route=cms/article&article_id=21"
    Then I should see the title of the article displayed on the page
    And I should see a "Read More" link at the bottom of the content that points to article ID "22"

  Scenario: Viewing an article with a read more link pointing to an external URL
    Given there is an article with ID "23" that has a read more link configured in the database pointing to "https://example.com"
    When I visit the URL "/index.php?route=cms/article&article_id=23"
    Then I should see the title of the article displayed on the page
    And I should see a "Read More" link at the bottom of the content that points to "https://example.com"

  Scenario: Viewing an article with a related image
    Given there is an article with ID "24" that has an associated image in the database
    When I visit the URL "/index.php?route=cms/article&article_id=24"
    Then I should see the title of the article displayed on the page
    And I should see the associated image displayed above or below the article content

  Scenario: Viewing an article with a gallery of images
    Given there is an article with ID "25" that has multiple associated images configured as a gallery in the database
    When I visit the URL "/index.php?route=cms/article&article_id=25"
    Then I should see the title of the article displayed on the page
    And I should see a gallery of images displayed above or below the article content

  Scenario: Viewing an article with a video embedded in the content
    Given there is an article with ID "26" that has an embedded YouTube video in the database
    When I visit the URL "/index.php?route=cms/article&article_id=26"
    Then I should see the title of the article displayed on the page
    And I should see a YouTube video player embedded within the content

  Scenario: Viewing an article with a download link attached
    Given there is an article with ID "27" that has a downloadable file attached in the database
    When I visit the URL "/index.php?route=cms/article&article_id=27"
    Then I should see the title of the article displayed on the page
    And I should see a download link or button at the bottom of the content

  Scenario: Viewing an article with a subscription form attached
    Given there is an article with ID "28" that has a subscription form attached in the database
    When I visit the URL "/index.php?route=cms/article&article_id=28"
    Then I should see the title of the article displayed on the page
    And I should see a subscription form at the bottom of the content

  Scenario: Viewing an article with a contact form attached
    Given there is an article with ID "29" that has a contact form attached in the database
    When I visit the URL "/index.php?route=cms/article&article_id=29"
    Then I should see the title of the article displayed on the page
    And I should see a contact form at the bottom of the content

  Scenario: Viewing an article with a newsletter signup attached
    Given there is an article with ID "30" that has a newsletter signup attached in the database
    When I visit the URL "/index.php?route=cms/article&article_id=30"
    Then I should see the title of the article displayed on the page
    And I should see a newsletter signup form at the bottom of the content

  Scenario: Viewing an article with a custom header and footer enabled
    Given there is an article with ID "31" that has a custom header and footer enabled in the database
    When I visit the URL "/index.php?route=cms/article&article_id=31"
    Then I should see the title of the article displayed on the page
    And I should see the custom header displayed at the top of the content
    And I should see the custom footer displayed at the bottom of the content

  Scenario: Viewing an article with a custom header and footer disabled
    Given there is an article with ID "32" that has a custom header and footer disabled in the database
    When I visit the URL "/index.php?route=cms/article&article_id=32"
    Then I should see the title of the article displayed on the page
    And I should not see any custom header at the top of the content
    And I should not see any custom footer at the bottom of the content

  Scenario: Viewing an article with a related blog post link
    Given there is an article with ID "33" that has a link to a related blog post in the database
    When I visit the URL "/index.php?route=cms/article&article_id=33"
    Then I should see the title of the article displayed on the page
    And I should see a link or button directing me to the related blog post

  Scenario: Viewing an article with a related news item link
    Given there is an article with ID "34" that has a link to a related news item in the database
    When I visit the URL "/index.php?route=cms/article&article_id=34"
    Then I should see the title of the article displayed on the page
    And I should see a link or button directing me to the related news item

  Scenario: Viewing an article with a related event link
    Given there is an article with ID "35" that has a link to a related event in the database
    When I visit the URL "/index.php?route=cms/article&article_id=35"
    Then I should see the title of the article displayed on the page
    And I should see a link or button directing me to the related event

  Scenario: Viewing an article with a related video link
    Given there is an article with ID "36" that has a link to a related video in the database
    When I visit the URL "/index.php?route=cms/article&article_id=36"
    Then I should see the title of the article displayed on the page
    And I should see a link or button directing me to the related video

  Scenario: Viewing an article with a related podcast episode link
    Given there is an article with ID "37" that has a link to a related podcast episode in the database
    When I visit the URL "/index.php?route=cms/article&article_id=37"
    Then I should see the title of the article displayed on the page
    And I should see a link or button directing me to the related podcast episode

  Scenario: Viewing an article with a related audio file link
    Given there is an article with ID "38" that has a link to a related audio file in the database
    When I visit the URL "/index.php?route=cms/article&article_id=38"
    Then I should see the title of the article displayed on the page
    And I should see a link or button directing me to the related audio file

  Scenario: Viewing an article with a related document link
    Given there is an article with ID "39" that has a link to a related document in the database
    When I visit the URL "/index.php?route=cms/article&article_id=39"
    Then I should see the title of the article displayed on the page
    And I should see a link or button directing me to the related document

  Scenario: Viewing an article with a related infographic link
    Given there is an article with ID "40" that has a link to a related infographic in the database
    When I visit the URL "/index.php?route=cms/article&article_id=40"
    Then I should see the title of the article displayed on the page
    And I should see a link or button directing me to the related infographic

  Scenario: Viewing an article with a related testimonial link
    Given there is an article with ID "41" that has a link to a related testimonial in the database
    When I visit the URL "/index.php?route=cms/article&article_id=41"
    Then I should see the title of the article displayed on the page
    And I should see a link or button directing me to the related testimonial

  Scenario: Viewing an article with a related case study link
    Given there is an article with ID "42" that has a link to a related case study in the database
    When I visit the URL "/index.php?route=cms/article&article_id=42"
    Then I should see the title of the article displayed on the page
    And I should see a link or button directing me to the related case study

  Scenario: Viewing an article with a related FAQ section
    Given there is an article with ID "43" that has a related FAQ section configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=43"
    Then I should see the title of the article displayed on the page
    And I should see a collapsible FAQ section at the bottom of the content

  Scenario: Viewing an article with a related glossary section
    Given there is an article with ID "44" that has a related glossary section configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=44"
    Then I should see the title of the article displayed on the page
    And I should see a collapsible glossary section at the bottom of the content

  Scenario: Viewing an article with a related table of contents
    Given there is an article with ID "45" that has a table of contents configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=45"
    Then I should see the title of the article displayed on the page
    And I should see a collapsible table of contents at the top or side of the content

  Scenario: Viewing an article with a related sidebar module
    Given there is an article with ID "46" that has a sidebar module configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=46"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar module displayed to the left or right of the content

  Scenario: Viewing an article with a related bottom banner
    Given there is an article with ID "47" that has a bottom banner configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=47"
    Then I should see the title of the article displayed on the page
    And I should see a bottom banner displayed below the content

  Scenario: Viewing an article with a related top banner
    Given there is an article with ID "48" that has a top banner configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=48"
    Then I should see the title of the article displayed on the page
    And I should see a top banner displayed above the content

  Scenario: Viewing an article with a related middle banner
    Given there is an article with ID "49" that has a middle banner configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=49"
    Then I should see the title of the article displayed on the page
    And I should see a middle banner displayed within the content

  Scenario: Viewing an article with a related footer banner
    Given there is an article with ID "50" that has a footer banner configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=50"
    Then I should see the title of the article displayed on the page
    And I should see a footer banner displayed at the bottom of the content

  Scenario: Viewing an article with a related header banner
    Given there is an article with ID "51" that has a header banner configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=51"
    Then I should see the title of the article displayed on the page
    And I should see a header banner displayed at the top of the content

  Scenario: Viewing an article with a related sidebar ad
    Given there is an article with ID "52" that has a sidebar ad configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=52"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar ad displayed to the left or right of the content

  Scenario: Viewing an article with a related pop-up ad
    Given there is an article with ID "53" that has a pop-up ad configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=53"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up ad displayed over the content

  Scenario: Viewing an article with a related sidebar news ticker
    Given there is an article with ID "54" that has a sidebar news ticker configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=54"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar news ticker displaying recent news items

  Scenario: Viewing an article with a related bottom ad
    Given there is an article with ID "55" that has a bottom ad configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=55"
    Then I should see the title of the article displayed on the page
    And I should see a bottom ad displayed below the content

  Scenario: Viewing an article with a related top ad
    Given there is an article with ID "56" that has a top ad configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=56"
    Then I should see the title of the article displayed on the page
    And I should see a top ad displayed above the content

  Scenario: Viewing an article with a related middle ad
    Given there is an article with ID "57" that has a middle ad configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=57"
    Then I should see the title of the article displayed on the page
    And I should see a middle ad displayed within the content

  Scenario: Viewing an article with a related footer ad
    Given there is an article with ID "58" that has a footer ad configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=58"
    Then I should see the title of the article displayed on the page
    And I should see a footer ad displayed at the bottom of the content

  Scenario: Viewing an article with a related header ad
    Given there is an article with ID "59" that has a header ad configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=59"
    Then I should see the title of the article displayed on the page
    And I should see a header ad displayed at the top of the content

  Scenario: Viewing an article with a related sidebar poll
    Given there is an article with ID "60" that has a sidebar poll configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=60"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar poll displaying current poll options

  Scenario: Viewing an article with a related pop-up poll
    Given there is an article with ID "61" that has a pop-up poll configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=61"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up poll displaying current poll options

  Scenario: Viewing an article with a related sidebar survey
    Given there is an article with ID "62" that has a sidebar survey configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=62"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar survey displaying current survey questions

  Scenario: Viewing an article with a related pop-up survey
    Given there is an article with ID "63" that has a pop-up survey configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=63"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up survey displaying current survey questions

  Scenario: Viewing an article with a related sidebar quiz
    Given there is an article with ID "64" that has a sidebar quiz configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=64"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar quiz displaying current quiz questions

  Scenario: Viewing an article with a related pop-up quiz
    Given there is an article with ID "65" that has a pop-up quiz configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=65"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up quiz displaying current quiz questions

  Scenario: Viewing an article with a related sidebar game
    Given there is an article with ID "66" that has a sidebar game configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=66"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar game embedded within the content

  Scenario: Viewing an article with a related pop-up game
    Given there is an article with ID "67" that has a pop-up game configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=67"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up game embedded within the content

  Scenario: Viewing an article with a related sidebar testimonial slider
    Given there is an article with ID "68" that has a sidebar testimonial slider configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=68"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar testimonial slider displaying recent testimonials

  Scenario: Viewing an article with a related pop-up testimonial slider
    Given there is an article with ID "69" that has a pop-up testimonial slider configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=69"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up testimonial slider displaying recent testimonials

  Scenario: Viewing an article with a related sidebar case study slider
    Given there is an article with ID "70" that has a sidebar case study slider configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=70"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar case study slider displaying recent case studies

  Scenario: Viewing an article with a related pop-up case study slider
    Given there is an article with ID "71" that has a pop-up case study slider configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=71"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up case study slider displaying recent case studies

  Scenario: Viewing an article with a related sidebar blog post slider
    Given there is an article with ID "72" that has a sidebar blog post slider configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=72"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar blog post slider displaying recent blog posts

  Scenario: Viewing an article with a related pop-up blog post slider
    Given there is an article with ID "73" that has a pop-up blog post slider configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=73"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up blog post slider displaying recent blog posts

  Scenario: Viewing an article with a related sidebar news slider
    Given there is an article with ID "74" that has a sidebar news slider configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=74"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar news slider displaying recent news items

  Scenario: Viewing an article with a related pop-up news slider
    Given there is an article with ID "75" that has a pop-up news slider configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=75"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up news slider displaying recent news items

  Scenario: Viewing an article with a related sidebar video player
    Given there is an article with ID "76" that has a sidebar video player configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=76"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar video player displaying recent videos

  Scenario: Viewing an article with a related pop-up video player
    Given there is an article with ID "77" that has a pop-up video player configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=77"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up video player displaying recent videos

  Scenario: Viewing an article with a related sidebar podcast player
    Given there is an article with ID "78" that has a sidebar podcast player configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=78"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar podcast player displaying recent podcasts

  Scenario: Viewing an article with a related pop-up podcast player
    Given there is an article with ID "79" that has a pop-up podcast player configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=79"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up podcast player displaying recent podcasts

  Scenario: Viewing an article with a related sidebar audio player
    Given there is an article with ID "80" that has a sidebar audio player configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=80"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar audio player displaying recent audio files

  Scenario: Viewing an article with a related pop-up audio player
    Given there is an article with ID "81" that has a pop-up audio player configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=81"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up audio player displaying recent audio files

  Scenario: Viewing an article with a related sidebar document viewer
    Given there is an article with ID "82" that has a sidebar document viewer configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=82"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar document viewer displaying recent documents

  Scenario: Viewing an article with a related pop-up document viewer
    Given there is an article with ID "83" that has a pop-up document viewer configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=83"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up document viewer displaying recent documents

  Scenario: Viewing an article with a related sidebar infographic viewer
    Given there is an article with ID "84" that has a sidebar infographic viewer configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=84"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar infographic viewer displaying recent infographics

  Scenario: Viewing an article with a related pop-up infographic viewer
    Given there is an article with ID "85" that has a pop-up infographic viewer configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=85"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up infographic viewer displaying recent infographics

  Scenario: Viewing an article with a related sidebar event calendar
    Given there is an article with ID "86" that has a sidebar event calendar configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=86"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar event calendar displaying upcoming events

  Scenario: Viewing an article with a related pop-up event calendar
    Given there is an article with ID "87" that has a pop-up event calendar configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=87"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up event calendar displaying upcoming events

  Scenario: Viewing an article with a related sidebar weather widget
    Given there is an article with ID "88" that has a sidebar weather widget configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=88"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar weather widget displaying current weather information

  Scenario: Viewing an article with a related pop-up weather widget
    Given there is an article with ID "89" that has a pop-up weather widget configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=89"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up weather widget displaying current weather information

  Scenario: Viewing an article with a related sidebar stock ticker
    Given there is an article with ID "90" that has a sidebar stock ticker configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=90"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar stock ticker displaying current stock prices

  Scenario: Viewing an article with a related pop-up stock ticker
    Given there is an article with ID "91" that has a pop-up stock ticker configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=91"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up stock ticker displaying current stock prices

  Scenario: Viewing an article with a related sidebar cryptocurrency tracker
    Given there is an article with ID "92" that has a sidebar cryptocurrency tracker configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=92"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar cryptocurrency tracker displaying current cryptocurrency prices

  Scenario: Viewing an article with a related pop-up cryptocurrency tracker
    Given there is an article with ID "93" that has a pop-up cryptocurrency tracker configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=93"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up cryptocurrency tracker displaying current cryptocurrency prices

  Scenario: Viewing an article with a related sidebar currency converter
    Given there is an article with ID "94" that has a sidebar currency converter configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=94"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar currency converter allowing users to convert currencies

  Scenario: Viewing an article with a related pop-up currency converter
    Given there is an article with ID "95" that has a pop-up currency converter configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=95"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up currency converter allowing users to convert currencies

  Scenario: Viewing an article with a related sidebar calculator
    Given there is an article with ID "96" that has a sidebar calculator configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=96"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar calculator allowing users to perform calculations

  Scenario: Viewing an article with a related pop-up calculator
    Given there is an article with ID "97" that has a pop-up calculator configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=97"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up calculator allowing users to perform calculations

  Scenario: Viewing an article with a related sidebar clock
    Given there is an article with ID "98" that has a sidebar clock configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=98"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar clock displaying the current time

  Scenario: Viewing an article with a related pop-up clock
    Given there is an article with ID "99" that has a pop-up clock configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=99"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up clock displaying the current time

  Scenario: Viewing an article with a related sidebar countdown timer
    Given there is an article with ID "100" that has a sidebar countdown timer configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=100"
    Then I should see the title of the article displayed on the page
    And I should see a sidebar countdown timer displaying time until an event

  Scenario: Viewing an article with a related pop-up countdown timer
    Given there is an article with ID "101" that has a pop-up countdown timer configured in the database
    When I visit the URL "/index.php?route=cms/article&article_id=101"
    Then I should see the title of the article displayed on the page
    And I should see a pop-up countdown timer displaying time until an event
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/cms/article.php
# ==========================================

```gherkin
Feature: Article Page Functionality

  Scenario: Displaying an article when article_id is provided
    Given I navigate to the article page with valid article_id
    Then the title of the page should be set to the meta_title of the article
    And the description of the page should be set to the meta_description of the article
    And the keywords of the page should be set to the meta_keyword of the article
    And the heading title on the page should match the name of the article
    And the image on the page should correspond to the article's image if available
    And the description content should match the decoded description of the article
    And the author name should be displayed on the page
    And the date added should be formatted in short format and display correctly
    And tags should be listed with links if available
    And comments section should be visible if comment status is enabled
    And a continue link should be present leading back to the topic list

  Scenario: Handling non-existent article_id
    Given I navigate to the article page with an invalid or non-existent article_id
    Then I should be redirected to the not found error page

  Scenario: Displaying breadcrumbs for an article within a topic
    Given I navigate to the article page with both valid article_id and topic_id
    Then the breadcrumb trail should include Home, Blog, Topic name, and Article name as links
    And clicking on any link in the breadcrumb trail should take me to the respective page

  Scenario: Displaying breadcrumbs for an article without a topic
    Given I navigate to the article page with a valid article_id but no topic_id
    Then the breadcrumb trail should include Home and Blog, followed by Article name as links

  Scenario: Including search parameters in breadcrumb links when present
    Given I navigate to the article page with additional parameters like search and tag
    Then the breadcrumb links should maintain these parameters for proper navigation context

  Scenario: Comment section visibility based on configuration
    Given comment status is enabled in the configuration
    When I view an article page
    Then the comments section should be visible
    And it should display the total number of top-level comments

  Scenario: Comment section hidden when not configured
    Given comment status is disabled in the configuration
    When I view an article page
    Then the comments section should not be visible

  Scenario: Author filter link functionality
    Given an article has an author specified
    When I click on the author name link
    Then it should take me to the topic listing filtered by that author

  Scenario: Tag links functionality
    Given an article has tags specified
    When I click on any tag link
    Then it should take me to the topic listing filtered by that tag

  Scenario: Continue link functionality
    Given I am viewing an article with additional URL parameters like search or tag
    When I click on the continue link
    Then it should take me back to the topic listing while preserving the URL parameters

  Scenario: Handling missing or empty image for an article
    Given an article does not have an image specified or the image file is missing
    When I view the article page
    Then no image should be displayed on the page
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/api/subscription.php
# ==========================================

```gherkin
Feature: API Subscription Management
  As an API consumer,
  I want to manage subscriptions through the Opencart API,
  So that I can automate subscription processes in my application.

Scenario Outline: Retrieve Subscription Details
  Given I am authenticated with a valid API key
  And there is a subscription with ID "<subscription_id>"
  When I send a GET request to "/index.php?route=api/subscription/info&subscription_id=<subscription_id>"
  Then the response status code should be 200
  And the response should contain "subscription_id" equal to "<subscription_id>"
  And the response should contain "status" with one of the values: active, expired, cancelled

  Examples:
    | subscription_id |
    | 1               |
    | 2               |

Scenario Outline: Create a New Subscription
  Given I am authenticated with a valid API key
  And I have a request payload with valid subscription details:
    """
    {
      "product_id": "<product_id>",
      "customer_id": "<customer_id>",
      "start_date": "<start_date>",
      "end_date": "<end_date>"
    }
    """
  When I send a POST request to "/index.php?route=api/subscription/create" with the payload
  Then the response status code should be 201
  And the response should contain "subscription_id"
  And the response should contain "status" equal to "active"

  Examples:
    | product_id | customer_id | start_date       | end_date         |
    | 10         | 5           | 2023-10-01T00:00 | 2024-10-01T00:00 |

Scenario Outline: Update an Existing Subscription
  Given I am authenticated with a valid API key
  And there is a subscription with ID "<subscription_id>"
  And I have a request payload with updated details:
    """
    {
      "end_date": "<new_end_date>",
      "status": "<new_status>"
    }
    """
  When I send a PUT request to "/index.php?route=api/subscription/update&subscription_id=<subscription_id>" with the payload
  Then the response status code should be 200
  And the response should contain "end_date" equal to "<new_end_date>"
  And the response should contain "status" equal to "<new_status>"

  Examples:
    | subscription_id | new_end_date     | new_status |
    | 1               | 2025-10-01T00:00 | active     |

Scenario Outline: Delete a Subscription
  Given I am authenticated with a valid API key
  And there is a subscription with ID "<subscription_id>"
  When I send a DELETE request to "/index.php?route=api/subscription/delete&subscription_id=<subscription_id>"
  Then the response status code should be 204

  Examples:
    | subscription_id |
    | 1               |

Scenario: Attempt to Retrieve Non-Existent Subscription
  Given I am authenticated with a valid API key
  When I send a GET request to "/index.php?route=api/subscription/info&subscription_id=999"
  Then the response status code should be 404

Scenario: Attempt to Create Subscription with Invalid Product ID
  Given I am authenticated with a valid API key
  And I have a request payload with an invalid product ID:
    """
    {
      "product_id": "999",
      "customer_id": "5",
      "start_date": "2023-10-01T00:00",
      "end_date": "2024-10-01T00:00"
    }
    """
  When I send a POST request to "/index.php?route=api/subscription/create" with the payload
  Then the response status code should be 400

Scenario: Attempt to Update Subscription with Invalid Status
  Given I am authenticated with a valid API key
  And there is a subscription with ID "1"
  And I have a request payload with an invalid status:
    """
    {
      "end_date": "2025-10-01T00:00",
      "status": "invalid_status"
    }
    """
  When I send a PUT request to "/index.php?route=api/subscription/update&subscription_id=1" with the payload
  Then the response status code should be 400

Scenario: Attempt to Delete Non-Existent Subscription
  Given I am authenticated with a valid API key
  When I send a DELETE request to "/index.php?route=api/subscription/delete&subscription_id=999"
  Then the response status code should be 404

Scenario: Unauthenticated Access to Subscription Information
  Given I do not have a valid API key
  When I send a GET request to "/index.php?route=api/subscription/info&subscription_id=1"
  Then the response status code should be 401

Scenario: Unauthenticated Access to Subscription Creation
  Given I do not have a valid API key
  And I have a request payload with valid subscription details:
    """
    {
      "product_id": "10",
      "customer_id": "5",
      "start_date": "2023-10-01T00:00",
      "end_date": "2024-10-01T00:00"
    }
    """
  When I send a POST request to "/index.php?route=api/subscription/create" with the payload
  Then the response status code should be 401

Scenario: Unauthenticated Access to Subscription Update
  Given I do not have a valid API key
  And there is a subscription with ID "1"
  And I have a request payload with updated details:
    """
    {
      "end_date": "2025-10-01T00:00",
      "status": "cancelled"
    }
    """
  When I send a PUT request to "/index.php?route=api/subscription/update&subscription_id=1" with the payload
  Then the response status code should be 401

Scenario: Unauthenticated Access to Subscription Deletion
  Given I do not have a valid API key
  When I send a DELETE request to "/index.php?route=api/subscription/delete&subscription_id=1"
  Then the response status code should be 401
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/api/subscription.php
# ==========================================

```gherkin
Feature: Subscription API Functionality

  Scenario: Index should return error if no call parameter is provided
    Given the API endpoint /api/subscription.php is accessed without any parameters
    When the request is made
    Then the response status code should be 200
    And the response body should contain JSON with an "error" key indicating a missing call

  Scenario: Index should handle 'cart' call correctly
    Given the API endpoint /api/subscription.php?call=cart is accessed
    When the request is made
    Then the response status code should be 200
    And the response body should contain JSON with cart information or an error message

  Scenario: Index should handle 'product_add' call correctly
    Given the API endpoint /api/subscription.php?call=product_add is accessed
    When the request is made with valid product data in POST
    Then the response status code should be 200
    And the response body should contain JSON with updated cart information or an error message

  Scenario: Index should handle 'shipping_methods' call correctly
    Given the API endpoint /api/subscription.php?call=shipping_methods is accessed
    When the request is made
    Then the response status code should be 200
    And the response body should contain JSON with available shipping methods or an error message

  Scenario: Index should handle 'payment_methods' call correctly
    Given the API endpoint /api/subscription.php?call=payment_methods is accessed
    When the request is made
    Then the response status code should be 200
    And the response body should contain JSON with available payment methods or an error message

  Scenario: Index should handle 'confirm' call correctly with valid subscription data
    Given the API endpoint /api/subscription.php?call=confirm is accessed
    When the request is made with valid customer and subscription data in POST
    Then the response status code should be 200
    And the response body should contain JSON with a success message indicating successful subscription

  Scenario: Index should handle 'history_add' call correctly with valid history data
    Given the API endpoint /api/subscription.php?call=history_add is accessed
    When the request is made with valid subscription ID, status ID, comment and notify flag in POST
    Then the response status code should be 200
    And the response body should contain JSON with a success message indicating successful history addition

  Scenario: getCart should return error if customer login fails
    Given the API endpoint /api/subscription.php?call=cart is accessed
    When the request is made with invalid customer ID in POST
    Then the response status code should be 200
    And the response body should contain JSON with an "error" key indicating a failed customer login

  Scenario: getShippingMethods should return error if payment address setup fails
    Given the API endpoint /api/subscription.php?call=shipping_methods is accessed
    When the request is made with invalid payment address ID in POST
    Then the response status code should be 200
    And the response body should contain JSON with an "error" key indicating a failed payment address setup

  Scenario: getPaymentMethods should return error if shipping address setup fails
    Given the API endpoint /api/subscription.php?call=payment_methods is accessed
    When the request is made with invalid shipping address ID in POST
    Then the response status code should be 200
    And the response body should contain JSON with an "error" key indicating a failed shipping address setup

  Scenario: confirm should return error if subscription plan does not exist
    Given the API endpoint /api/subscription.php?call=confirm is accessed
    When the request is made with invalid subscription plan ID in POST
    Then the response status code should be 200
    And the response body should contain JSON with an "error" key indicating a non-existent subscription plan

  Scenario: confirm should return error if cart has no products
    Given the API endpoint /api/subscription.php?call=confirm is accessed
    When the request is made with empty cart
    Then the response status code should be 200
    And the response body should contain JSON with an "error" key indicating a product absence in the cart

  Scenario: confirm should return error if payment method setup fails
    Given the API endpoint /api/subscription.php?call=confirm is accessed
    When the request is made without setting up payment method
    Then the response status code should be 200
    And the response body should contain JSON with an "error" key indicating a failed payment method setup

  Scenario: addHistory should return error if subscription does not exist
    Given the API endpoint /api/subscription.php?call=history_add is accessed
    When the request is made with invalid subscription ID in POST
    Then the response status code should be 200
    And the response body should contain JSON with an "error" key indicating a non-existent subscription
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/api/payment_method.php
# ==========================================

```gherkin
Feature: Payment Method API for OpenCart Catalog

  Background:
    Given I have an instance of OpenCart running
    And the Opencart\catalog\controller\api\payment_method.php file is updated with the latest logic
    And I am authenticated to use the API endpoint

  Scenario Outline: Retrieve available payment methods
    When I send a GET request to "/index.php?route=api/payment_method&session=<session_token>"
    Then I should receive a JSON response containing "success"
    And the "payment_methods" array should contain "<payment_method_name>"

    Examples:
      | payment_method_name |
      | paypal              |
      | bank_transfer       |

  Scenario: Retrieve available payment methods with no active payment method
    When I send a GET request to "/index.php?route=api/payment_method&session=<session_token>"
    Then I should receive a JSON response containing "success"
    And the "payment_methods" array should be empty

  Scenario: Attempt to retrieve payment methods without session token
    When I send a GET request to "/index.php?route=api/payment_method"
    Then I should receive a JSON response containing "error"
    And the "error" message should be "Session has expired or you have not logged in"

  Scenario: Attempt to retrieve payment methods with an invalid session token
    When I send a GET request to "/index.php?route=api/payment_method&session=<invalid_session_token>"
    Then I should receive a JSON response containing "error"
    And the "error" message should be "Session has expired or you have not logged in"

  Scenario: Retrieve available payment methods for a specific address
    Given I have an address ID <address_id>
    When I send a GET request to "/index.php?route=api/payment_method&session=<session_token>&address_id=<address_id>"
    Then I should receive a JSON response containing "success"
    And the "payment_methods" array should contain "<payment_method_name>"

    Examples:
      | address_id | payment_method_name |
      | 1          | paypal              |
      | 2          | bank_transfer       |

  Scenario: Retrieve available payment methods with invalid address ID
    Given I have an invalid address ID <invalid_address_id>
    When I send a GET request to "/index.php?route=api/payment_method&session=<session_token>&address_id=<invalid_address_id>"
    Then I should receive a JSON response containing "error"
    And the "error" message should be "Invalid address"

  Scenario: Retrieve available payment methods with disabled payment method
    Given the "<payment_method_name>" is disabled in OpenCart settings
    When I send a GET request to "/index.php?route=api/payment_method&session=<session_token>"
    Then I should receive a JSON response containing "success"
    And the "payment_methods" array should not contain "<payment_method_name>"

    Examples:
      | payment_method_name |
      | cash_on_delivery  |
```

This Gherkin document covers various scenarios for testing the `payment_method.php` file, focusing on retrieving available payment methods, handling invalid sessions, and considering disabled payment methods.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/api/payment_method.php
# ==========================================

```gherkin
Feature: Payment Method API Tests

  Scenario: Attempt to set payment method without customer data
    Given there is no customer data in the session
    When I call the index action of PaymentMethod controller
    Then I should receive an error indicating that customer data does not exist

  Scenario: Attempt to set payment method with empty cart
    Given there is valid customer data in the session
    And the cart is empty
    When I call the index action of PaymentMethod controller
    Then I should receive an error indicating that the cart has no products

  Scenario: Attempt to set payment method without shipping address when required
    Given there is valid customer data in the session
    And the cart contains products requiring shipping
    And there is no shipping address in the session
    When I call the index action of PaymentMethod controller
    Then I should receive an error indicating that a shipping address is required

  Scenario: Attempt to set payment method without shipping method when required
    Given there is valid customer data in the session
    And the cart contains products requiring shipping
    And there is a valid shipping address in the session
    And there is no shipping method in the session
    When I call the index action of PaymentMethod controller
    Then I should receive an error indicating that a shipping method is required

  Scenario: Attempt to set payment method without payment address when required
    Given there is valid customer data in the session
    And the cart contains products requiring payment address
    And the configuration requires a payment address
    And there is no payment address in the session
    When I call the index action of PaymentMethod controller
    Then I should receive an error indicating that a payment address is required

  Scenario: Successfully set payment method with all required data present
    Given there is valid customer data in the session
    And the cart contains products requiring shipping and payment address
    And there are valid shipping address and method in the session
    And there is a valid payment address in the session if required by configuration
    When I call the index action of PaymentMethod controller with valid payment method details
    Then I should receive a success message indicating that the payment method was set

  Scenario: Attempt to get payment methods without customer data
    Given there is no customer data in the session
    When I call the getPaymentMethods action of PaymentMethod controller
    Then I should receive an error indicating that customer data does not exist

  Scenario: Attempt to get payment methods with empty cart
    Given there is valid customer data in the session
    And the cart is empty
    When I call the getPaymentMethods action of PaymentMethod controller
    Then I should receive an error indicating that the cart has no products

  Scenario: Attempt to get payment methods without shipping address when required
    Given there is valid customer data in the session
    And the cart contains products requiring shipping
    And there is no shipping address in the session
    When I call the getPaymentMethods action of PaymentMethod controller
    Then I should receive an error indicating that a shipping address is required

  Scenario: Attempt to get payment methods without shipping method when required
    Given there is valid customer data in the session
    And the cart contains products requiring shipping
    And there is a valid shipping address in the session
    And there is no shipping method in the session
    When I call the getPaymentMethods action of PaymentMethod controller
    Then I should receive an error indicating that a shipping method is required

  Scenario: Attempt to get payment methods without payment address when required
    Given there is valid customer data in the session
    And the cart contains products requiring payment address
    And the configuration requires a payment address
    And there is no payment address in the session
    When I call the getPaymentMethods action of PaymentMethod controller
    Then I should receive an error indicating that a payment address is required

  Scenario: Successfully get available payment methods with all required data present and no available methods
    Given there is valid customer data in the session
    And the cart contains products requiring shipping and payment address
    And there are valid shipping address and method in the session
    And there is a valid payment address in the session if required by configuration
    When I call the getPaymentMethods action of PaymentMethod controller with no available payment methods
    Then I should receive an error indicating that there are no payment methods available

  Scenario: Successfully get available payment methods with all required data present and available methods
    Given there is valid customer data in the session
    And the cart contains products requiring shipping and payment address
    And there are valid shipping address and method in the session
    And there is a valid payment address in the session if required by configuration
    When I call the getPaymentMethods action of PaymentMethod controller with available payment methods
    Then I should receive a list of available payment methods
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/api/cart.php
# ==========================================

```gherkin

Feature: API Cart Management
  As an external system interacting with OpenCart's API,
  I want to manage the shopping cart through the /api/cart endpoint,
  So that I can add, update, remove items from the cart programmatically.

Scenario Outline: Add a product to the cart
  Given the user has provided valid API credentials
  And the user sends a POST request to "/api/cart" with the following details:
    | key       | value          |
    | product_id| <product_id>   |
    | quantity  | <quantity>     |
  When the server processes the request
  Then the response status code should be 201 Created
  And the response body should contain a message indicating success
  Examples:
    | product_id | quantity |
    | 1          | 2        |

Scenario Outline: Add an invalid product to the cart
  Given the user has provided valid API credentials
  And the user sends a POST request to "/api/cart" with the following details:
    | key       | value          |
    | product_id| <product_id>   |
    | quantity  | <quantity>     |
  When the server processes the request
  Then the response status code should be 400 Bad Request
  And the response body should contain a message indicating that the product does not exist
  Examples:
    | product_id | quantity |
    | 999        | 1        |

Scenario Outline: Update an item's quantity in the cart
  Given the user has provided valid API credentials
  And the product with ID <product_id> is already in the cart
  And the user sends a PUT request to "/api/cart/<product_id>" with the following details:
    | key       | value          |
    | quantity  | <new_quantity> |
  When the server processes the request
  Then the response status code should be 200 OK
  And the response body should contain a message indicating success
  Examples:
    | product_id | new_quantity |
    | 1          | 5            |

Scenario Outline: Update an item's quantity to zero in the cart
  Given the user has provided valid API credentials
  And the product with ID <product_id> is already in the cart
  And the user sends a PUT request to "/api/cart/<product_id>" with the following details:
    | key       | value          |
    | quantity  | <new_quantity> |
  When the server processes the request
  Then the response status code should be 204 No Content
  And the product should be removed from the cart
  Examples:
    | product_id | new_quantity |
    | 1          | 0            |

Scenario Outline: Remove an item from the cart
  Given the user has provided valid API credentials
  And the product with ID <product_id> is already in the cart
  And the user sends a DELETE request to "/api/cart/<product_id>"
  When the server processes the request
  Then the response status code should be 204 No Content
  And the product should be removed from the cart
  Examples:
    | product_id |
    | 1          |

Scenario Outline: Remove an item that does not exist in the cart
  Given the user has provided valid API credentials
  And the product with ID <product_id> is NOT in the cart
  And the user sends a DELETE request to "/api/cart/<product_id>"
  When the server processes the request
  Then the response status code should be 404 Not Found
  And the response body should contain a message indicating that the product was not found in the cart
  Examples:
    | product_id |
    | 999        |

Scenario: Retrieve items from the cart
  Given the user has provided valid API credentials
  When the user sends a GET request to "/api/cart"
  Then the response status code should be 200 OK
  And the response body should contain a list of products in the cart with their quantities

```

This Gherkin script provides detailed scenarios for testing various functionalities related to the shopping cart management via OpenCart's API, focusing specifically on the updated `opencart/upload/catalog/controller/api/cart.php` file.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/api/cart.php
# ==========================================

```gherkin
Feature: Cart API Functionality Testing

  Background:
    Given I have an OpenCart environment set up
    And the cart controller is updated as per the latest changes in opencart/upload/catalog/controller/api/cart.php

  Scenario Outline: Adding a single product to the cart with valid details
    Given I send a POST request to "/index.php?route=api/cart/addProduct"
    And the request body contains:
      """
      {
        "product_id": <product_id>,
        "quantity": <quantity>,
        "option": {},
        "subscription_plan_id": 0
      }
      """
    When I receive the response
    Then the response status code should be 200
    And the response body should contain:
      """
      {
        "success": "<success_message>"
      }
      """

    Examples:
      | product_id | quantity | success_message                        |
      | 1          | 2        | Product successfully added to cart.    |

  Scenario Outline: Adding multiple products to the cart with valid details
    Given I send a POST request to "/index.php?route=api/cart/index"
    And the request body contains:
      """
      {
        "product": [
          {
            "product_id": <product_id_1>,
            "quantity": <quantity_1>,
            "option": {},
            "subscription_plan_id": 0
          },
          {
            "product_id": <product_id_2>,
            "quantity": <quantity_2>,
            "option": {},
            "subscription_plan_id": 0
          }
        ]
      }
      """
    When I receive the response
    Then the response status code should be 200
    And the response body should contain:
      """
      {
        "success": "<success_message>"
      }
      """

    Examples:
      | product_id_1 | quantity_1 | product_id_2 | quantity_2 | success_message                        |
      | 1            | 2          | 2            | 3          | Products successfully added to cart.   |

  Scenario Outline: Adding a product with invalid product ID
    Given I send a POST request to "/index.php?route=api/cart/addProduct"
    And the request body contains:
      """
      {
        "product_id": <invalid_product_id>,
        "quantity": 1,
        "option": {},
        "subscription_plan_id": 0
      }
      """
    When I receive the response
    Then the response status code should be 200
    And the response body should contain:
      """
      {
        "error": {
          "warning": "<error_message>"
        }
      }
      """

    Examples:
      | invalid_product_id | error_message                    |
      | 999                | Error: Product could not be found. |

  Scenario Outline: Adding a product with insufficient stock
    Given I send a POST request to "/index.php?route=api/cart/addProduct"
    And the request body contains:
      """
      {
        "product_id": <product_id>,
        "quantity": <insufficient_quantity>,
        "option": {},
        "subscription_plan_id": 0
      }
      """
    When I receive the response
    Then the response status code should be 200
    And the response body should contain:
      """
      {
        "error": {
          "product_0_product": "<stock_error_message>"
        }
      }
      """

    Examples:
      | product_id | insufficient_quantity | stock_error_message                        |
      | 1          | 999                   | Error: Product out of stock.               |

  Scenario Outline: Adding a product with invalid option
    Given I send a POST request to "/index.php?route=api/cart/addProduct"
    And the request body contains:
      """
      {
        "product_id": <product_id>,
        "quantity": 1,
        "option": { "<invalid_option_id>": "some_value" },
        "subscription_plan_id": 0
      }
      """
    When I receive the response
    Then the response status code should be 200
    And the response body should contain:
      """
      {
        "error": {
          "option_<invalid_option_id>": "<option_error_message>"
        }
      }
      """

    Examples:
      | product_id | invalid_option_id | option_error_message             |
      | 1          | 999               | Error: Option is not valid.      |

  Scenario Outline: Adding a product with required options not provided
    Given I send a POST request to "/index.php?route=api/cart/addProduct"
    And the request body contains:
      """
      {
        "product_id": <product_id>,
        "quantity": 1,
        "option": {},
        "subscription_plan_id": 0
      }
      """
    When I receive the response
    Then the response status code should be 200
    And the response body should contain:
      """
      {
        "error": {
          "option_<required_option_id>": "<required_error_message>"
        }
      }
      """

    Examples:
      | product_id | required_option_id | required_error_message                            |
      | 1          | 2                   | Error: Option '%s' is required!.                 |

  Scenario Outline: Adding a subscription plan to a valid product
    Given I send a POST request to "/index.php?route=api/cart/addProduct"
    And the request body contains:
      """
      {
        "product_id": <product_id>,
        "quantity": 1,
        "option": {},
        "subscription_plan_id": <valid_subscription_plan_id>
      }
      """
    When I receive the response
    Then the response status code should be 200
    And the response body should contain:
      """
      {
        "success": "<success_message>"
      }
      """

    Examples:
      | product_id | valid_subscription_plan_id | success_message                        |
      | 1          | 3                          | Product successfully added to cart.    |

  Scenario Outline: Adding a subscription plan that is not available for the product
    Given I send a POST request to "/index.php?route=api/cart/addProduct"
    And the request body contains:
      """
      {
        "product_id": <product_id>,
        "quantity": 1,
        "option": {},
        "subscription_plan_id": <invalid_subscription_plan_id>
      }
      """
    When I receive the response
    Then the response status code should be 200
    And the response body should contain:
      """
      {
        "error": {
          "product_0_subscription": "<subscription_error_message>"
        }
      }
      """

    Examples:
      | product_id | invalid_subscription_plan_id | subscription_error_message                    |
      | 1          | 999                        | Error: Subscription plan is not valid for this product. |

  Scenario: Retrieving products in the cart
    Given I have products added to my cart
    When I send a GET request to "/index.php?route=api/cart/getProducts"
    Then the response status code should be 200
    And the response body should contain an array of product details

  Scenario: Retrieving totals in the cart
    Given I have products added to my cart
    When I send a GET request to "/index.php?route=api/cart/getTotals"
    Then the response status code should be 200
    And the response body should contain an array of total details
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/api/shipping_method.php
# ==========================================

```gherkin

Feature: Shipping Method API Functionalities
  As an external system interacting with OpenCart's API,
  I want to retrieve shipping methods for orders,
  So that I can display available shipping options to customers.

  Background:
    Given the Opencart instance is running and accessible
    And the API endpoint /api/shipping_method is enabled
    And there are valid session tokens and API keys configured

  Scenario: Retrieve Shipping Methods with Valid Parameters
    Given I have a valid API request with parameters: {cart_id, address_id}
    When I send a GET request to /api/shipping_method
    Then the response status code should be 200
    And the response body should contain an array of shipping methods
    And each shipping method in the array should have properties: "code", "title", and "quote"

  Scenario: Retrieve Shipping Methods with Missing Cart ID
    Given I have a valid API request with parameters missing: {cart_id}
    When I send a GET request to /api/shipping_method
    Then the response status code should be 400
    And the response body should contain an error message indicating that cart_id is required

  Scenario: Retrieve Shipping Methods with Missing Address ID
    Given I have a valid API request with parameters missing: {address_id}
    When I send a GET request to /api/shipping_method
    Then the response status code should be 400
    And the response body should contain an error message indicating that address_id is required

  Scenario: Retrieve Shipping Methods for Non-existent Cart ID
    Given I have a valid API request with a non-existent cart_id parameter
    When I send a GET request to /api/shipping_method
    Then the response status code should be 404
    And the response body should contain an error message indicating that the cart was not found

  Scenario: Retrieve Shipping Methods for Non-existent Address ID
    Given I have a valid API request with a non-existent address_id parameter
    When I send a GET request to /api/shipping_method
    Then the response status code should be 404
    And the response body should contain an error message indicating that the address was not found

  Scenario: Retrieve Shipping Methods for Empty Cart
    Given I have a valid API request with parameters {cart_id, address_id} where cart is empty
    When I send a GET request to /api/shipping_method
    Then the response status code should be 200
    And the response body should contain an empty array of shipping methods

  Scenario: Retrieve Shipping Methods when No Available Shipping Options
    Given I have a valid API request with parameters {cart_id, address_id} where no shipping options are available for the given address
    When I send a GET request to /api/shipping_method
    Then the response status code should be 200
    And the response body should contain an empty array of shipping methods

  Scenario: Retrieve Shipping Methods with Invalid API Key
    Given I have a valid API request but with an invalid API key
    When I send a GET request to /api/shipping_method
    Then the response status code should be 401
    And the response body should contain an error message indicating unauthorized access

  Scenario: Retrieve Shipping Methods when Session Expired
    Given I have a valid API request with an expired session token
    When I send a GET request to /api/shipping_method
    Then the response status code should be 401
    And the response body should contain an error message indicating unauthorized access

```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/api/shipping_method.php
# ==========================================

```gherkin
Feature: Shipping Method API Testing

  Scenario Outline: Validate customer data when getting shipping methods
    Given the cart has shipping required
    And the session data for "customer" is <customer>
    When I call the getShippingMethods endpoint
    Then the response should contain an error message "<error_message>"
  
    Examples:
      | customer  | error_message                         |
      |           | "Error: Customer data not found!"     |

  Scenario Outline: Validate shipping address when getting shipping methods
    Given the cart has shipping required
    And the session data for "customer" is set
    And the session data for "shipping_address" is <shipping_address>
    When I call the getShippingMethods endpoint
    Then the response should contain an error message "<error_message>"
  
    Examples:
      | shipping_address  | error_message                         |
      |                   | "Error: Shipping address not found!"  |

  Scenario: Successfully retrieve shipping methods when all validations pass
    Given the cart has shipping required
    And the session data for "customer" is set
    And the session data for "shipping_address" is valid
    When I call the getShippingMethods endpoint
    Then the response should contain a list of shipping methods

  Scenario Outline: Validate customer data when setting shipping method
    Given the cart has shipping required
    And the session data for "customer" is <customer>
    And the POST request contains shipping_method data
    When I call the index endpoint
    Then the response should contain an error message "<error_message>"
  
    Examples:
      | customer  | error_message                         |
      |           | "Error: Customer data not found!"     |

  Scenario Outline: Validate shipping address when setting shipping method
    Given the cart has shipping required
    And the session data for "customer" is set
    And the session data for "shipping_address" is <shipping_address>
    And the POST request contains shipping_method data
    When I call the index endpoint
    Then the response should contain an error message "<error_message>"
  
    Examples:
      | shipping_address  | error_message                         |
      |                   | "Error: Shipping address not found!"  |

  Scenario Outline: Validate required keys in shipping method data when setting shipping method
    Given the cart has shipping required
    And the session data for "customer" is set
    And the session data for "shipping_address" is valid
    And the POST request contains shipping_method data without <key>
    When I call the index endpoint
    Then the response should contain an error message "<error_message>"
  
    Examples:
      | key            | error_message                         |
      | name           | "Error: Invalid shipping method!"     |
      | code           | "Error: Invalid shipping method!"     |
      | cost           | "Error: Invalid shipping method!"     |
      | tax_class_id   | "Error: Invalid shipping method!"     |

  Scenario Outline: Validate cart does not have shipping requirement
    Given the cart <has_shipping>
    And the session data for "customer" is set
    And the session data for "shipping_address" is valid
    When I call the <endpoint> endpoint
    Then the response should contain an error message "<error_message>"
  
    Examples:
      | has_shipping | endpoint        | error_message                         |
      | false        | getShippingMethods | "Error: No shipping required!"     |
      | false        | index           | "Error: No shipping required!"       |

  Scenario: Successfully set shipping method when all validations pass
    Given the cart has shipping required
    And the session data for "customer" is set
    And the session data for "shipping_address" is valid
    And the POST request contains valid shipping_method data
    When I call the index endpoint
    Then the response should contain a success message "Success: Shipping method set successfully!"
    And the session data for "shipping_method" should be updated with correct details
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/api/order.php
# ==========================================

```gherkin

# Scenario Outline: Retrieve Order Details via API
Scenario: User retrieves details of an existing order using valid order ID
  Given the system has an existing order with ID <order_id>
  When the user sends a GET request to /api/order/info/<order_id> with valid API key
  Then the response status code should be 200
  And the response body should contain order details including customer name, total amount, and payment method

Scenario: User attempts to retrieve details of a non-existing order using invalid order ID
  Given the system does not have an order with ID <order_id>
  When the user sends a GET request to /api/order/info/<order_id> with valid API key
  Then the response status code should be 404
  And the response body should contain an error message indicating that the order was not found

# Scenario Outline: Update Order Status via API
Scenario: User updates the status of an existing order to 'Processed' using valid data
  Given the system has an existing order with ID <order_id> and current status as 'Pending'
  When the user sends a PUT request to /api/order/update/<order_id> with new status 'Processed' and valid API key
  Then the response status code should be 200
  And the response body should contain a success message indicating that the order status was updated

Scenario: User attempts to update the status of an non-existing order using invalid order ID
  Given the system does not have an order with ID <order_id>
  When the user sends a PUT request to /api/order/update/<order_id> with new status 'Processed' and valid API key
  Then the response status code should be 404
  And the response body should contain an error message indicating that the order was not found

# Scenario Outline: Add Order History via API
Scenario: User adds a history entry to an existing order using valid data
  Given the system has an existing order with ID <order_id>
  When the user sends a POST request to /api/order/history/<order_id> with comment 'Order shipped' and valid API key
  Then the response status code should be 201
  And the response body should contain a success message indicating that the history was added

Scenario: User attempts to add a history entry to a non-existing order using invalid order ID
  Given the system does not have an order with ID <order_id>
  When the user sends a POST request to /api/order/history/<order_id> with comment 'Order shipped' and valid API key
  Then the response status code should be 404
  And the response body should contain an error message indicating that the order was not found

# Scenario Outline: Delete Order via API
Scenario: User deletes an existing order using valid order ID
  Given the system has an existing order with ID <order_id>
  When the user sends a DELETE request to /api/order/delete/<order_id> with valid API key
  Then the response status code should be 200
  And the response body should contain a success message indicating that the order was deleted

Scenario: User attempts to delete a non-existing order using invalid order ID
  Given the system does not have an order with ID <order_id>
  When the user sends a DELETE request to /api/order/delete/<order_id> with valid API key
  Then the response status code should be 404
  And the response body should contain an error message indicating that the order was not found

# Scenario Outline: List Orders via API
Scenario: User retrieves a list of orders within a specified date range
  Given the system has multiple orders placed between <start_date> and <end_date>
  When the user sends a GET request to /api/order?filter_date_added=<start_date>-<end_date> with valid API key
  Then the response status code should be 200
  And the response body should contain a list of orders within the specified date range

Scenario: User attempts to retrieve a list of orders without providing any filters
  Given the system has multiple orders
  When the user sends a GET request to /api/order with valid API key
  Then the response status code should be 200
  And the response body should contain a paginated list of all existing orders

# Examples:
| order_id | start_date   | end_date     |
|----------|--------------|--------------|
| 100      | 2023-01-01   | 2023-01-31   |

```

This Gherkin block includes detailed scenarios to cover the likely functionalities of the updated `opencart/upload/catalog/controller/api/order.php` file, focusing on retrieving order details, updating order status, adding order history, deleting orders, and listing orders. Each scenario outlines the expected behavior for both valid and invalid inputs.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/api/order.php
# ==========================================

```gherkin
Feature: Order API Functionalities Testing

  Scenario Outline: Validate different calls in Order API
    Given I send a GET request to "/index.php?route=api/order" with query parameter "call=<call>"
    Then the response should be in JSON format
    And the response status code should be <status_code>
    Examples:
      | call            | status_code |
      | customer        | 200         |
      | cart            | 200         |
      | product_add     | 200         |
      | payment_address | 200         |
      | shipping_address| 200         |
      | shipping_method | 200         |
      | shipping_methods| 200         |
      | payment_method  | 200         |
      | payment_methods | 200         |
      | extension       | 200         |
      | affiliate       | 200         |
      | confirm         | 200         |
      | history_add     | 200         |
      | invalid_call    | 400         |

  Scenario: Test setting customer
    Given I send a GET request to "/index.php?route=api/order" with query parameter "call=customer"
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should include customer details

  Scenario: Test getting cart
    Given I send a GET request to "/index.php?route=api/order" with query parameter "call=cart"
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should include cart products and totals

  Scenario: Test adding product to cart
    Given I send a GET request to "/index.php?route=api/order" with query parameter "call=product_add"
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should include updated cart products and totals

  Scenario: Test setting payment address
    Given I send a GET request to "/index.php?route=api/order" with query parameter "call=payment_address"
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should include payment address details

  Scenario: Test setting shipping address
    Given I send a GET request to "/index.php?route=api/order" with query parameter "call=shipping_address"
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should include shipping address details

  Scenario: Test getting shipping methods
    Given I send a GET request to "/index.php?route=api/order" with query parameter "call=shipping_methods"
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should include available shipping methods

  Scenario: Test setting shipping method
    Given I send a GET request to "/index.php?route=api/order" with query parameter "call=shipping_method"
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should include selected shipping method details

  Scenario: Test getting payment methods
    Given I send a GET request to "/index.php?route=api/order" with query parameter "call=payment_methods"
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should include available payment methods

  Scenario: Test setting payment method
    Given I send a GET request to "/index.php?route=api/order" with query parameter "call=payment_method"
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should include selected payment method details

  Scenario: Test calling extension functionality without code specified
    Given I send a GET request to "/index.php?route=api/order" with query parameter "call=extension"
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should include total extensions details

  Scenario: Test calling extension functionality with specific code specified
    Given I send a GET request to "/index.php?route=api/order" with query parameters "call=extension&code=<valid_code>"
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should include details for the specified extension

  Scenario: Test setting affiliate
    Given I send a GET request to "/index.php?route=api/order" with query parameter "call=affiliate"
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should include affiliate details

  Scenario: Confirm order without customer data
    Given I send a POST request to "/index.php?route=api/order" with query parameter "call=confirm"
    And the request body does not include customer data
    Then the response should be in JSON format
    And the response status code should be 400
    And the response should include error message for missing customer data

  Scenario: Confirm order without products in cart
    Given I send a POST request to "/index.php?route=api/order" with query parameter "call=confirm"
    And the cart is empty
    Then the response should be in JSON format
    And the response status code should be 400
    And the response should include error message for no products

  Scenario: Confirm order successfully
    Given I send a POST request to "/index.php?route=api/order" with query parameter "call=confirm"
    And the cart includes valid products
    And all required addresses and methods are set
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should include order confirmation details
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/api/payment_address.php
# ==========================================

```gherkin
Feature: Payment Address API Endpoint Functionality

  Background:
    Given I have an instance of Opencart set up for testing
    And I am using the updated opencart/upload/catalog/controller/api/payment_address.php file
    And I have valid authentication tokens and session data for an authenticated user

  Scenario: Successfully retrieving payment address details
    When I send a GET request to /api/payment_address endpoint with valid session token
    Then the response status code should be 200 OK
    And the response body should contain the payment address details in JSON format
    And the JSON response should include fields such as "payment_firstname", "payment_lastname", and "payment_address_1"

  Scenario: Updating payment address with valid data
    When I send a POST request to /api/payment_address endpoint with valid session token and valid payment address data
    Then the response status code should be 200 OK
    And the response body should contain a success message indicating that the payment address was updated successfully

  Scenario: Attempting to update payment address without required fields
    When I send a POST request to /api/payment_address endpoint with valid session token and incomplete payment address data
    Then the response status code should be 400 Bad Request
    And the response body should contain error messages indicating which fields are missing or invalid

  Scenario: Attempting to retrieve payment address details without authentication
    When I send a GET request to /api/payment_address endpoint without a valid session token
    Then the response status code should be 401 Unauthorized
    And the response body should contain an error message indicating that authentication is required

  Scenario: Updating payment address with invalid data
    When I send a POST request to /api/payment_address endpoint with valid session token and invalid payment address data
    Then the response status code should be 400 Bad Request
    And the response body should contain error messages indicating which fields have invalid values

  Scenario: Attempting to retrieve payment address details for an unauthenticated user
    When I send a GET request to /api/payment_address endpoint with an expired session token
    Then the response status code should be 401 Unauthorized
    And the response body should contain an error message indicating that authentication is required

  Scenario: Handling server errors when retrieving payment address details
    Given the server encounters an internal error while processing the GET request to /api/payment_address endpoint
    When I send a GET request to /api/payment_address endpoint with valid session token
    Then the response status code should be 500 Internal Server Error
    And the response body should contain an error message indicating that a server error occurred

  Scenario: Handling server errors when updating payment address details
    Given the server encounters an internal error while processing the POST request to /api/payment_address endpoint
    When I send a POST request to /api/payment_address endpoint with valid session token and valid payment address data
    Then the response status code should be 500 Internal Server Error
    And the response body should contain an error message indicating that a server error occurred

```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/api/payment_address.php
# ==========================================

```gherkin
Feature: Payment Address API Functionalities

  Scenario Outline: User provides incomplete payment address information
    Given the user submits payment address details without <field>
    When the system processes the request
    Then the response should contain an error for <field> with message "<error_message>"
    
    Examples:
      | field               | error_message                  |
      | payment_firstname   | "First Name must be between 1 and 32 characters!" |
      | payment_lastname    | "Last Name must be between 1 and 32 characters!"  |
      | payment_address_1   | "Address 1 must be between 3 and 128 characters!" |
      | payment_city        | "City must be between 2 and 128 characters!"      |

  Scenario: User provides invalid postcode for a country that requires it
    Given the user submits payment address details with an invalid postcode for a country requiring it
    When the system processes the request
    Then the response should contain an error for 'payment_postcode' with message "Postcode must be between 2 and 10 characters!"

  Scenario: User provides valid postcode for a country that requires it
    Given the user submits payment address details with a valid postcode for a country requiring it
    When the system processes the request
    Then the response should not contain any errors

  Scenario: User provides invalid country ID
    Given the user submits payment address details with an invalid country ID
    When the system processes the request
    Then the response should contain an error for 'payment_country' with message "Please select a country!"

  Scenario: User provides valid country ID but no zone when required
    Given the user submits payment address details with a valid country ID that has zones but without selecting a zone
    When the system processes the request
    Then the response should contain an error for 'payment_zone' with message "Please select a region / state!"

  Scenario: User provides all valid payment address details including custom fields
    Given the user submits all required payment address details including valid custom fields
    When the system processes the request
    Then the response should not contain any errors
    And the session data 'payment_address' should be populated with the correct values

  Scenario: User sets an existing payment address ID
    Given the user provides a valid payment address ID that exists in their account
    When the system processes the request to set the address
    Then the response should not contain any errors
    And the session data 'payment_address' should be populated with the details of the provided address

  Scenario: User sets an invalid payment address ID
    Given the user provides a non-existing payment address ID
    When the system processes the request to set the address
    Then the response should contain an error with message "Payment Address does not exist!"
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/api/customer.php
# ==========================================

```gherkin

# Scenarios for Customer API Endpoints in OpenCart

Feature: Customer API - Register New Customer
  As an API consumer,
  I want to register a new customer using the API,
  So that they can access the store functionalities.

  Scenario Outline: Successfully registering a new customer with valid details
    Given I send a POST request to "/api/customer/register"
    And the request body contains:
      """
      {
        "firstname": "<firstname>",
        "lastname": "<lastname>",
        "email": "<email>",
        "telephone": "<telephone>",
        "password": "<password>",
        "confirm": "<confirm>"
      }
      """
    When I set the content type to "application/json"
    Then I should receive a response with status code 200
    And the response body should contain:
      """
      {
        "success": true,
        "message": "<success_message>"
      }
      """

  Examples:
    | firstname | lastname | email                  | telephone | password | confirm |
    | John      | Doe      | john.doe@example.com   | 123456789| Password123!| Password123! |

  Scenario: Registering a new customer with duplicate email
    Given I send a POST request to "/api/customer/register"
    And the request body contains:
      """
      {
        "firstname": "Jane",
        "lastname": "Doe",
        "email": "<existing_email>",
        "telephone": "987654321",
        "password": "Password456!",
        "confirm": "Password456!"
      }
      """
    When I set the content type to "application/json"
    Then I should receive a response with status code 400
    And the response body should contain:
      """
      {
        "error": true,
        "message": "<duplicate_email_error>"
      }
      """

# Feature: Customer API - Login Existing Customer

Feature: Customer API - Login Existing Customer
  As an API consumer,
  I want to log in an existing customer using the API,
  So that they can access their account details and make purchases.

  Scenario Outline: Successfully logging in an existing customer with valid credentials
    Given I send a POST request to "/api/customer/login"
    And the request body contains:
      """
      {
        "email": "<email>",
        "password": "<password>"
      }
      """
    When I set the content type to "application/json"
    Then I should receive a response with status code 200
    And the response body should contain:
      """
      {
        "success": true,
        "message": "<login_success_message>",
        "api_token": "<generated_api_token>"
      }
      """

  Examples:
    | email                  | password       |
    | john.doe@example.com   | Password123!   |

  Scenario: Logging in a customer with incorrect credentials
    Given I send a POST request to "/api/customer/login"
    And the request body contains:
      """
      {
        "email": "<existing_email>",
        "password": "IncorrectPassword!"
      }
      """
    When I set the content type to "application/json"
    Then I should receive a response with status code 401
    And the response body should contain:
      """
      {
        "error": true,
        "message": "<incorrect_credentials_error>"
      }
      """

# Feature: Customer API - Update Existing Customer

Feature: Customer API - Update Existing Customer
  As an API consumer,
  I want to update an existing customer's details using the API,
  So that they can keep their information current.

  Scenario Outline: Successfully updating an existing customer with valid details
    Given I send a PUT request to "/api/customer/update"
    And I include an authorization token "<valid_api_token>"
    And the request body contains:
      """
      {
        "firstname": "<updated_firstname>",
        "lastname": "<updated_lastname>",
        "email": "<updated_email>",
        "telephone": "<updated_telephone>"
      }
      """
    When I set the content type to "application/json"
    Then I should receive a response with status code 200
    And the response body should contain:
      """
      {
        "success": true,
        "message": "<update_success_message>"
      }
      """

  Examples:
    | valid_api_token | updated_firstname | updated_lastname | updated_email           | updated_telephone |
    | <token>         | John              | Smith            | john.smith@example.com  | 987654321         |

  Scenario: Updating a customer's details with an invalid token
    Given I send a PUT request to "/api/customer/update"
    And I include an authorization token "<invalid_api_token>"
    And the request body contains:
      """
      {
        "firstname": "John",
        "lastname": "Smith",
        "email": "john.smith@example.com",
        "telephone": "987654321"
      }
      """
    When I set the content type to "application/json"
    Then I should receive a response with status code 401
    And the response body should contain:
      """
      {
        "error": true,
        "message": "<invalid_token_error>"
      }
      """

# Feature: Customer API - Delete Existing Customer

Feature: Customer API - Delete Existing Customer
  As an API consumer,
  I want to delete an existing customer using the API,
  So that they can remove their account from the store.

  Scenario Outline: Successfully deleting an existing customer with valid token
    Given I send a DELETE request to "/api/customer/delete"
    And I include an authorization token "<valid_api_token>"
    When I set the content type to "application/json"
    Then I should receive a response with status code 200
    And the response body should contain:
      """
      {
        "success": true,
        "message": "<delete_success_message>"
      }
      """

  Examples:
    | valid_api_token |
    | <token>         |

  Scenario: Deleting a customer's account with an invalid token
    Given I send a DELETE request to "/api/customer/delete"
    And I include an authorization token "<invalid_api_token>"
    When I set the content type to "application/json"
    Then I should receive a response with status code 401
    And the response body should contain:
      """
      {
        "error": true,
        "message": "<invalid_token_error>"
      }
      """

# Feature: Customer API - Fetch Customer Details

Feature: Customer API - Fetch Customer Details
  As an API consumer,
  I want to fetch details of an existing customer using the API,
  So that I can retrieve and display their information.

  Scenario Outline: Successfully fetching an existing customer's details with valid token
    Given I send a GET request to "/api/customer/info"
    And I include an authorization token "<valid_api_token>"
    When I set the content type to "application/json"
    Then I should receive a response with status code 200
    And the response body should contain:
      """
      {
        "customer_id": <customer_id>,
        "firstname": "<firstname>",
        "lastname": "<lastname>",
        "email": "<email>",
        "telephone": "<telephone>"
      }
      """

  Examples:
    | valid_api_token |
    | <token>         |

  Scenario: Fetching a customer's details with an invalid token
    Given I send a GET request to "/api/customer/info"
    And I include an authorization token "<invalid_api_token>"
    When I set the content type to "application/json"
    Then I should receive a response with status code 401
    And the response body should contain:
      """
      {
        "error": true,
        "message": "<invalid_token_error>"
      }
      """

```

These Gherkin scenarios provide comprehensive coverage of typical functionalities and edge cases for customer management via API in OpenCart. Each scenario includes detailed steps, expected responses, and example data to ensure thorough testing of the new logic implemented in `opencart/upload/catalog/controller/api/customer.php`.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/api/customer.php
# ==========================================

```gherkin
Feature: Customer API Endpoint Testing

  Scenario Outline: Validate customer details when creating or updating a customer
    Given the customer endpoint is accessed via POST method
    And the following request payload is provided:
      | Field               | Value                      |
      | customer_id         | <customer_id>              |
      | customer_group_id   | <customer_group_id>        |
      | firstname           | <firstname>                |
      | lastname            | <lastname>                 |
      | email               | <email>                    |
      | telephone           | <telephone>                |
    When the request is processed
    Then the response should contain <expected_output>

    Examples:
      | customer_id | customer_group_id | firstname  | lastname | email                   | telephone | expected_output                                                                                                     |
      | 1           | 1                 | John       | Doe      | john.doe@example.com    | 123456789| {"success":"Customer updated successfully."}                                                                        |
      | 0           | 0                 | Jane       | Smith    | jane.smith@example.com  | 987654321| {"success":"Customer created successfully."}                                                                        |
      | 2           | 2                 |            | Doe      | john.doe@example.com    | 123456789| {"error":{"firstname":"First Name must be between 1 and 32 characters!"}}                                           |
      | 3           | 0                 | John       |          | john.doe@example.com    | 123456789| {"error":{"lastname":"Last Name must be between 1 and 32 characters!"}}                                            |
      | 4           | 3                 | John       | Doe      | invalid-email           | 123456789| {"error":{"email":"E-Mail Address does not appear to be valid!"}}                                                 |
      | 5           | 0                 | John       | Doe      | john.doe@example.com    |           | {"error":{"telephone":"Telephone must be between 3 and 32 characters!"}}                                          |
      | 6           | 4                 | John       | Doe      | jane.smith@example.com  | 987654321| {"error":{"customer_group":"Customer group does not exist!"}}                                                   |

  Scenario Outline: Validate custom fields during customer creation or update
    Given the customer endpoint is accessed via POST method
    And the following request payload is provided:
      | Field               | Value                      |
      | customer_id         | <customer_id>              |
      | customer_group_id   | <customer_group_id>        |
      | firstname           | John                       |
      | lastname            | Doe                        |
      | email               | john.doe@example.com       |
      | telephone           | 123456789                  |
      | custom_field        | {"<custom_field_id>":"<value>"}|
    When the request is processed
    Then the response should contain <expected_output>

    Examples:
      | customer_id | customer_group_id | custom_field_id | value       | expected_output                                                                                                     |
      | 7           | 5                 | 1               |             | {"error":{"custom_field_1":"Custom field CustomField1 required!"}}                                                |
      | 8           | 6                 | 2               | invalid     | {"error":{"custom_field_2":"CustomField2 does not match the expected format!"}}                                     |
      | 9           | 7                 | 3               | validValue  | {"success":"Customer updated successfully."}                                                                        |

  Scenario: Validate customer login upon successful update or creation
    Given the customer endpoint is accessed via POST method
    And the following request payload is provided:
      | Field               | Value                      |
      | customer_id         | 0                          |
      | customer_group_id   | 1                          |
      | firstname           | John                       |
      | lastname            | Doe                        |
      | email               | john.doe@example.com       |
      | telephone           | 123456789                  |
    When the request is processed
    Then the response should contain {"success":"Customer created successfully."}
    And the session data should be updated with:
      | Field               | Value                      |
      | customer_id         | <new_customer_id>          |
      | firstname           | John                       |
      | lastname            | Doe                        |
      | email               | john.doe@example.com       |
      | telephone           | 123456789                  |

  Scenario: Validate error response when customer does not exist
    Given the customer endpoint is accessed via POST method
    And the following request payload is provided:
      | Field               | Value                      |
      | customer_id         | 999                        |
      | customer_group_id   | 1                          |
      | firstname           | John                       |
      | lastname            | Doe                        |
      | email               | john.doe@example.com       |
      | telephone           | 123456789                  |
    When the request is processed
    Then the response should contain {"error":{"warning":"Customer does not exist!"}}

  Scenario: Validate error response when customer group does not exist
    Given the customer endpoint is accessed via POST method
    And the following request payload is provided:
      | Field               | Value                      |
      | customer_id         | 0                          |
      | customer_group_id   | 999                        |
      | firstname           | John                       |
      | lastname            | Doe                        |
      | email               | john.doe@example.com       |
      | telephone           | 123456789                  |
    When the request is processed
    Then the response should contain {"error":{"customer_group":"Customer group does not exist!"}}
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/api/affiliate.php
# ==========================================

```gherkin
# Scenarios for Affiliate API Controller Testing

Feature: Affiliate Registration via API
  As an affiliate,
  I want to register through the API,
  So that I can access affiliate functionalities.

  Scenario: Successful Affiliate Registration
    Given the affiliate registration endpoint is available
    When I send a POST request with valid affiliate details
    Then I should receive a success response code 200
    And the response should include an affiliate ID

  Scenario: Failed Affiliate Registration - Missing Required Fields
    Given the affiliate registration endpoint is available
    When I send a POST request without required fields
    Then I should receive a validation error response code 400
    And the response should contain error messages for missing fields

  Scenario: Failed Affiliate Registration - Invalid Email Format
    Given the affiliate registration endpoint is available
    When I send a POST request with an invalid email format
    Then I should receive a validation error response code 400
    And the response should contain an error message indicating invalid email format

Feature: Affiliate Login via API
  As an affiliate,
  I want to log in through the API,
  So that I can access my affiliate dashboard.

  Scenario: Successful Affiliate Login
    Given the affiliate login endpoint is available
    When I send a POST request with valid affiliate credentials
    Then I should receive a success response code 200
    And the response should include a session token

  Scenario: Failed Affiliate Login - Incorrect Password
    Given the affiliate login endpoint is available
    When I send a POST request with an incorrect password
    Then I should receive an authentication error response code 401
    And the response should contain an error message indicating invalid credentials

  Scenario: Failed Affiliate Login - Non-Existent Affiliate Account
    Given the affiliate login endpoint is available
    When I send a POST request with a non-existent affiliate email
    Then I should receive an authentication error response code 401
    And the response should contain an error message indicating invalid credentials

Feature: Retrieve Affiliate Details via API
  As an affiliate,
  I want to retrieve my details through the API,
  So that I can view and update my information.

  Scenario: Successful Retrieval of Affiliate Details
    Given the affiliate details retrieval endpoint is available
    And I am logged in with a valid session token
    When I send a GET request to fetch my details
    Then I should receive a success response code 200
    And the response should include all my affiliate information

  Scenario: Failed Retrieval of Affiliate Details - Unauthorized Access
    Given the affiliate details retrieval endpoint is available
    When I send a GET request without a valid session token
    Then I should receive an unauthorized error response code 401
    And the response should contain an error message indicating unauthorized access

Feature: Update Affiliate Information via API
  As an affiliate,
  I want to update my information through the API,
  So that my details remain current.

  Scenario: Successful Update of Affiliate Information
    Given the affiliate information update endpoint is available
    And I am logged in with a valid session token
    When I send a PUT request with updated affiliate information
    Then I should receive a success response code 200
    And the response should confirm that the details have been updated

  Scenario: Failed Update of Affiliate Information - Unauthorized Access
    Given the affiliate information update endpoint is available
    When I send a PUT request without a valid session token
    Then I should receive an unauthorized error response code 401
    And the response should contain an error message indicating unauthorized access

Feature: Request Commission Payment via API
  As an affiliate,
  I want to request a commission payment through the API,
  So that I can manage my earnings.

  Scenario: Successful Commission Payment Request
    Given the commission payment request endpoint is available
    And I am logged in with a valid session token
    When I send a POST request to request a commission payment
    Then I should receive a success response code 200
    And the response should confirm that the payment request has been submitted

  Scenario: Failed Commission Payment Request - Unauthorized Access
    Given the commission payment request endpoint is available
    When I send a POST request without a valid session token
    Then I should receive an unauthorized error response code 401
    And the response should contain an error message indicating unauthorized access
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/api/affiliate.php
# ==========================================

```gherkin
Feature: Affiliate API Testing

  Background:
    Given I have access to the Opencart API endpoint for affiliates
    And the affiliate.php file has been updated with the new logic

  Scenario: Retrieve information with a valid affiliate ID and order ID
    Given I set the request method to POST
    And I provide a valid affiliate_id as "123" in the request body
    And I have an existing order with an order_id stored in session data as "456"
    When I send a request to the affiliate API endpoint
    Then I should receive a successful response with a success message

  Scenario: Retrieve information without providing an affiliate ID
    Given I set the request method to POST
    And I do not provide an affiliate_id in the request body
    And I have an existing order with an order_id stored in session data as "456"
    When I send a request to the affiliate API endpoint
    Then I should receive a successful response with a success message

  Scenario: Retrieve information with an invalid affiliate ID and valid order ID
    Given I set the request method to POST
    And I provide an invalid affiliate_id as "0" in the request body
    And I have an existing order with an order_id stored in session data as "456"
    When I send a request to the affiliate API endpoint
    Then I should receive a response containing an error message about affiliate

  Scenario: Retrieve information with a valid affiliate ID and no order ID in session
    Given I set the request method to POST
    And I provide a valid affiliate_id as "123" in the request body
    And there is no order_id stored in session data
    When I send a request to the affiliate API endpoint
    Then I should receive a successful response with a success message

  Scenario: Retrieve information with a valid affiliate ID and an order without subtotal
    Given I set the request method to POST
    And I provide a valid affiliate_id as "123" in the request body
    And I have an existing order with an order_id stored in session data as "456"
    But the order does not contain a subtotal
    When I send a request to the affiliate API endpoint
    Then I should receive a response containing an error message about the order

  Scenario: Retrieve information without affiliate ID and no order ID in session
    Given I set the request method to POST
    And I do not provide an affiliate_id in the request body
    And there is no order_id stored in session data
    When I send a request to the affiliate API endpoint
    Then I should receive a successful response with a success message

  Scenario: Retrieve information with both valid affiliate ID and invalid order ID in session
    Given I set the request method to POST
    And I provide a valid affiliate_id as "123" in the request body
    And I have an existing order with an invalid order_id stored in session data as "0"
    When I send a request to the affiliate API endpoint
    Then I should receive a response containing an error message about the order

  Scenario: Retrieve information with both invalid affiliate ID and invalid order ID in session
    Given I set the request method to POST
    And I provide an invalid affiliate_id as "0" in the request body
    And I have an existing order with an invalid order_id stored in session data as "0"
    When I send a request to the affiliate API endpoint
    Then I should receive a response containing an error message about affiliate

  Scenario: Retrieve information with both valid affiliate ID and no subtotal in the order
    Given I set the request method to POST
    And I provide a valid affiliate_id as "123" in the request body
    And I have an existing order with an order_id stored in session data as "456"
    But the order does not contain a valid subtotal value
    When I send a request to the affiliate API endpoint
    Then I should receive a response containing an error message about the order
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/api/shipping_address.php
# ==========================================

```gherkin

Feature: Shipping Address API Endpoints
  As an API consumer,
  I want to interact with the shipping address endpoints,
  So that I can manage shipping addresses for orders.

Background:
  Given the Opencart API is running
  And the endpoint "/api/shipping_address" is accessible

Scenario Outline: Retrieve a shipping address by ID
  When I send a GET request to "/api/shipping_address?shipping_address_id=<shipping_address_id>"
  Then the response status code should be <status_code>
  And the response should contain the shipping address details with ID "<shipping_address_id>"

  Examples:
    | shipping_address_id | status_code |
    | 1                   | 200         |
    | 9999                | 404         |

Scenario Outline: Add a new shipping address
  Given I have a valid JSON payload for a new shipping address with <field_name> set to "<field_value>"
  When I send a POST request to "/api/shipping_address" with the following JSON:
    """
    {
      "customer_id": <customer_id>,
      "firstname": "<firstname>",
      "lastname": "<lastname>",
      "company": "<company>",
      "address_1": "<address_1>",
      "address_2": "<address_2>",
      "city": "<city>",
      "postcode": "<postcode>",
      "country_id": <country_id>,
      "zone_id": <zone_id>
    }
    """
  Then the response status code should be <status_code>
  And the response should contain the new shipping address details
  And the database should have a new entry in the shipping_address table with <field_name> set to "<field_value>"

  Examples:
    | customer_id | firstname | lastname | company | address_1       | address_2     | city      | postcode | country_id | zone_id | field_name | field_value   | status_code |
    | 1           | John      | Doe      |         | 123 Elm Street  |               | Anytown   | 12345    | 99        | 100     | firstname  | John          | 201         |
    | 1           | Jane      | Smith    | Acme Co | 456 Oak Avenue  | Suite 100     | Othertown | 67890    | 99        | 100     | company    | Acme Co       | 201         |

Scenario Outline: Edit an existing shipping address
  Given I have a valid JSON payload for updating a shipping address with <field_name> set to "<field_value>"
  When I send a PUT request to "/api/shipping_address?shipping_address_id=<shipping_address_id>" with the following JSON:
    """
    {
      "firstname": "<firstname>",
      "lastname": "<lastname>",
      "company": "<company>",
      "address_1": "<address_1>",
      "address_2": "<address_2>",
      "city": "<city>",
      "postcode": "<postcode>",
      "country_id": <country_id>,
      "zone_id": <zone_id>
    }
    """
  Then the response status code should be <status_code>
  And the response should contain the updated shipping address details
  And the database entry for shipping_address_id "<shipping_address_id>" should have <field_name> set to "<field_value>"

  Examples:
    | shipping_address_id | firstname   | lastname | company | address_1       | address_2     | city      | postcode | country_id | zone_id | field_name | field_value   | status_code |
    | 1                   | UpdatedJohn | Doe      |         | 789 Pine Street |               | Anytown   | 54321    | 99        | 100     | firstname  | UpdatedJohn | 200         |
    | 1                   | John        | Smith    | Acme Co | 123 Elm Street  | Suite 200     | Othertown | 67890    | 99        | 100     | address_2  | Suite 200   | 200         |

Scenario Outline: Delete a shipping address
  When I send a DELETE request to "/api/shipping_address?shipping_address_id=<shipping_address_id>"
  Then the response status code should be <status_code>
  And the database entry for shipping_address_id "<shipping_address_id>" should no longer exist

  Examples:
    | shipping_address_id | status_code |
    | 1                   | 204         |
    | 9999                | 404         |

Scenario Outline: Attempt to access a shipping address without authentication
  When I send a <http_method> request to "/api/shipping_address<optional_path>"
  Then the response status code should be 401
  And the response body should contain an error message indicating unauthorized access

  Examples:
    | http_method | optional_path                      |
    | GET         | ?shipping_address_id=1             |
    | POST        |                                    |
    | PUT         | ?shipping_address_id=1             |
    | DELETE      | ?shipping_address_id=1             |

Scenario Outline: Attempt to add a shipping address with missing required fields
  Given I have an incomplete JSON payload for a new shipping address with <missing_field> not provided
  When I send a POST request to "/api/shipping_address" with the following JSON:
    """
    {
      "customer_id": 1,
      "firstname": "<firstname>",
      "lastname": "<lastname>"
    }
    """
  Then the response status code should be 400
  And the response body should contain an error message indicating that <missing_field> is required

  Examples:
    | firstname   | lastname | missing_field |
    | John        |          | lastname      |
    |             | Doe      | firstname     |

Scenario Outline: Attempt to edit a shipping address with invalid data
  Given I have an invalid JSON payload for updating a shipping address with <invalid_field> set to "<invalid_value>"
  When I send a PUT request to "/api/shipping_address?shipping_address_id=1" with the following JSON:
    """
    {
      "firstname": "<firstname>",
      "<invalid_field>": "<invalid_value>"
    }
    """
  Then the response status code should be 400
  And the response body should contain an error message indicating that <invalid_field> is invalid

  Examples:
    | firstname   | invalid_field | invalid_value |
    | John        | country_id    | "abc"         |
    | Jane        | zone_id       | -1            |

Scenario Outline: Attempt to delete a shipping address with invalid ID
  When I send a DELETE request to "/api/shipping_address?shipping_address_id=<invalid_id>"
  Then the response status code should be 404
  And the response body should contain an error message indicating that the shipping address was not found

  Examples:
    | invalid_id |
    | -1         |
    | abc        |

Scenario Outline: Attempt to access a non-existent shipping address by ID
  When I send a GET request to "/api/shipping_address?shipping_address_id=<non_existent_id>"
  Then the response status code should be 404
  And the response body should contain an error message indicating that the shipping address was not found

  Examples:
    | non_existent_id |
    | 9999            |
    | 0               |

Scenario Outline: Attempt to modify a shipping address with unauthorized access rights
  Given I have a valid JSON payload for updating a shipping address
  And I am authenticated as a user without permission to update the shipping address with ID "<shipping_address_id>"
  When I send a PUT request to "/api/shipping_address?shipping_address_id=<shipping_address_id>" with the following JSON:
    """
    {
      "firstname": "<firstname>",
      "lastname": "<lastname>"
    }
    """
  Then the response status code should be 403
  And the response body should contain an error message indicating insufficient permissions

  Examples:
    | shipping_address_id | firstname   | lastname |
    | 1                   | UpdatedJohn | Doe      |

Scenario Outline: Attempt to delete a shipping address with unauthorized access rights
  Given I am authenticated as a user without permission to delete the shipping address with ID "<shipping_address_id>"
  When I send a DELETE request to "/api/shipping_address?shipping_address_id=<shipping_address_id>"
  Then the response status code should be 403
  And the response body should contain an error message indicating insufficient permissions

  Examples:
    | shipping_address_id |
    | 1                   |

Scenario Outline: Attempt to add a shipping address with invalid JSON payload
  Given I have an invalid JSON payload for a new shipping address
  When I send a POST request to "/api/shipping_address" with the following JSON:
    """
    <invalid_json>
    """
  Then the response status code should be 400
  And the response body should contain an error message indicating that the JSON is invalid

  Examples:
    | invalid_json      |
    | {"firstname": "John"|   # Missing closing brace
    | [1,2,3]           |

```



# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/api/shipping_address.php
# ==========================================

```gherkin
Feature: Shipping Address Validation and Storage

  Scenario Outline: Validate required shipping address fields
    Given I send a POST request to /index.php?route=api/shipping_address/index with the following data:
      | field              | value         |
      | <field>            | <value>       |
    When the response is received
    Then the response should contain an error for "<field>"
    And the error message should be "<error_message>"

    Examples:
      | field                | value | error_message                     |
      | shipping_firstname   |       | Error: First Name must be between 1 and 32 characters! |
      | shipping_lastname    |       | Error: Last Name must be between 1 and 32 characters! |
      | shipping_address_1   |       | Error: Address 1 must be between 3 and 128 characters! |
      | shipping_city        |       | Error: City must be between 2 and 128 characters! |

  Scenario Outline: Validate address fields with invalid length
    Given I send a POST request to /index.php?route=api/shipping_address/index with the following data:
      | field              | value         |
      | <field>            | <value>       |
    When the response is received
    Then the response should contain an error for "<field>"
    And the error message should be "<error_message>"

    Examples:
      | field                | value   | error_message                     |
      | shipping_firstname   | aaaaaa... (33 characters) | Error: First Name must be between 1 and 32 characters! |
      | shipping_lastname    | bbbbbb... (33 characters) | Error: Last Name must be between 1 and 32 characters! |
      | shipping_address_1   | ccccc... (129 characters) | Error: Address 1 must be between 3 and 128 characters! |
      | shipping_city        | dddd... (129 characters)  | Error: City must be between 2 and 128 characters! |

  Scenario: Validate postcode when country requires it
    Given I send a POST request to /index.php?route=api/shipping_address/index with the following data:
      | field                | value         |
      | shipping_country_id  | <country_id>  |
      | shipping_postcode    |               |
    When the response is received
    Then the response should contain an error for "shipping_postcode"
    And the error message should be "<error_message>"

    Examples:
      | country_id | error_message                        |
      | 223        | Error: Postcode must be between 2 and 10 characters! |

  Scenario: Validate postcode when country does not require it
    Given I send a POST request to /index.php?route=api/shipping_address/index with the following data:
      | field                | value         |
      | shipping_country_id  | <country_id>  |
      | shipping_postcode    |               |
    When the response is received
    Then the response should not contain an error for "shipping_postcode"

    Examples:
      | country_id |
      | 123        |

  Scenario: Validate country selection
    Given I send a POST request to /index.php?route=api/shipping_address/index with the following data:
      | field                | value         |
      | shipping_country_id  | 0             |
    When the response is received
    Then the response should contain an error for "shipping_country"
    And the error message should be "<error_message>"

    Examples:
      | error_message        |
      | Error: Please select a country! |

  Scenario: Validate zone selection when zones exist
    Given I send a POST request to /index.php?route=api/shipping_address/index with the following data:
      | field                | value         |
      | shipping_country_id  | <country_id>  |
      | shipping_zone_id     | 0             |
    When the response is received
    Then the response should contain an error for "shipping_zone"
    And the error message should be "<error_message>"

    Examples:
      | country_id | error_message        |
      | 223        | Error: Please select a zone! |

  Scenario: Validate custom fields
    Given I send a POST request to /index.php?route=api/shipping_address/index with the following data:
      | field                            | value         |
      | shipping_custom_field_<field_id>   |               |
    When the response is received
    Then the response should contain an error for "shipping_custom_field_<field_id>"
    And the error message should be "<error_message>"

    Examples:
      | field_id | error_message                              |
      | 1        | Error: Custom Field must not be empty!     |

  Scenario Outline: Store valid shipping address
    Given I send a POST request to /index.php?route=api/shipping_address/index with the following data:
      | field              | value         |
      | <field>            | <value>       |
    When the response is received
    Then the session should contain a valid "shipping_address"
    And the "shipping_address" should have "<field>" set to "<value>"
    And the response should contain a success message

    Examples:
      | field                | value         |
      | shipping_firstname   | John          |
      | shipping_lastname    | Doe           |
      | shipping_company     | Example Corp  |
      | shipping_address_1   | 123 Main St   |
      | shipping_city        | Anytown       |
      | shipping_postcode    | 12345         |
      | shipping_country_id  | 223           |
      | shipping_zone_id     | 56            |

  Scenario: Handle no shipping requirement
    Given the cart does not require shipping
    When I send a POST request to /index.php?route=api/shipping_address/index with the following data:
      | field              | value         |
      | shipping_firstname   | John          |
    Then the response should contain an error for "warning"
    And the error message should be "<error_message>"

    Examples:
      | error_message        |
      | Error: Shipping is not required! |
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/subscription.php
# ==========================================

```gherkin

Feature: Account Subscription Management
  As a registered user,
  I want to manage my subscriptions through the account page,
  So that I can view, update, or cancel my subscriptions.

  Background:
    Given I am logged into my Opencart account
    And I navigate to the 'My Subscriptions' page

  Scenario: View Existing Subscriptions
    When I access the subscription management section
    Then I should see a list of all my current subscriptions
    And each subscription should display its details including product name, start date, end date, and status

  Scenario: View Subscription Details
    Given there is at least one active subscription
    When I click on 'View Details' for a specific subscription
    Then I should see detailed information about the selected subscription
    And the details should include billing cycle, payment method, next payment due date, and total payments made

  Scenario: Update Subscription Payment Method
    Given there is at least one active subscription
    When I click on 'Update Payment Method' for a specific subscription
    Then I should be able to select or enter a new payment method
    And upon saving the changes, the system should confirm that the payment method has been updated successfully

  Scenario: Cancel an Active Subscription
    Given there is at least one active subscription
    When I click on 'Cancel Subscription' for a specific subscription
    Then a confirmation dialog should prompt me to confirm my action
    And after confirming, the subscription status should be updated to 'Cancelled'
    And I should receive a notification that the subscription has been cancelled

  Scenario: Reactivate a Cancelled Subscription
    Given there is at least one cancelled subscription
    When I click on 'Reactivate' for a specific subscription
    Then a confirmation dialog should prompt me to confirm my action
    And after confirming, the subscription status should be updated to 'Active'
    And I should receive a notification that the subscription has been reactivated

  Scenario: Extend Subscription Duration
    Given there is at least one active subscription
    When I click on 'Extend Subscription' for a specific subscription
    Then I should be able to select the number of additional months or years I wish to extend my subscription
    And upon saving the changes, the system should confirm that the subscription duration has been extended successfully

  Scenario: Receive Error Message for Invalid Action
    Given there is at least one active subscription
    When I attempt an action that is not allowed (e.g., updating a payment method when the payment gateway is down)
    Then I should receive an error message indicating the issue and how to resolve it

  Scenario: Handle Subscription Expiry
    Given there is a subscription that has reached its end date
    And automatic renewal is disabled
    When the system checks for active subscriptions
    Then the subscription status should be updated to 'Expired'
    And I should receive a notification that my subscription has expired and no further payments will be processed

  Scenario: Auto-Renewal of Subscription
    Given there is at least one active subscription with auto-renewal enabled
    When the renewal date arrives
    Then the system should automatically renew the subscription
    And a payment should be processed for the next billing cycle
    And I should receive a notification that my subscription has been renewed

  Scenario: Manage Subscription Notifications
    Given there is at least one active subscription
    When I navigate to the 'Notifications' section of my subscription settings
    Then I should be able to toggle on or off notifications for specific events (e.g., payment success, renewal reminder)
    And upon saving changes, the system should confirm that the notification preferences have been updated successfully

  Scenario: View Subscription Invoices
    Given there is at least one completed payment related to my subscription
    When I click on 'View Invoices' for a specific subscription
    Then I should see a list of all invoices generated for the selected subscription
    And each invoice should include details such as date, amount, and transaction ID

  Scenario: Download Subscription Invoice
    Given there is at least one completed payment related to my subscription
    When I click on 'Download' next to an invoice in the subscription invoices section
    Then the system should download a PDF version of the selected invoice to my device

```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/subscription.php
# ==========================================

```gherkin
Feature: Subscription Management
  As a logged-in customer,
  I want to manage my subscriptions,
  So that I can view and understand my subscription details.

Scenario Outline: Customer views the subscription list
  Given the customer is logged in
  And there are <number_of_subscriptions> subscriptions available for the customer
  When the customer navigates to the subscription page
  Then the customer should see a list of <number_of_subscriptions> subscriptions
  And each subscription should include product total, description, status, date added, and view link

  Examples:
    | number_of_subscriptions |
    | 5                       |
    | 0                       |

Scenario: Customer views paginated subscriptions
  Given the customer is logged in
  And there are 20 subscriptions available for the customer
  When the customer navigates to the subscription page with page=2 and limit=10
  Then the customer should see a list of 10 subscriptions starting from the 11th subscription

Scenario: Customer views an individual subscription details
  Given the customer is logged in
  And there are subscriptions available for the customer
  When the customer clicks on the view link of a subscription with ID <subscription_id>
  Then the customer should see detailed information about the subscription including payment address, shipping address, shipping method, payment method, products, description, next date, duration, trial duration, remaining cycles, history, and orders

  Examples:
    | subscription_id |
    | 1               |
    | 2               |

Scenario: Customer is redirected to login if not logged in
  Given the customer is not logged in
  When the customer navigates to the subscription page
  Then the customer should be redirected to the login page
  And after logging in, the customer should be redirected back to the subscription page

Scenario: Customer views detailed product information in a subscription
  Given the customer is logged in
  And there are subscriptions available for the customer
  And a subscription has products with options
  When the customer clicks on the view link of a subscription
  Then the customer should see a list of products included in the subscription
  And each product should include option details, trial price, price, and a view link to the product page

Scenario: Customer views subscription status and date added
  Given the customer is logged in
  And there are subscriptions available for the customer
  When the customer navigates to the subscription page
  Then the customer should see the status of each subscription
  And the customer should see the date when each subscription was added

Scenario: Customer sees pagination controls on subscription list
  Given the customer is logged in
  And there are more than 10 subscriptions available for the customer
  When the customer navigates to the subscription page
  Then the customer should see pagination controls
  And the customer can navigate to different pages of subscriptions

Scenario: Customer sees formatted dates in subscription details
  Given the customer is logged in
  And there are subscriptions available for the customer
  When the customer clicks on the view link of a subscription
  Then the customer should see formatted dates for date added and next payment date

Scenario: Customer views detailed description of subscription terms
  Given the customer is logged in
  And there are subscriptions available for the customer
  When the customer clicks on the view link of a subscription
  Then the customer should see a detailed description of the subscription terms including trial period, regular price, frequency, duration, and cancellation details

Scenario: Customer views continue button to return to account page
  Given the customer is logged in
  And there are subscriptions available for the customer
  When the customer navigates to the subscription page or clicks on a subscription view link
  Then the customer should see a continue button to navigate back to the account page
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/wishlist.php
# ==========================================

```gherkin
Feature: Wishlist Management
  As an authenticated user,
  I want to manage my wishlist,
  So that I can keep track of products I am interested in.

Scenario: User adds a product to their wishlist
  Given I am logged into the OpenCart application
  And there is a product with ID "123" available for purchase
  When I navigate to the product details page for product "123"
  And I click on the "Add to Wishlist" button
  Then I should see a success message indicating the product has been added to my wishlist
  And the product should appear in my wishlist

Scenario: User removes a product from their wishlist
  Given I am logged into the OpenCart application
  And there is a product with ID "456" already in my wishlist
  When I navigate to my wishlist page
  And I click on the "Remove" button next to product "456"
  Then I should see a success message indicating the product has been removed from my wishlist
  And the product should no longer appear in my wishlist

Scenario: User views their empty wishlist
  Given I am logged into the OpenCart application
  And my wishlist is currently empty
  When I navigate to my wishlist page
  Then I should see a message indicating that my wishlist is empty

Scenario: User views their non-empty wishlist
  Given I am logged into the OpenCart application
  And there are products with IDs "789" and "101" in my wishlist
  When I navigate to my wishlist page
  Then I should see a list of products including product "789" and product "101"
  And each product should have an option to add it to the shopping cart or remove it from the wishlist

Scenario: User attempts to add a product already in their wishlist
  Given I am logged into the OpenCart application
  And there is a product with ID "234" already in my wishlist
  When I navigate to the product details page for product "234"
  And I click on the "Add to Wishlist" button
  Then I should see a warning message indicating that the product is already in my wishlist

Scenario: User attempts to view their wishlist without being logged in
  Given I am not logged into the OpenCart application
  When I attempt to navigate to my wishlist page
  Then I should be redirected to the login page
  And I should see a message asking me to log in to manage my wishlist

Scenario: User adds multiple products to their wishlist
  Given I am logged into the OpenCart application
  And there are products with IDs "345", "678", and "901" available for purchase
  When I navigate to the product details page for each of these products
  And I click on the "Add to Wishlist" button for each product
  Then I should see a success message indicating that each product has been added to my wishlist
  And all three products should appear in my wishlist

Scenario: User removes multiple products from their wishlist
  Given I am logged into the OpenCart application
  And there are products with IDs "234", "567", and "890" already in my wishlist
  When I navigate to my wishlist page
  And I click on the "Remove" button next to each of these products
  Then I should see a success message indicating that each product has been removed from my wishlist
  And none of the three products should appear in my wishlist

Scenario: User tries to add a non-existent product to their wishlist
  Given I am logged into the OpenCart application
  When I attempt to navigate directly to the "Add to Wishlist" URL for a non-existent product with ID "999"
  Then I should see an error message indicating that the product could not be found
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/wishlist.php
# ==========================================

```gherkin
Feature: Wishlist Functionality Testing

  Background:
    Given I am using Opencart platform
    And I have access to the account/wishlist.php controller

  Scenario: Accessing Wishlist Without Login Redirects to Login Page
    When I attempt to access the wishlist page without logging in
    Then I should be redirected to the login page
    And the URL should contain 'account/login'
    And the session data should include a redirect URL pointing to the wishlist page

  Scenario: Viewing Wishlist After Successful Login
    Given I am logged into my account
    When I access the wishlist page
    Then I should see the heading title "Wishlist"
    And I should see the breadcrumb links for Home, Account, and Wishlist
    And I should see the list of products in my wishlist or a message indicating an empty wishlist

  Scenario: Adding Product to Wishlist Without Login
    Given I am not logged into any account
    When I attempt to add a product with ID '123' to the wishlist via AJAX call
    Then I should receive a JSON response containing an error message
    And the error message should prompt me to login or register
    And the total wishlist count in the response should be based on session data

  Scenario: Adding Product to Wishlist After Successful Login
    Given I am logged into my account
    When I add a product with ID '123' to the wishlist via AJAX call
    Then I should receive a JSON response containing a success message
    And the total wishlist count in the response should be updated

  Scenario: Removing Product from Wishlist Without Login
    Given I am not logged into any account
    When I attempt to remove a product with ID '123' from the wishlist via AJAX call
    Then I should receive a JSON response containing an error message
    And the error message should prompt me to login or register

  Scenario: Removing Product from Wishlist After Successful Login
    Given I am logged into my account
    When I remove a product with ID '123' from the wishlist via AJAX call
    Then I should receive a JSON response containing a success message "Product removed from your wishlist!"
    And the product should no longer appear in my wishlist

  Scenario: Listing Products in Wishlist
    Given I have products added to my wishlist
    When I access the wishlist page
    Then I should see a list of products with details such as thumbnail, stock status, price, special offer, minimum quantity, and links to view product and remove from wishlist

  Scenario: Handling Non-Existent Product in Wishlist
    Given there is a product ID '999' in my wishlist that no longer exists in the catalog
    When I access the wishlist page
    Then the non-existent product should be automatically removed from my wishlist
    And I should not see the non-existent product listed on the wishlist page

  Scenario: Viewing Wishlist List View Directly
    Given I am logged into my account
    When I directly access the 'list' method of the wishlist controller
    Then I should receive a JSON response containing the list of products in my wishlist
```



# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/transaction.php
# ==========================================

```gherkin
Feature: Account Transaction Management
  As an authenticated user,
  I want to view my transaction history,
  So that I can track my payments and refunds.

Scenario: User views their transaction list
  Given the user is logged into their account
  When they navigate to the transactions page
  Then they should see a list of their transactions
  And each transaction should display the date, description, amount, and status

Scenario: User sees no transactions message when there are no transactions
  Given the user is logged into their account
  And they have no transactions recorded in the system
  When they navigate to the transactions page
  Then they should see a message indicating that there are no transactions available

Scenario: User filters transactions by date range
  Given the user is logged into their account
  And they have multiple transactions with different dates
  When they select a specific date range on the transactions page
  Then they should only see transactions within the selected date range

Scenario: User sorts transactions by date in ascending order
  Given the user is logged into their account
  And they have multiple transactions with different dates
  When they sort the transactions by date in ascending order
  Then the transactions should be listed from the oldest to the newest

Scenario: User sorts transactions by date in descending order
  Given the user is logged into their account
  And they have multiple transactions with different dates
  When they sort the transactions by date in descending order
  Then the transactions should be listed from the newest to the oldest

Scenario: User views detailed transaction information
  Given the user is logged into their account
  And there is a specific transaction with details
  When they click on the transaction to view more details
  Then they should see the detailed information about the transaction including the order ID, payment method, and transaction reference number

Scenario: User filters transactions by status
  Given the user is logged into their account
  And they have multiple transactions with different statuses
  When they filter the transactions by a specific status
  Then they should only see transactions that match the selected status

Scenario: User searches for transactions using keywords
  Given the user is logged into their account
  And they have multiple transactions with various descriptions
  When they enter keywords related to a transaction in the search bar
  Then they should see transactions that match the entered keywords in the description or other relevant fields

Scenario: User sees pagination when there are many transactions
  Given the user is logged into their account
  And they have more than one page of transactions
  When they navigate to the transactions page
  Then they should see a pagination control to browse through multiple pages of transactions

Scenario: User cannot view transactions if not logged in
  Given the user is not logged into their account
  When they attempt to access the transactions page
  Then they should be redirected to the login page
  And they should receive a message indicating that they need to log in to view their transactions
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/transaction.php
# ==========================================

```gherkin
# Scenarios for Testing opencart/upload/catalog/controller/account/transaction.php

Feature: Account Transactions Page Functionality
  As a registered user,
  I want to view my transaction history,
  So that I can keep track of my account balance changes.

Scenario: User is not logged in and tries to access the transactions page
  Given the user is not logged in
  When the user navigates to the transactions page
  Then the system should redirect the user to the login page
  And the 'redirect' session variable should be set to the transactions page URL

Scenario: User logs in and accesses the transactions page
  Given the user is logged in with a valid customer account
  When the user navigates to the transactions page
  Then the system should display the transactions page with the heading title "Transaction History"
  And the breadcrumbs should include links to Home, Account, and Transaction pages

Scenario: Transactions are displayed correctly on the first page
  Given the user has a history of transactions in their account
  When the user navigates to the transactions page
  Then the system should display a list of transactions with columns including Date Added and Amount
  And each transaction amount should be formatted according to the currency set in the configuration

Scenario: Transactions are paginated correctly when there are more than 10 transactions
  Given the user has more than 10 transactions in their account
  When the user navigates to the transactions page
  Then the system should display only the first 10 transactions on the first page
  And the pagination controls should be visible with links to navigate to subsequent pages

Scenario: User navigates to a specific transaction page number
  Given the user has more than 20 transactions in their account
  When the user navigates directly to the second page of transactions
  Then the system should display transactions from the 11th to the 20th on that page

Scenario: No transactions are available for a new customer account
  Given the user is a newly registered customer with no transactions
  When the user navigates to the transactions page
  Then the system should display a message indicating that there are no transactions available

Scenario: Total balance is displayed correctly on the transactions page
  Given the user has transactions in their account
  When the user navigates to the transactions page
  Then the system should display the total account balance at the top of the transaction list
  And the balance should be formatted according to the currency set in the configuration

Scenario: User clicks "Continue" button on the transactions page
  Given the user is viewing their transactions
  When the user clicks the "Continue" button
  Then the system should redirect the user back to the account dashboard page
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/login.php
# ==========================================

```gherkin
Feature: Account Login Functionality
  As a user,
  I want to be able to log in to my account,
  So that I can access my personal information and orders.

Scenario: User logs in with valid credentials
  Given the user is on the login page
  When the user enters a valid email address "test@example.com"
  And the user enters a valid password "securepassword123"
  And the user clicks the login button
  Then the user should be redirected to the account dashboard
  And a success message "Welcome back!" should be displayed

Scenario: User logs in with invalid email format
  Given the user is on the login page
  When the user enters an invalid email address "invalid-email"
  And the user enters a valid password "securepassword123"
  And the user clicks the login button
  Then an error message "E-Mail Address does not appear to be valid!" should be displayed

Scenario: User logs in with non-registered email
  Given the user is on the login page
  When the user enters a non-registered email address "nonexistent@example.com"
  And the user enters a valid password "securepassword123"
  And the user clicks the login button
  Then an error message "No match for E-Mail Address and/or Password." should be displayed

Scenario: User logs in with invalid password
  Given the user is on the login page
  When the user enters a valid email address "test@example.com"
  And the user enters an invalid password "wrongpassword"
  And the user clicks the login button
  Then an error message "No match for E-Mail Address and/or Password." should be displayed

Scenario: User logs in with empty email field
  Given the user is on the login page
  When the user leaves the email address field empty
  And the user enters a valid password "securepassword123"
  And the user clicks the login button
  Then an error message "E-Mail Address must be between 3 and 96 characters!" should be displayed

Scenario: User logs in with empty password field
  Given the user is on the login page
  When the user enters a valid email address "test@example.com"
  And the user leaves the password field empty
  And the user clicks the login button
  Then an error message "Password must be between 4 and 20 characters!" should be displayed

Scenario: User logs in with both fields empty
  Given the user is on the login page
  When the user leaves the email address field empty
  And the user leaves the password field empty
  And the user clicks the login button
  Then an error message "E-Mail Address must be between 3 and 96 characters!" should be displayed
  And an error message "Password must be between 4 and 20 characters!" should be displayed

Scenario: User requests a forgotten password link
  Given the user is on the login page
  When the user clicks the "Forgotten Password" link
  Then the user should be redirected to the forgotten password request page
  And the URL should contain "/account/forgotten"

Scenario: User checks the remember me option and logs in
  Given the user is on the login page
  When the user enters a valid email address "test@example.com"
  And the user enters a valid password "securepassword123"
  And the user checks the "Remember Me" option
  And the user clicks the login button
  Then the user should be redirected to the account dashboard
  And the session cookie should be set for automatic login

Scenario: User logs in with case-sensitive email address
  Given the user is on the login page
  When the user enters a valid email address "TeSt@ExAmPlE.CoM"
  And the user enters a valid password "securepassword123"
  And the user clicks the login button
  Then the user should be redirected to the account dashboard
  And a success message "Welcome back!" should be displayed

Scenario: User logs in with leading/trailing spaces in email address
  Given the user is on the login page
  When the user enters a valid email address with leading and trailing spaces " test@example.com "
  And the user enters a valid password "securepassword123"
  And the user clicks the login button
  Then the user should be redirected to the account dashboard
  And a success message "Welcome back!" should be displayed

Scenario: User attempts multiple failed login attempts and gets locked out
  Given the user is on the login page
  When the user enters a valid email address "test@example.com"
  And the user enters an invalid password "wrongpassword" three times
  Then an error message "Exceeded number of login attempts - Please try again in 1 hour." should be displayed

Scenario: User logs in with two-factor authentication enabled (if applicable)
  Given the user is on the login page and has two-factor authentication enabled
  When the user enters a valid email address "test@example.com"
  And the user enters a valid password "securepassword123"
  And the user clicks the login button
  Then the user should be redirected to the two-factor authentication page
  And the URL should contain "/account/two_factor_auth"

Scenario: User logs in from mobile device
  Given the user is on the login page using a mobile device
  When the user enters a valid email address "test@example.com"
  And the user enters a valid password "securepassword123"
  And the user clicks the login button
  Then the user should be redirected to the account dashboard
  And the interface should be responsive and optimized for mobile devices

Scenario: User logs in from tablet device
  Given the user is on the login page using a tablet device
  When the user enters a valid email address "test@example.com"
  And the user enters a valid password "securepassword123"
  And the user clicks the login button
  Then the user should be redirected to the account dashboard
  And the interface should be responsive and optimized for tablet devices
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/login.php
# ==========================================

```gherkin
Feature: Account Login Functionality

  Background:
    Given I am an unauthenticated user
    And the Opencart system is running with the updated login.php file

  Scenario: Redirect logged-in user with matching token to account page
    Given I am a logged-in customer
    And my session has a customer_token matching the request parameter customer_token
    When I visit the account/login route
    Then I should be redirected to the account/account route with the customer_token

  Scenario: Show login page for unauthenticated user
    Given I am not logged in
    When I visit the account/login route
    Then I should see the login page with fields for email and password
    And I should see a link to register and forgotten password

  Scenario: Display error when incorrect token is used
    Given I have an invalid customer_token in my session
    When I visit the account/login route
    Then I should see an error message indicating an invalid login attempt
    And all related session data should be unset including order_id, shipping_address, and payment_method

  Scenario: Display error when too many failed login attempts are made
    Given I have attempted to log in with incorrect credentials five times within the last hour
    When I attempt to log in again
    Then I should see an error message indicating too many failed login attempts

  Scenario: Prevent login for unapproved customers
    Given my account has not been approved by the administrator
    When I attempt to log in with correct credentials
    Then I should see an error message stating that my account is awaiting approval

  Scenario: Successful login redirects user to account page or specified redirect URL
    Given I am an approved customer with valid login credentials
    When I successfully log in without a redirect parameter
    Then I should be redirected to the account/account route with the customer_token
    And when I successfully log in with a valid redirect parameter
    Then I should be redirected to the provided URL with the customer_token

  Scenario: Handle invalid redirect URLs during login
    Given I am an approved customer with valid login credentials
    When I attempt to log in with an invalid or malicious redirect URL
    Then I should be redirected to the account/account route with the customer_token instead of the invalid URL

  Scenario: Token-based login for admin users
    Given I have a valid token sent via email
    When I visit the account/login/token route with my email and token
    Then I should be logged in and redirected to the account/account route with a new customer_token
    And when the token is invalid or does not match
    Then I should see an error message indicating login failure

  Scenario: Validate function checks for authenticated user and correct token
    Given I am a logged-in customer
    When I call the validate function with a matching customer_token in request and session
    Then the validate function should return true
    And when I call the validate function without being logged in or with mismatched tokens
    Then the validate function should return false
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/download.php
# ==========================================

```gherkin
Feature: Account Download Functionality
  As a registered user,
  I want to download my purchased products or files,
  So that I can access them after making a purchase.

Scenario Outline: User accesses the download page
  Given I am logged in as a registered user with email "<email>"
  When I navigate to the "Account" section
  And I click on "Downloads"
  Then I should be redirected to the downloads page
  And the URL should contain "/account/download"

Examples:
  | email                |
  | user@example.com     |

Scenario: User has no downloadable products
  Given I am logged in as a registered user with email "user@example.com"
  When I navigate to the "Account" section
  And I click on "Downloads"
  Then I should see a message indicating that there are no downloads available

Scenario: User has downloadable products
  Given I am logged in as a registered user with email "user@example.com"
  And I have purchased a product with a downloadable file
  When I navigate to the "Account" section
  And I click on "Downloads"
  Then I should see a list of my downloadable files
  And each downloadable file should have a link to download it

Scenario: User attempts to download a file
  Given I am logged in as a registered user with email "user@example.com"
  And I have purchased a product with a downloadable file
  When I navigate to the "Account" section
  And I click on "Downloads"
  And I click on the download link for "<file_name>"
  Then the system should initiate the download of the file named "<file_name>"

Examples:
  | file_name          |
  | sample-document.pdf|

Scenario: Download link expires after a certain period
  Given I am logged in as a registered user with email "user@example.com"
  And I have purchased a product with a downloadable file
  And the download link for "<file_name>" has expired
  When I navigate to the "Account" section
  And I click on "Downloads"
  And I click on the expired download link for "<file_name>"
  Then I should see an error message indicating that the download link has expired

Examples:
  | file_name          |
  | sample-document.pdf|

Scenario: User tries to access the download page without being logged in
  Given I am not logged in as a registered user
  When I attempt to navigate directly to "/account/download"
  Then I should be redirected to the login page
  And after logging in, I should be taken back to the downloads page

Scenario: User has multiple downloadable products from different orders
  Given I am logged in as a registered user with email "user@example.com"
  And I have purchased multiple products each with their own downloadable files
  When I navigate to the "Account" section
  And I click on "Downloads"
  Then I should see a list of all my downloadable files from different orders
  And each file should be associated with the correct order

Scenario: User has reached the maximum number of allowed downloads for a file
  Given I am logged in as a registered user with email "user@example.com"
  And I have purchased a product with a downloadable file that allows only one download per user
  And I have already downloaded the file once
  When I navigate to the "Account" section
  And I click on "Downloads"
  And I click on the download link for "<file_name>"
  Then I should see an error message indicating that the maximum number of downloads has been reached

Examples:
  | file_name          |
  | sample-document.pdf|
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/download.php
# ==========================================

```gherkin
Feature: Account Download Functionality

  Scenario: User accesses the download page without logging in
    Given I am not logged into my account
    When I navigate to the account/download page
    Then I should be redirected to the login page
    And the redirect URL should include the current language parameter
    And after logging in, I should be redirected back to the account/download page

  Scenario: User accesses the download page with valid login
    Given I am logged into my account
    When I navigate to the account/download page
    Then I should see the title of the page as "Download"
    And I should see a breadcrumb trail leading to this page from Home > Account > Downloads
    And I should see a list of downloadable files, each with a date added and size formatted correctly
    And I should see pagination controls if there are more than 10 downloads

  Scenario: User clicks on a download link
    Given I am logged into my account
    When I navigate to the account/download page
    And I click on a download link for one of the files
    Then the file should start downloading with the correct filename mask
    And the Content-Type header should be set to "application/octet-stream"
    And the Content-Disposition header should be set to attach the file with the masked filename or original filename if no mask is provided

  Scenario: User tries to download a non-existent file
    Given I am logged into my account
    When I attempt to download a file that does not exist by providing an invalid download_id
    Then I should see an error message indicating that the file was not found

  Scenario: Headers are already sent when trying to download a file
    Given I am logged into my account
    And there are headers already sent before attempting to download a file
    When I attempt to download a file
    Then I should see an error message indicating that headers have already been sent

  Scenario: User accesses the download page with pagination
    Given I am logged into my account
    When I navigate to the account/download page and there are more than 10 downloads available
    Then I should see a pagination control at the bottom of the page
    And when I click on the next page link, I should be directed to the second page of downloads

  Scenario: User tries to access download page without customer_token
    Given I am logged into my account but the customer_token is missing from the URL
    When I navigate to the account/download page
    Then I should be redirected back to the login page
    And after logging in, I should be redirected back to the account/download page with the correct customer_token

  Scenario: User tries to download a file without customer_token
    Given I am logged into my account but the customer_token is missing from the URL
    When I attempt to download a file
    Then I should be redirected back to the login page
    And after logging in, I should be redirected back to the download link with the correct customer_token

  Scenario: User accesses the download page and there are no downloads available
    Given I am logged into my account
    When I navigate to the account/download page and there are no downloadable files available
    Then I should see a message indicating that there are no downloads available

  Scenario: Download file size is correctly formatted
    Given I am logged into my account
    When I navigate to the account/download page
    Then each download file size should be formatted in B, KB, MB, GB, etc., rounded to two decimal places if necessary
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/returns.php
# ==========================================

```gherkin
Feature: Account Returns Management
  As an account holder,
  I want to manage my returns efficiently,
  So that I can handle issues with my orders easily.

Scenario: User navigates to the Returns page
  Given the user is logged into their account
  When they navigate to the 'Returns' section of their account
  Then they should be directed to the returns page
  And they should see a list of their past orders

Scenario: User initiates a return request for an order
  Given the user is on the returns page
  When they select an order and click on 'Return Product'
  Then they should be taken to a form to fill out details about the return
  And the form should include fields such as product name, quantity, reason for return, and whether it has been opened or not

Scenario: User submits a valid return request
  Given the user is filling out the return request form
  When they enter all required information correctly
  And click on 'Submit'
  Then their return request should be successfully submitted
  And they should receive a confirmation message
  And the status of the return request in their account history should show as 'Pending'

Scenario: User submits an invalid return request with missing fields
  Given the user is filling out the return request form
  When they leave one or more required fields blank and click on 'Submit'
  Then they should see validation error messages indicating which fields are required
  And the form should not be submitted

Scenario: User views their return requests history
  Given the user has submitted one or more return requests
  When they navigate to the returns page
  Then they should see a list of all their return requests in their account history
  And each entry should include details such as order ID, product name, return status, and submission date

Scenario: User attempts to initiate a return request for an order that is not eligible
  Given the user is on the returns page
  When they try to select an order that does not meet the return criteria (e.g., too late or already returned)
  Then they should see a message indicating that the order is not eligible for a return

Scenario: User cancels a pending return request
  Given the user has a return request with status 'Pending'
  When they navigate to their account history and click on 'Cancel' next to the return request
  Then the return request should be canceled
  And the status of the return request in their account history should show as 'Cancelled'

Scenario: User tries to cancel an already processed return request
  Given the user has a return request with status other than 'Pending'
  When they navigate to their account history and click on 'Cancel' next to the return request
  Then they should see a message indicating that the return request cannot be canceled
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/returns.php
# ==========================================

```gherkin

# Scenario: User accesses the Returns page without being logged in
Scenario Outline: Accessing Returns page redirects to login page
  Given the user is not logged in
  And the user navigates to the "account/returns" page
  Then the user should be redirected to the "account/login" page with a redirect URL set to "account/returns"
Examples:
  | language |
  | en-gb    |

# Scenario: User accesses the Returns page while being logged in
Scenario Outline: Accessing Returns page shows list of returns for the user
  Given the user is logged in with customer token "<customer_token>"
  And the user navigates to the "account/returns" page
  Then the user should see a list of returns for the customer
Examples:
  | language    | customer_token |
  | en-gb       | 12345          |

# Scenario: User accesses Returns Info page without being logged in
Scenario Outline: Accessing Returns Info page redirects to login page
  Given the user is not logged in
  And the user navigates to the "account/returns.info" page with return_id "<return_id>"
  Then the user should be redirected to the "account/login" page with a redirect URL set to "account/returns.info"
Examples:
  | language | return_id |
  | en-gb    | 1         |

# Scenario: User accesses Returns Info page with an invalid return ID
Scenario Outline: Accessing Returns Info page with invalid return ID shows not found error
  Given the user is logged in with customer token "<customer_token>"
  And the user navigates to the "account/returns.info" page with invalid return_id "<return_id>"
  Then the user should be redirected to the "error/not_found" page
Examples:
  | language    | customer_token | return_id |
  | en-gb       | 12345          | 9999      |

# Scenario: User accesses Returns Info page with a valid return ID
Scenario Outline: Accessing Returns Info page shows details of the return
  Given the user is logged in with customer token "<customer_token>"
  And the user navigates to the "account/returns.info" page with valid return_id "<return_id>"
  Then the user should see the details of the return including product name, model, and reason for return
Examples:
  | language    | customer_token | return_id |
  | en-gb       | 12345          | 1         |

# Scenario: User navigates to Add Return page
Scenario Outline: Accessing Add Returns page shows the form to submit a new return
  Given the user is logged in with customer token "<customer_token>"
  And the user navigates to the "account/returns.add" page
  Then the user should see the form for submitting a new return including fields like order_id, product details, and reasons for return
Examples:
  | language    | customer_token |
  | en-gb       | 12345          |

# Scenario: User submits a new return with valid data
Scenario Outline: Submitting valid return data saves the return request
  Given the user is logged in with customer token "<customer_token>"
  And the user navigates to the "account/returns.add" page
  When the user fills out the form with valid order_id, product details, and reasons for return
  And the user submits the form
  Then the return should be successfully saved and the user should receive a confirmation
Examples:
  | language    | customer_token |
  | en-gb       | 12345          |

# Scenario: User submits a new return with invalid data
Scenario Outline: Submitting invalid return data shows validation errors
  Given the user is logged in with customer token "<customer_token>"
  And the user navigates to the "account/returns.add" page
  When the user fills out the form with invalid order_id, product details, or reasons for return
  And the user submits the form
  Then the user should see validation errors indicating which fields are incorrect or missing
Examples:
  | language    | customer_token |
  | en-gb       | 12345          |

# Scenario: User attempts to submit a new return without agreeing to terms and conditions
Scenario Outline: Submitting return request without agreeing to terms shows error
  Given the user is logged in with customer token "<customer_token>"
  And the user navigates to the "account/returns.add" page
  When the user fills out the form with valid order_id, product details, and reasons for return
  And the user does not agree to the terms and conditions
  And the user submits the form
  Then the user should see an error message indicating that agreement is required
Examples:
  | language    | customer_token |
  | en-gb       | 12345          |

# Scenario: User accesses pagination on Returns page
Scenario Outline: Pagination on Returns page shows correct number of returns per page
  Given the user is logged in with customer token "<customer_token>"
  And there are more than 10 returns for the user
  When the user navigates to the "account/returns" page
  Then the user should see a list of up to 10 returns and pagination controls
Examples:
  | language    | customer_token |
  | en-gb       | 12345          |

# Scenario: User accesses Returns page in different languages
Scenario Outline: Accessing Returns page shows content in the selected language
  Given the user is logged in with customer token "<customer_token>"
  When the user navigates to the "account/returns" page with language parameter set to "<language>"
  Then the user should see the returns list and all text elements in "<language>"
Examples:
  | language    | customer_token |
  | fr          | 12345          |
  | es          | 12345          |

# Scenario: User accesses Returns Info page in different languages
Scenario Outline: Accessing Returns Info page shows content in the selected language
  Given the user is logged in with customer token "<customer_token>"
  When the user navigates to the "account/returns.info" page with return_id "<return_id>" and language parameter set to "<language>"
  Then the user should see the return details and all text elements in "<language>"
Examples:
  | language    | customer_token | return_id |
  | fr          | 12345          | 1         |
  | es          | 12345          | 1         |

# Scenario: User accesses Add Return page in different languages
Scenario Outline: Accessing Add Returns page shows content in the selected language
  Given the user is logged in with customer token "<customer_token>"
  When the user navigates to the "account/returns.add" page with language parameter set to "<language>"
  Then the user should see the return form and all text elements in "<language>"
Examples:
  | language    | customer_token |
  | fr          | 12345          |
  | es          | 12345          |

# Scenario: User accesses Returns page with invalid or missing parameters
Scenario Outline: Accessing Returns page with invalid or missing parameters handles gracefully
  Given the user is logged in with customer token "<customer_token>"
  When the user navigates to the "account/returns" page with an invalid or missing parameter
  Then the system should handle the request gracefully and display the returns list correctly
Examples:
  | language    | customer_token |
  | en-gb       | 12345          |

# Scenario: User accesses Returns Info page with invalid or missing parameters
Scenario Outline: Accessing Returns Info page with invalid or missing parameters handles gracefully
  Given the user is logged in with customer token "<customer_token>"
  When the user navigates to the "account/returns.info" page with an invalid or missing parameter
  Then the system should handle the request gracefully and display the return details correctly or show appropriate error message
Examples:
  | language    | customer_token |
  | en-gb       | 12345          |

# Scenario: User accesses Add Return page with invalid or missing parameters
Scenario Outline: Accessing Add Returns page with invalid or missing parameters handles gracefully
  Given the user is logged in with customer token "<customer_token>"
  When the user navigates to the "account/returns.add" page with an invalid or missing parameter
  Then the system should handle the request gracefully and display the return form correctly
Examples:
  | language    | customer_token |
  | en-gb       | 12345          |

# Scenario: User accesses Returns page with large number of returns
Scenario Outline: Accessing Returns page with many returns shows correct pagination
  Given the user is logged in with customer token "<customer_token>"
  And there are more than 100 returns for the user
  When the user navigates to the "account/returns" page
  Then the user should see a list of up to 10 returns per page and correct pagination controls
Examples:
  | language    | customer_token |
  | en-gb       | 12345          |

```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/newsletter.php
# ==========================================

```gherkin
Feature: Newsletter Subscription Management
  As a user of the OpenCart platform,
  I want to manage my newsletter subscription preferences,
  So that I can receive or stop receiving marketing communications.

Scenario Outline: User subscribes to the newsletter
  Given I am logged in as a customer on the account page
  When I navigate to the "Newsletter" option
  And I check the <subscription_status> box for "<email>"
  And I click the "Continue" button
  Then I should see a confirmation message stating "<confirmation_message>"

  Examples:
    | subscription_status | email          | confirmation_message              |
    | subscribe           | test@example.com | Your newsletter subscription has been successfully updated! |

Scenario Outline: User unsubscribes from the newsletter
  Given I am logged in as a customer on the account page
  When I navigate to the "Newsletter" option
  And I uncheck the <subscription_status> box for "<email>"
  And I click the "Continue" button
  Then I should see a confirmation message stating "<confirmation_message>"

  Examples:
    | subscription_status | email          | confirmation_message              |
    | unsubscribe         | test@example.com | Your newsletter subscription has been successfully updated! |

Scenario: User attempts to subscribe with an invalid email format
  Given I am logged in as a customer on the account page
  When I navigate to the "Newsletter" option
  And I enter an invalid email address "<email>"
  And I check the "subscribe" box for the email
  And I click the "Continue" button
  Then I should see a validation error message stating "<error_message>"

  Examples:
    | email          | error_message                            |
    | testexample.com| E-Mail Address does not appear to be valid! |

Scenario: User navigates to newsletter subscription page without logging in
  When I navigate directly to the "Newsletter" option URL
  Then I should be redirected to the login page
  And I should see a message stating "<redirect_message>"

  Examples:
    | redirect_message                                       |
    | Warning: You must be logged in to view this account page! |

Scenario: User changes subscription status and then cancels action
  Given I am logged in as a customer on the account page
  When I navigate to the "Newsletter" option
  And I check the "subscribe" box for "<email>"
  And I click the "Back" button
  Then I should be redirected to the account dashboard
  And my subscription status should not have changed

  Examples:
    | email          |
    | test@example.com |

Scenario: User changes subscription status and encounters an error during update
  Given I am logged in as a customer on the account page
  When I navigate to the "Newsletter" option
  And I check the "subscribe" box for "<email>"
  And there is a server-side issue preventing the update
  And I click the "Continue" button
  Then I should see an error message stating "<error_message>"

  Examples:
    | email          | error_message                       |
    | test@example.com| There was an error updating your subscription. Please try again later. |
```

This Gherkin file includes detailed scenarios covering various functionalities and edge cases related to the newsletter subscription management in OpenCart's account section, focusing specifically on the `newsletter.php` controller file.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/newsletter.php
# ==========================================

```gherkin
Feature: Newsletter Subscription Management

  Background:
    Given I am logged in to my account
    And I navigate to the newsletter subscription page

  Scenario: Accessing the newsletter subscription page without being logged in
    Given I am not logged in
    When I attempt to access the newsletter subscription page
    Then I should be redirected to the login page
    And after logging in, I should be redirected back to the newsletter subscription page

  Scenario: Viewing the newsletter subscription page with correct breadcrumbs and links
    Given I am on the newsletter subscription page
    Then I should see a breadcrumb trail leading from Home > Account > Newsletter
    And I should see a "Save" button that points to the save action URL
    And I should see a "Back" link that leads back to the account page

  Scenario: Checking the current newsletter subscription status
    Given my current newsletter subscription status is set to "subscribed"
    When I view the newsletter subscription page
    Then I should see the newsletter subscription checkbox checked
    When my current newsletter subscription status is set to "unsubscribed"
    Then I should see the newsletter subscription checkbox unchecked

  Scenario: Subscribing to the newsletter
    Given I am on the newsletter subscription page
    And the newsletter subscription checkbox is unchecked
    When I check the newsletter subscription checkbox and click "Save"
    Then I should receive a JSON response with a success message indicating successful subscription
    And my subscription status in the database should be updated to "subscribed"

  Scenario: Unsubscribing from the newsletter
    Given I am on the newsletter subscription page
    And the newsletter subscription checkbox is checked
    When I uncheck the newsletter subscription checkbox and click "Save"
    Then I should receive a JSON response with a success message indicating successful unsubscription
    And my subscription status in the database should be updated to "unsubscribed"

  Scenario: Attempting to save subscription status without being logged in
    Given I am not logged in
    When I attempt to change my newsletter subscription status by clicking "Save"
    Then I should receive a JSON response with a redirect URL pointing to the login page
    And after logging in, I should be redirected back to the newsletter subscription page

  Scenario: Handling invalid POST data when saving subscription status
    Given I am on the newsletter subscription page
    When I attempt to submit invalid or missing POST data for the newsletter checkbox
    Then I should receive a JSON response with a success message indicating successful unsubscription
    And my subscription status in the database should be updated to "unsubscribed"
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/payment_method.php
# ==========================================

```gherkin
Feature: Payment Method Management for Account Users
  As an account user,
  I want to manage my payment methods,
  So that I can ensure secure and convenient transactions.

Scenario: User accesses the Payment Methods page
  Given I am logged into my Opencart account
  When I navigate to the "Payment Methods" section from my account dashboard
  Then I should be redirected to the "/account/payment_method" page
  And I should see a heading or title stating "Payment Methods"

Scenario: User views existing payment methods
  Given I am logged into my Opencart account and on the Payment Methods page
  When I view the list of payment methods
  Then I should see all previously added payment methods listed
  And each payment method entry should include its name and associated card details (if applicable)

Scenario: User adds a new payment method
  Given I am logged into my Opencart account and on the Payment Methods page
  When I click on the "Add New Payment Method" button
  Then I should be taken to a form where I can enter payment method details
  And when I fill out the form with valid card information and submit it
  Then the new payment method should be added to my list of payment methods

Scenario: User updates an existing payment method
  Given I am logged into my Opencart account and on the Payment Methods page
  When I click on the "Edit" button next to an existing payment method
  Then I should be taken to a form pre-filled with the current details of that payment method
  And when I update one or more fields with new information and submit the form
  Then the updated payment method should reflect the changes in my list

Scenario: User deletes a payment method
  Given I am logged into my Opencart account and on the Payment Methods page
  When I click on the "Delete" button next to an existing payment method
  Then I should be prompted with a confirmation dialog asking if I want to delete the payment method
  And when I confirm the deletion
  Then the payment method should no longer appear in my list

Scenario: User fails to add a payment method due to invalid details
  Given I am logged into my Opencart account and on the Payment Methods page
  When I click on the "Add New Payment Method" button
  And I fill out the form with invalid card information (e.g., expired date, incorrect CVV) and submit it
  Then I should see error messages indicating which fields are invalid
  And the payment method should not be added to my list

Scenario: User fails to update a payment method due to validation errors
  Given I am logged into my Opencart account and on the Payment Methods page
  When I click on the "Edit" button next to an existing payment method
  And I modify the fields with invalid information (e.g., incorrect format for card number) and submit the form
  Then I should see error messages indicating which fields are incorrectly formatted
  And the payment method should not be updated in my list

Scenario: User navigates back to Account Dashboard from Payment Methods page
  Given I am logged into my Opencart account and on the Payment Methods page
  When I click on the "Back" button or navigate to the dashboard link
  Then I should be redirected back to the Account Dashboard
```



# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/payment_method.php
# ==========================================

```gherkin
Feature: Account Payment Method Management

  Background:
    Given I am logged in to my account
    And I have navigated to the payment method page

  Scenario: Displaying the payment method page title
    When I navigate to the payment method page
    Then the page title should be "Payment Methods"

  Scenario: Navigating back to the account page from payment methods
    When I click on the back link on the payment method page
    Then I should be redirected to the account page

  Scenario: Displaying success message after successful operation
    Given a success message is set in the session data
    When I navigate to the payment method page
    Then the success message should be displayed
    And the success message should be removed from the session data

  Scenario: Listing active payment methods
    Given there are multiple payment extensions installed
    And some of them are active (enabled)
    When I navigate to the payment method page
    Then I should see a list of only active payment methods

  Scenario: Handling login validation when accessing payment methods without logging in
    Given I am not logged in
    When I try to access the payment method page directly
    Then I should be redirected to the login page
    And after successful login, I should be redirected back to the payment method page

  Scenario: Directly accessing the list of payment methods via a separate endpoint
    Given I am logged in
    When I navigate to the payment method list endpoint directly
    Then I should see a list of only active payment methods

  Scenario: Handling login validation when accessing payment methods list without logging in
    Given I am not logged in
    When I try to access the payment method list endpoint directly
    Then I should be redirected to the login page
    And after successful login, I should be redirected back to the payment method list endpoint

  Scenario: Displaying payment methods based on language preference
    Given my account language is set to "French"
    When I navigate to the payment method page
    Then all text and labels should be displayed in French
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/forgotten.php
# ==========================================

```gherkin
Feature: Account Password Forgotten Functionality

  Scenario: User requests password reset with valid email
    Given I am on the forgotten password page
    When I enter a valid registered email address "test@example.com"
    And I click on the "Continue" button
    Then I should see a success message indicating that an email has been sent with instructions to reset my password

  Scenario: User requests password reset with unregistered email
    Given I am on the forgotten password page
    When I enter an unregistered email address "unregistered@example.com"
    And I click on the "Continue" button
    Then I should see a warning message indicating that the email address was not found in our records

  Scenario: User requests password reset with invalid email format
    Given I am on the forgotten password page
    When I enter an invalid email address "invalid-email"
    And I click on the "Continue" button
    Then I should see a validation error message indicating that the email address is not in the correct format

  Scenario: User requests password reset with empty email field
    Given I am on the forgotten password page
    When I leave the email field empty
    And I click on the "Continue" button
    Then I should see a validation error message indicating that the email address must be provided

  Scenario: User navigates to the forgotten password page from login page
    Given I am on the login page
    When I click on the "Forgotten Password?" link
    Then I should be redirected to the forgotten password page with the URL containing "/account/forgotten"

  Scenario: User requests password reset and email fails to send
    Given I am on the forgotten password page
    And the system is configured to simulate an email sending failure
    When I enter a valid registered email address "test@example.com"
    And I click on the "Continue" button
    Then I should see an error message indicating that there was a problem sending the email

  Scenario: User requests password reset and is redirected with token in URL
    Given I am on the forgotten password page
    When I enter a valid registered email address "test@example.com"
    And I click on the "Continue" button
    Then I should be redirected to the login page with a success message
    And the URL should not contain any token parameters

  Scenario: User requests multiple password resets in quick succession
    Given I am on the forgotten password page
    When I enter a valid registered email address "test@example.com"
    And I click on the "Continue" button
    Then I should see a success message indicating that an email has been sent with instructions to reset my password
    When I immediately request another password reset for the same email
    Then I should see a warning message indicating that too many requests have been made recently

  Scenario: User accesses forgotten password page without being logged in
    Given I am not logged into my account
    When I navigate directly to the forgotten password page using the URL "/account/forgotten"
    Then I should be able to access the page without any redirection or login requirement

  Scenario: User requests password reset with email containing subdomain
    Given I am on the forgotten password page
    When I enter a valid registered email address with a subdomain "user@mail.example.com"
    And I click on the "Continue" button
    Then I should see a success message indicating that an email has been sent with instructions to reset my password

  Scenario: User requests password reset with email containing special characters
    Given I am on the forgotten password page
    When I enter a valid registered email address containing special characters "user+alias@mail.example.com"
    And I click on the "Continue" button
    Then I should see a success message indicating that an email has been sent with instructions to reset my password

  Scenario: User requests password reset and server is temporarily down
    Given I am on the forgotten password page
    And the server is temporarily down
    When I enter a valid registered email address "test@example.com"
    And I click on the "Continue" button
    Then I should see an error message indicating that there was a problem with the request and to try again later

  Scenario: User requests password reset with case-sensitive email address
    Given I am on the forgotten password page
    When I enter a valid registered email address in mixed case "UsEr@ExAmPlE.CoM"
    And I click on the "Continue" button
    Then I should see a success message indicating that an email has been sent with instructions to reset my password

  Scenario: User requests password reset and CAPTCHA is enabled
    Given I am on the forgotten password page
    And CAPTCHA is enabled for the form
    When I enter a valid registered email address "test@example.com"
    And I solve the CAPTCHA correctly
    And I click on the "Continue" button
    Then I should see a success message indicating that an email has been sent with instructions to reset my password

  Scenario: User requests password reset and CAPTCHA is enabled but not solved
    Given I am on the forgotten password page
    And CAPTCHA is enabled for the form
    When I enter a valid registered email address "test@example.com"
    And I do not solve the CAPTCHA correctly
    And I click on the "Continue" button
    Then I should see an error message indicating that the CAPTCHA was not solved correctly

  Scenario: User requests password reset and system is under maintenance mode
    Given I am on the forgotten password page
    And the system is in maintenance mode
    When I enter a valid registered email address "test@example.com"
    And I click on the "Continue" button
    Then I should see an error message indicating that the site is currently undergoing maintenance and to try again later
```



# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/forgotten.php
# ==========================================

```gherkin
Feature: Password Reset Functionality
  As a user who has forgotten their password,
  I want to be able to reset my password through the provided mechanism,
  So that I can regain access to my account.

Scenario Outline: User is redirected if already logged in
  Given the user is already logged into an account
  When they navigate to the <page>
  Then they should be redirected to their account dashboard

  Examples:
    | page                |
    | /account/forgotten  |
    | /account/forgotten.confirm |
    | /account/forgotten.reset |
    | /account/forgotten.password |

Scenario: User navigates to forgotten password page
  Given the user is not logged in
  When they navigate to /account/forgotten
  Then they should see the "Forgotten Password" heading
  And the breadcrumb trail should include Home, Account, and Forgotten Password
  And they should be able to click on "Back" to return to the login page

Scenario: User requests password reset with valid email
  Given the user is not logged in
  When they navigate to /account/forgotten
  And they enter a valid registered email address
  And they submit the form
  Then they should receive a JSON response indicating success
  And they should be redirected to the login page
  And a token should be created for password reset

Scenario: User requests password reset with invalid email
  Given the user is not logged in
  When they navigate to /account/forgotten
  And they enter an unregistered email address
  And they submit the form
  Then they should receive a JSON response with error "Not found"

Scenario: User navigates to password reset page with valid token
  Given there is a user with a valid password reset token
  When they navigate to /account/forgotten.reset?email=<user_email>&code=<valid_code>
  Then they should see the "Reset Your Password" heading
  And the breadcrumb trail should include Home, Account, and Forgotten Password
  And they should be able to click on "Back" to return to the login page

Scenario: User navigates to password reset page with invalid token
  Given there is a user with an expired or non-existent password reset token
  When they navigate to /account/forgotten.reset?email=<user_email>&code=<invalid_code>
  Then they should be redirected to the login page
  And an error message "Invalid code" should be displayed

Scenario: User sets new password successfully
  Given there is a user with a valid password reset token
  When they navigate to /account/forgotten.reset?email=<user_email>&code=<valid_code>
  And they enter a new password meeting all requirements
  And they confirm the new password
  And they submit the form
  Then they should receive a JSON response indicating success
  And their password should be updated in the system
  And the reset token should be deleted

Scenario: User sets new password with non-matching confirmation
  Given there is a user with a valid password reset token
  When they navigate to /account/forgotten.reset?email=<user_email>&code=<valid_code>
  And they enter a new password meeting all requirements
  And they confirm the new password differently
  And they submit the form
  Then they should receive a JSON response with error "Password confirmation does not match"

Scenario: User sets new password that does not meet length requirement
  Given there is a user with a valid password reset token
  When they navigate to /account/forgotten.reset?email=<user_email>&code=<valid_code>
  And they enter a new password that is too short
  And they confirm the new password
  And they submit the form
  Then they should receive a JSON response with error indicating minimum length requirement

Scenario: User sets new password that does not meet uppercase character requirement
  Given there is a user with a valid password reset token
  When they navigate to /account/forgotten.reset?email=<user_email>&code=<valid_code>
  And they enter a new password without an uppercase character
  And they confirm the new password
  And they submit the form
  Then they should receive a JSON response with error indicating uppercase requirement

Scenario: User sets new password that does not meet lowercase character requirement
  Given there is a user with a valid password reset token
  When they navigate to /account/forgotten.reset?email=<user_email>&code=<valid_code>
  And they enter a new password without a lowercase character
  And they confirm the new password
  And they submit the form
  Then they should receive a JSON response with error indicating lowercase requirement

Scenario: User sets new password that does not meet number requirement
  Given there is a user with a valid password reset token
  When they navigate to /account/forgotten.reset?email=<user_email>&code=<valid_code>
  And they enter a new password without a number
  And they confirm the new password
  And they submit the form
  Then they should receive a JSON response with error indicating number requirement

Scenario: User sets new password that does not meet symbol requirement
  Given there is a user with a valid password reset token
  When they navigate to /account/forgotten.reset?email=<user_email>&code=<valid_code>
  And they enter a new password without a symbol
  And they confirm the new password
  And they submit the form
  Then they should receive a JSON response with error indicating symbol requirement

Scenario: User attempts to reset password without valid session token
  Given there is a user with a valid password reset token
  When they navigate to /account/forgotten.reset?email=<user_email>&code=<valid_code>
  And they do not provide a valid session token
  And they submit the form
  Then they should be redirected to the forgotten password page
  And an error message "Invalid session" should be displayed

Scenario: User is redirected if already logged in during password reset process
  Given the user is already logged into an account
  When they navigate to /account/forgotten.reset?email=<user_email>&code=<valid_code>
  Then they should be redirected to their account dashboard

Scenario: User is redirected if already logged in when setting new password
  Given the user is already logged into an account
  When they navigate to /account/forgotten.password?email=<user_email>&code=<valid_code>&reset_token=<session_token>
  Then they should be redirected to their account dashboard
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/order.php
# ==========================================

```gherkin

Feature: Account Order Management
  As a customer,
  I want to manage my orders through my account dashboard,
  So that I can track, view details, and perform actions on my purchases.

Scenario Outline: Customer views order history
  Given the customer is logged in with username "<username>" and password "<password>"
  When the customer navigates to the "Order History" page
  Then the system displays a list of orders made by the customer
  And each order should have the following details:
    | Order ID   |
    | Date Added |
    | Status     |
    | Total      |

Examples:
  | username | password |
  | user1    | pass1    |
  | user2    | pass2    |

Scenario Outline: Customer views order details
  Given the customer is logged in with username "<username>" and password "<password>"
  And there exists an order with ID "<order_id>"
  When the customer clicks on the "View" button for the order with ID "<order_id>"
  Then the system displays detailed information about the order including:
    | Product Name |
    | Quantity     |
    | Price        |
    | Order Total  |

Examples:
  | username | password | order_id |
  | user1    | pass1    | 100      |
  | user2    | pass2    | 101      |

Scenario Outline: Customer re-places an order
  Given the customer is logged in with username "<username>" and password "<password>"
  And there exists an order with ID "<order_id>"
  When the customer clicks on the "Re-order" button for the order with ID "<order_id>"
  Then a new cart should be created containing the same products as the original order
  And the system redirects the customer to the shopping cart page

Examples:
  | username | password | order_id |
  | user1    | pass1    | 102      |
  | user2    | pass2    | 103      |

Scenario Outline: Customer downloads an invoice for an order
  Given the customer is logged in with username "<username>" and password "<password>"
  And there exists an order with ID "<order_id>" that has been processed
  When the customer clicks on the "Invoice" link for the order with ID "<order_id>"
  Then the system should prompt a download of the invoice PDF file

Examples:
  | username | password | order_id |
  | user1    | pass1    | 104      |
  | user2    | pass2    | 105      |

Scenario Outline: Customer cannot reorder an order with no products
  Given the customer is logged in with username "<username>" and password "<password>"
  And there exists an order with ID "<order_id>" that has no associated products
  When the customer clicks on the "Re-order" button for the order with ID "<order_id>"
  Then the system should display a message: "This order cannot be re-ordered as it contains no products."

Examples:
  | username | password | order_id |
  | user1    | pass1    | 200      |
  | user2    | pass2    | 201      |

Scenario Outline: Customer cannot view details of a non-existent order
  Given the customer is logged in with username "<username>" and password "<password>"
  And there does not exist an order with ID "<order_id>"
  When the customer tries to access the order details page for the order with ID "<order_id>"
  Then the system should display a message: "This order cannot be found."

Examples:
  | username | password | order_id |
  | user1    | pass1    | 999      |
  | user2    | pass2    | 888      |

Scenario Outline: Customer downloads a shipping slip for an order
  Given the customer is logged in with username "<username>" and password "<password>"
  And there exists an order with ID "<order_id>" that has been shipped
  When the customer clicks on the "Shipping Slip" link for the order with ID "<order_id>"
  Then the system should prompt a download of the shipping slip PDF file

Examples:
  | username | password | order_id |
  | user1    | pass1    | 300      |
  | user2    | pass2    | 301      |

Scenario Outline: Customer views product reviews for an ordered product
  Given the customer is logged in with username "<username>" and password "<password>"
  And there exists an order with ID "<order_id>" that includes a product with ID "<product_id>"
  When the customer clicks on the "Reviews" link for the product with ID "<product_id>" in the order details page
  Then the system should display any existing reviews for the product with ID "<product_id>"

Examples:
  | username | password | order_id | product_id |
  | user1    | pass1    | 400      | 500        |
  | user2    | pass2    | 401      | 501        |

Scenario Outline: Customer adds a review for an ordered product
  Given the customer is logged in with username "<username>" and password "<password>"
  And there exists an order with ID "<order_id>" that includes a product with ID "<product_id>"
  When the customer clicks on the "Add Review" link for the product with ID "<product_id>" in the order details page
  And the customer fills out the review form with rating "<rating>", title "<title>", and description "<description>"
  And the customer submits the review
  Then the system should display a success message: "Thank you for your review. It has been submitted to the administrator for approval."

Examples:
  | username | password | order_id | product_id | rating | title          | description               |
  | user1    | pass1    | 500      | 600        | 5      | Excellent!     | The product was perfect.  |
  | user2    | pass2    | 501      | 601        | 3      | Good but...    | It could be better though.|

```
This set of Gherkin scenarios is designed to cover a variety of functionalities related to order management in the `account/order.php` file, ensuring that all relevant user interactions are tested thoroughly.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/order.php
# ==========================================

```gherkin
# Scenarios for opencart/upload/catalog/controller/account/order.php

Feature: Account Order Management
  As a customer,
  I want to view my orders and their details,
  So that I can keep track of my purchases.

  Background:
    Given the OpenCart system is running with the updated account/order.php file
    And the customer is logged in with token "customer_token_123"
    And the customer has placed orders with IDs 101, 102, and 103

  Scenario: Customer views their order list
    When the customer navigates to the account/order page
    Then the page should display a list of orders with IDs 101, 102, and 103
    And each order entry should include status, date added, product total, total amount, currency code, and view link

  Scenario: Customer navigates to order details page
    When the customer clicks on the view link for order ID 101
    Then the system should display detailed information for order ID 101
    And the detailed information should include payment address, shipping address, products, totals, and history

  Scenario: Customer views order with subscription plan
    Given order ID 102 includes a subscription product
    When the customer clicks on the view link for order ID 102
    Then the system should display the subscription details within the products section of order ID 102

  Scenario: Customer views pagination for orders list
    Given there are more than 10 orders in the account
    When the customer navigates to the account/order page
    Then the system should display a pagination control
    And clicking on the next page link should navigate to page 2 of orders

  Scenario: Unauthenticated user tries to access order list
    Given the customer is not logged in
    When the customer attempts to navigate to the account/order page
    Then the system should redirect them to the login page
    And after logging in, they should be redirected back to the account/order page

  Scenario: Unauthenticated user tries to access order details
    Given the customer is not logged in
    When the customer attempts to navigate to the account/order.info page for an existing order ID
    Then the system should redirect them to the login page
    And after logging in, they should be redirected back to the account/order.info page for that order

  Scenario: Customer views order details with comments
    Given order ID 103 has a comment "Order shipped"
    When the customer clicks on the view link for order ID 103
    Then the system should display the comment "Order shipped" under the history section of order ID 103

  Scenario: Customer views order details with no shipping address
    Given order ID 101 does not have a shipping address
    When the customer clicks on the view link for order ID 101
    Then the system should display an empty shipping address field in the detailed information of order ID 101

  Scenario: Customer views order details with no subscription product
    Given order ID 103 does not include a subscription product
    When the customer clicks on the view link for order ID 103
    Then the system should not display any subscription details within the products section of order ID 103

  Scenario: Customer views order details with formatted addresses
    Given order ID 102 has both payment and shipping addresses specified
    When the customer clicks on the view link for order ID 102
    Then the system should display correctly formatted payment and shipping addresses in the detailed information of order ID 102

  Scenario: Customer views order details with options and files
    Given order ID 103 includes products with additional options, including file uploads
    When the customer clicks on the view link for order ID 103
    Then the system should display all product options in the detailed information of order ID 103
    And if any option is a file upload, it should display only the file name

  Scenario: Customer views order details with trial subscription
    Given order ID 102 includes a subscription product with a trial period
    When the customer clicks on the view link for order ID 102
    Then the system should display the trial period details within the products section of order ID 102

  Scenario: Customer views order details with no trial subscription
    Given order ID 103 includes a subscription product without a trial period
    When the customer clicks on the view link for order ID 103
    Then the system should not display any trial period details within the products section of order ID 103

  Scenario: Customer views order details with total amount calculation
    Given order ID 101 has products with prices and taxes
    When the customer clicks on the view link for order ID 101
    Then the system should display correctly calculated total amount in the totals section of order ID 101

  Scenario: Customer views order details with formatted date added
    Given order ID 102 was placed on "2023-10-01"
    When the customer clicks on the view link for order ID 102
    Then the system should display the date added in a short format (e.g., "Oct 01, 2023") in the detailed information of order ID 102

  Scenario: Customer views pagination control with total orders
    Given there are 15 orders in the account
    When the customer navigates to the account/order page
    Then the system should display a pagination control showing "Showing 1 to 10 of 15 (2 Pages)"

  Scenario: Customer views order details with return link for products
    Given order ID 103 includes products that are eligible for return
    When the customer clicks on the view link for order ID 103
    Then the system should display a return link next to each product in the detailed information of order ID 103

  Scenario: Customer views order details with subscription plan cancellation
    Given order ID 102 includes a subscription product that can be canceled
    When the customer clicks on the view link for order ID 102
    Then the system should display the cancellation details within the products section of order ID 102

  Scenario: Customer views empty orders list
    Given there are no orders in the account
    When the customer navigates to the account/order page
    Then the system should display a message indicating that there are no orders available

  Scenario: Customer views order details with formatted subscription plan duration
    Given order ID 102 includes a subscription product with a specific duration
    When the customer clicks on the view link for order ID 102
    Then the system should display the subscription plan duration in the products section of order ID 102

  Scenario: Customer views order details with formatted trial period frequency
    Given order ID 103 includes a subscription product with a specific trial period frequency
    When the customer clicks on the view link for order ID 103
    Then the system should display the trial period frequency in the products section of order ID 103

  Scenario: Customer views order details with formatted payment method name
    Given order ID 102 was paid using "PayPal"
    When the customer clicks on the view link for order ID 102
    Then the system should display "PayPal" as the payment method in the detailed information of order ID 102

  Scenario: Customer views order details with formatted shipping method name
    Given order ID 103 was shipped using "Flat Rate Shipping"
    When the customer clicks on the view link for order ID 103
    Then the system should display "Flat Rate Shipping" as the shipping method in the detailed information of order ID 103

  Scenario: Customer views order details with formatted invoice number
    Given order ID 102 has an invoice number "INV-101"
    When the customer clicks on the view link for order ID 102
    Then the system should display "INV-101" as the invoice number in the detailed information of order ID 102

  Scenario: Customer views order details with formatted currency values
    Given order ID 103 is placed in USD and the currency value is set to 1.00
    When the customer clicks on the view link for order ID 103
    Then the system should display all monetary amounts in USD with a currency value of 1.00

  Scenario: Customer views order details with formatted product return link
    Given order ID 102 includes products that are eligible for return
    When the customer clicks on the view link for order ID 102
    Then the system should display a return link next to each product in the detailed information of order ID 102

  Scenario: Customer views order details with formatted subscription plan link
    Given order ID 103 includes a subscription product
    When the customer clicks on the view link for order ID 103
    Then the system should display a subscription info link next to each subscription product in the detailed information of order ID 103

  Scenario: Customer views order details with formatted total amount and currency
    Given order ID 102 has a total amount of 150.00 USD
    When the customer clicks on the view link for order ID 102
    Then the system should display "Total: $150.00" in the totals section of order ID 102

  Scenario: Customer views order details with formatted product price and tax
    Given order ID 103 includes a product with a price of 50.00 USD and a tax of 5.00 USD
    When the customer clicks on the view link for order ID 103
    Then the system should display "Price: $50.00" and "Tax: $5.00" for that product in the detailed information of order ID 103

  Scenario: Customer views order details with formatted order status name
    Given order ID 102 has an order status of "Processing"
    When the customer clicks on the view link for order ID 102
    Then the system should display "Status: Processing" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted product options and values
    Given order ID 103 includes a product with options such as size (Large) and color (Blue)
    When the customer clicks on the view link for order ID 103
    Then the system should display "Size: Large" and "Color: Blue" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted product subscription plan name
    Given order ID 102 includes a product with a subscription plan named "Monthly Subscription"
    When the customer clicks on the view link for order ID 102
    Then the system should display "Subscription Plan: Monthly Subscription" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted payment and shipping addresses
    Given order ID 103 has both payment and shipping addresses specified
    When the customer clicks on the view link for order ID 103
    Then the system should display the payment address and shipping address in a readable format in the detailed information of order ID 103

  Scenario: Customer views order details with formatted product return URL
    Given order ID 102 includes products that are eligible for return
    When the customer clicks on the view link for order ID 102
    Then the system should display a valid URL for returning each product in the detailed information of order ID 102

  Scenario: Customer views order details with formatted subscription plan info URL
    Given order ID 103 includes a subscription product
    When the customer clicks on the view link for order ID 103
    Then the system should display a valid URL for viewing the subscription info of each subscription product in the detailed information of order ID 103

  Scenario: Customer views order details with formatted product view URL
    Given order ID 102 includes products that are viewable on the website
    When the customer clicks on the view link for order ID 102
    Then the system should display a valid URL for viewing each product in the detailed information of order ID 102

  Scenario: Customer views order details with formatted subscription plan duration and frequency
    Given order ID 103 includes a subscription product with a duration of "3 months" and frequency of "Monthly"
    When the customer clicks on the view link for order ID 103
    Then the system should display "Duration: 3 Months, Frequency: Monthly" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted subscription plan trial duration and frequency
    Given order ID 102 includes a subscription product with a trial duration of "1 month" and trial frequency of "Monthly"
    When the customer clicks on the view link for order ID 102
    Then the system should display "Trial Duration: 1 Month, Trial Frequency: Monthly" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted subscription plan price and currency
    Given order ID 103 includes a subscription product priced at 50.00 USD
    When the customer clicks on the view link for order ID 103
    Then the system should display "Price: $50.00" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted subscription plan trial price and currency
    Given order ID 102 includes a subscription product with a trial price of 25.00 USD
    When the customer clicks on the view link for order ID 102
    Then the system should display "Trial Price: $25.00" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted subscription plan cycle
    Given order ID 103 includes a subscription product with a cycle of "1"
    When the customer clicks on the view link for order ID 103
    Then the system should display "Cycle: 1" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted subscription plan trial cycle
    Given order ID 102 includes a subscription product with a trial cycle of "1"
    When the customer clicks on the view link for order ID 102
    Then the system should display "Trial Cycle: 1" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted payment method name and additional information
    Given order ID 103 was paid using "Credit Card" with additional info such as card type and last four digits
    When the customer clicks on the view link for order ID 103
    Then the system should display "Payment Method: Credit Card, Visa (XXXX-XXXX-XXXX-4567)" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted shipping method name and additional information
    Given order ID 102 was shipped using "Free Shipping" with no additional info
    When the customer clicks on the view link for order ID 102
    Then the system should display "Shipping Method: Free Shipping" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted product options and values including file uploads
    Given order ID 103 includes a product with options such as size (Large), color (Blue), and an image upload
    When the customer clicks on the view link for order ID 103
    Then the system should display "Size: Large", "Color: Blue", and "Image: filename.jpg" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted product options and values including text input
    Given order ID 102 includes a product with options such as size (Large), color (Blue), and a custom text field
    When the customer clicks on the view link for order ID 102
    Then the system should display "Size: Large", "Color: Blue", and "Custom Text: Your Custom Message" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted product options and values including date input
    Given order ID 103 includes a product with options such as size (Large), color (Blue), and a custom date field
    When the customer clicks on the view link for order ID 103
    Then the system should display "Size: Large", "Color: Blue", and "Custom Date: Oct 25, 2023" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted product options and values including textarea input
    Given order ID 102 includes a product with options such as size (Large), color (Blue), and a custom textarea field
    When the customer clicks on the view link for order ID 102
    Then the system should display "Size: Large", "Color: Blue", and "Custom Textarea: Your Long Custom Message" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted product options and values including radio button selection
    Given order ID 103 includes a product with options such as size (Large), color (Blue), and a radio button selection for delivery time
    When the customer clicks on the view link for order ID 103
    Then the system should display "Size: Large", "Color: Blue", and "Delivery Time: Morning" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted product options and values including checkbox selection
    Given order ID 102 includes a product with options such as size (Large), color (Blue), and a checkbox for adding gift wrapping
    When the customer clicks on the view link for order ID 102
    Then the system should display "Size: Large", "Color: Blue", and "Gift Wrapping: Yes" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted product options and values including select dropdown selection
    Given order ID 103 includes a product with options such as size (Large), color (Blue), and a dropdown for selecting delivery date
    When the customer clicks on the view link for order ID 103
    Then the system should display "Size: Large", "Color: Blue", and "Delivery Date: Oct 25, 2023" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted product options and values including file upload without filename
    Given order ID 102 includes a product with an image upload option but no file was uploaded
    When the customer clicks on the view link for order ID 102
    Then the system should display "Image: No File Uploaded" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted product options and values including text input without value
    Given order ID 103 includes a product with a custom text field option but no text was entered
    When the customer clicks on the view link for order ID 103
    Then the system should display "Custom Text: No Value Entered" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted product options and values including date input without value
    Given order ID 102 includes a product with a custom date field option but no date was selected
    When the customer clicks on the view link for order ID 102
    Then the system should display "Custom Date: No Date Selected" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted product options and values including textarea input without value
    Given order ID 103 includes a product with a custom textarea field option but no text was entered
    When the customer clicks on the view link for order ID 103
    Then the system should display "Custom Textarea: No Value Entered" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted product options and values including radio button selection without value
    Given order ID 102 includes a product with a delivery time radio button option but no option was selected
    When the customer clicks on the view link for order ID 102
    Then the system should display "Delivery Time: No Option Selected" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted product options and values including checkbox selection without value
    Given order ID 103 includes a product with a gift wrapping checkbox option but no option was selected
    When the customer clicks on the view link for order ID 103
    Then the system should display "Gift Wrapping: No Option Selected" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted product options and values including select dropdown selection without value
    Given order ID 102 includes a product with a delivery date dropdown option but no option was selected
    When the customer clicks on the view link for order ID 102
    Then the system should display "Delivery Date: No Option Selected" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted product options and values including multiple selections
    Given order ID 103 includes a product with options such as size (Large), color (Blue), delivery time (Morning), gift wrapping (Yes), custom text (Your Message), custom date (Oct 25, 2023), and image upload (filename.jpg)
    When the customer clicks on the view link for order ID 103
    Then the system should display "Size: Large", "Color: Blue", "Delivery Time: Morning", "Gift Wrapping: Yes", "Custom Text: Your Message", "Custom Date: Oct 25, 2023", and "Image: filename.jpg" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted product options and values including multiple checkbox selections
    Given order ID 102 includes a product with options such as size (Large), color (Blue), gift wrapping (Yes), and add insurance (Yes)
    When the customer clicks on the view link for order ID 102
    Then the system should display "Size: Large", "Color: Blue", "Gift Wrapping: Yes", and "Add Insurance: Yes" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted product options and values including multiple radio button selections
    Given order ID 103 includes a product with options such as size (Large), color (Blue), delivery time (Morning), and payment method (Credit Card)
    When the customer clicks on the view link for order ID 103
    Then the system should display "Size: Large", "Color: Blue", "Delivery Time: Morning", and "Payment Method: Credit Card" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted product options and values including multiple select dropdown selections
    Given order ID 102 includes a product with options such as size (Large), color (Blue), delivery date (Oct 25, 2023), and insurance type (Full Coverage)
    When the customer clicks on the view link for order ID 102
    Then the system should display "Size: Large", "Color: Blue", "Delivery Date: Oct 25, 2023", and "Insurance Type: Full Coverage" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted product options and values including multiple file uploads
    Given order ID 103 includes a product with options such as size (Large), color (Blue), image upload (filename.jpg), and document upload (document.pdf)
    When the customer clicks on the view link for order ID 103
    Then the system should display "Size: Large", "Color: Blue", "Image: filename.jpg", and "Document: document.pdf" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted product options and values including multiple textarea inputs
    Given order ID 102 includes a product with options such as size (Large), color (Blue), custom text (Your Message), and additional instructions (Please handle with care)
    When the customer clicks on the view link for order ID 102
    Then the system should display "Size: Large", "Color: Blue", "Custom Text: Your Message", and "Additional Instructions: Please handle with care" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted product options and values including multiple date inputs
    Given order ID 103 includes a product with options such as size (Large), color (Blue), delivery date (Oct 25, 2023), and event date (Nov 25, 2023)
    When the customer clicks on the view link for order ID 103
    Then the system should display "Size: Large", "Color: Blue", "Delivery Date: Oct 25, 2023", and "Event Date: Nov 25, 2023" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted product options and values including multiple custom fields
    Given order ID 102 includes a product with options such as size (Large), color (Blue), delivery time (Morning), gift wrapping (Yes), custom text (Your Message), custom date (Oct 25, 2023), image upload (filename.jpg), document upload (document.pdf), additional instructions (Please handle with care), event date (Nov 25, 2023), insurance type (Full Coverage), and payment method (Credit Card)
    When the customer clicks on the view link for order ID 102
    Then the system should display "Size: Large", "Color: Blue", "Delivery Time: Morning", "Gift Wrapping: Yes", "Custom Text: Your Message", "Custom Date: Oct 25, 2023", "Image: filename.jpg", "Document: document.pdf", "Additional Instructions: Please handle with care", "Event Date: Nov 25, 2023", "Insurance Type: Full Coverage", and "Payment Method: Credit Card" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted product options and values including multiple custom fields without values
    Given order ID 103 includes a product with options such as size (Large), color (Blue), delivery time, gift wrapping, custom text, custom date, image upload, document upload, additional instructions, event date, insurance type, and payment method but no values were provided for any of the optional fields
    When the customer clicks on the view link for order ID 103
    Then the system should display "Size: Large", "Color: Blue", "Delivery Time: No Option Selected", "Gift Wrapping: No Option Selected", "Custom Text: No Value Entered", "Custom Date: No Date Selected", "Image: No File Uploaded", "Document: No File Uploaded", "Additional Instructions: No Value Entered", "Event Date: No Date Selected", "Insurance Type: No Option Selected", and "Payment Method: No Option Selected" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted product options and values including multiple custom fields with partial values
    Given order ID 102 includes a product with options such as size (Large), color (Blue), delivery time (Morning), gift wrapping, custom text (Your Message), custom date, image upload, document upload, additional instructions, event date, insurance type, and payment method but only some of the optional fields were provided
    When the customer clicks on the view link for order ID 102
    Then the system should display "Size: Large", "Color: Blue", "Delivery Time: Morning", "Gift Wrapping: No Option Selected", "Custom Text: Your Message", "Custom Date: No Date Selected", "Image: No File Uploaded", "Document: No File Uploaded", "Additional Instructions: No Value Entered", "Event Date: No Date Selected", "Insurance Type: No Option Selected", and "Payment Method: No Option Selected" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted product options and values including multiple custom fields with all values
    Given order ID 103 includes a product with options such as size (Large), color (Blue), delivery time (Morning), gift wrapping (Yes), custom text (Your Message), custom date (Oct 25, 2023), image upload (filename.jpg), document upload (document.pdf), additional instructions (Please handle with care), event date (Nov 25, 2023), insurance type (Full Coverage), and payment method (Credit Card) and all values were provided
    When the customer clicks on the view link for order ID 103
    Then the system should display "Size: Large", "Color: Blue", "Delivery Time: Morning", "Gift Wrapping: Yes", "Custom Text: Your Message", "Custom Date: Oct 25, 2023", "Image: filename.jpg", "Document: document.pdf", "Additional Instructions: Please handle with care", "Event Date: Nov 25, 2023", "Insurance Type: Full Coverage", and "Payment Method: Credit Card" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted product options and values including multiple custom fields with mixed data types
    Given order ID 102 includes a product with options such as size (Large), color (Blue), delivery time (Morning), gift wrapping (Yes), custom text (Your Message), custom date (Oct 25, 2023), image upload (filename.jpg), document upload (document.pdf), additional instructions (Please handle with care), event date (Nov 25, 2023), insurance type (Full Coverage), and payment method (Credit Card) and all values were provided
    When the customer clicks on the view link for order ID 102
    Then the system should display "Size: Large", "Color: Blue", "Delivery Time: Morning", "Gift Wrapping: Yes", "Custom Text: Your Message", "Custom Date: Oct 25, 2023", "Image: filename.jpg", "Document: document.pdf", "Additional Instructions: Please handle with care", "Event Date: Nov 25, 2023", "Insurance Type: Full Coverage", and "Payment Method: Credit Card" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted product options and values including multiple custom fields with mixed data types and no values
    Given order ID 103 includes a product with options such as size (Large), color (Blue), delivery time, gift wrapping, custom text, custom date, image upload, document upload, additional instructions, event date, insurance type, and payment method but no values were provided for any of the optional fields
    When the customer clicks on the view link for order ID 103
    Then the system should display "Size: Large", "Color: Blue", "Delivery Time: No Option Selected", "Gift Wrapping: No Option Selected", "Custom Text: No Value Entered", "Custom Date: No Date Selected", "Image: No File Uploaded", "Document: No File Uploaded", "Additional Instructions: No Value Entered", "Event Date: No Date Selected", "Insurance Type: No Option Selected", and "Payment Method: No Option Selected" in the detailed information of order ID 103

  Scenario: Customer views order details with formatted product options and values including multiple custom fields with mixed data types and partial values
    Given order ID 102 includes a product with options such as size (Large), color (Blue), delivery time (Morning), gift wrapping, custom text (Your Message), custom date, image upload, document upload, additional instructions, event date, insurance type, and payment method but only some of the optional fields were provided
    When the customer clicks on the view link for order ID 102
    Then the system should display "Size: Large", "Color: Blue", "Delivery Time: Morning", "Gift Wrapping: No Option Selected", "Custom Text: Your Message", "Custom Date: No Date Selected", "Image: No File Uploaded", "Document: No File Uploaded", "Additional Instructions: No Value Entered", "Event Date: No Date Selected", "Insurance Type: No Option Selected", and "Payment Method: No Option Selected" in the detailed information of order ID 102

  Scenario: Customer views order details with formatted product options and values including multiple custom fields with mixed data types and all values
    Given order ID 103 includes a product with options such as size (Large), color (Blue), delivery time (Morning), gift wrapping (Yes), custom text (Your Message), custom date (Oct 25, 2023), image upload (filename.jpg), document upload (document.pdf), additional instructions (Please handle with care), event date (Nov 25, 2023), insurance type (Full Coverage), and payment method (Credit Card) and all values were provided
    When the customer clicks on the view link for order ID 103
    Then the system should display "Size: Large", "Color: Blue", "Delivery Time: Morning", "Gift Wrapping: Yes", "Custom Text: Your Message", "Custom Date: Oct 25, 2023", "Image: filename.jpg", "Document: document.pdf", "Additional Instructions: Please handle with care", "Event Date: Nov 25, 2023", "Insurance Type: Full Coverage", and "Payment Method: Credit Card" in the detailed information of order ID 103
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/authorize.php
# ==========================================

```gherkin
# Scenarios for testing the opencart/upload/catalog/controller/account/authorize.php file

Feature: Account Authorization
  As a user,
  I want to authorize my account,
  So that I can manage my orders and personal details.

Scenario Outline: User attempts to access the authorization page
  Given the user is logged out
  When the user navigates to the "/account/authorize" URL
  Then the user should be redirected to the login page

Scenario Outline: Authorized user accesses the authorization page
  Given the user is logged in with valid credentials
  When the user navigates to the "/account/authorize" URL
  Then the user should see the account details page

Scenario Outline: User attempts to authorize without providing required fields
  Given the user is logged in with valid credentials
  And the user is on the authorization page
  When the user submits the form without filling out <field>
  Then an error message "<error>" should be displayed

Examples:
  | field     | error                          |
  | password  | Password must be between 4 and 20 characters! |

Scenario Outline: User attempts to authorize with incorrect credentials
  Given the user is logged in with valid credentials
  And the user is on the authorization page
  When the user enters an incorrect <field>
  Then an error message "<error>" should be displayed

Examples:
  | field     | error                          |
  | password  | Incorrect password!            |

Scenario Outline: User successfully authorizes their account
  Given the user is logged in with valid credentials
  And the user is on the authorization page
  When the user enters a correct <field>
  Then the user should see the confirmation message "<message>"

Examples:
  | field     | message                          |
  | password  | Account authorized successfully! |

Scenario Outline: User attempts to authorize while being banned
  Given the user account is banned
  And the user is logged in with valid credentials
  When the user navigates to the "/account/authorize" URL
  Then an error message "Your account has been disabled!" should be displayed

Scenario Outline: User attempts to authorize from a different IP address after login lockout
  Given the user has exceeded the allowed number of failed login attempts
  And the user is trying to log in from a new IP address
  When the user navigates to the "/account/authorize" URL
  Then an error message "Warning: Your account has been locked due to too many failed login attempts. Please try again later." should be displayed

Scenario Outline: User successfully logs in after the lockout period ends
  Given the user has exceeded the allowed number of failed login attempts
  And the lockout period has ended
  When the user navigates to the "/account/authorize" URL
  Then the user should see the login form without any error messages

Scenario Outline: User logs out and tries to access the authorization page
  Given the user is logged in with valid credentials
  When the user logs out
  And the user attempts to navigate to the "/account/authorize" URL
  Then the user should be redirected to the login page

Scenario Outline: User accesses the authorization page after changing their password
  Given the user has changed their account password
  And the user is logged in with the new password
  When the user navigates to the "/account/authorize" URL
  Then the user should see the account details page without any issues
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/authorize.php
# ==========================================

```gherkin
Feature: Account Authorization Functionality

  Background:
    Given I am logged in as a customer
    And I have navigated to the account authorization page

  Scenario: Customer is not logged in, should be redirected to login page
    Given I am not logged in
    When I navigate to the account authorization page
    Then I should be redirected to the login page

  Scenario: Valid token exists and total attempts are less than or equal to 2, should display authorization form
    Given a valid token exists for my customer account
    And the total attempts are less than or equal to 2
    When I navigate to the account authorization page
    Then I should see the authorization form

  Scenario: Valid token exists but total attempts exceed 2, should be redirected to reset page
    Given a valid token exists for my customer account
    And the total attempts exceed 2
    When I navigate to the account authorization page
    Then I should be redirected to the authorize reset page

  Scenario: No token exists, should create new token and set cookie
    Given no token exists for my customer account
    When I navigate to the account authorization page
    Then a new token should be created
    And a cookie named 'customer_authorize' should be set with the new token

  Scenario: Customer requests code via AJAX, valid token and customer is logged in, should send code
    Given a valid token exists for my customer account
    And I am logged in as a customer
    When I request a code via AJAX on the authorization page
    Then I should receive a success message indicating the code has been sent

  Scenario: Customer submits correct code via AJAX, should reset attempts and redirect to original page
    Given a valid token exists for my customer account
    And I am logged in as a customer
    And I have requested a code
    When I submit the correct code via AJAX on the authorization page
    Then the total attempts should be reset to 0
    And the status of the token should be set to true
    And I should receive a redirect URL to the original page

  Scenario: Customer submits incorrect code via AJAX, should increment attempts and show error message
    Given a valid token exists for my customer account
    And I am logged in as a customer
    And I have requested a code
    When I submit an incorrect code via AJAX on the authorization page
    Then the total attempts should be incremented by 1
    And I should receive an error message indicating the code is invalid

  Scenario: Customer submits incorrect code three times, should redirect to reset page
    Given a valid token exists for my customer account
    And I am logged in as a customer
    And I have requested a code
    When I submit incorrect codes three times via AJAX on the authorization page
    Then the total attempts should be incremented by 3
    And I should receive a redirect URL to the authorize reset page

  Scenario: Customer navigates to unlock page, should display reset form
    Given a valid token exists for my customer account
    And the total attempts exceed 2
    When I navigate to the authorize reset page
    Then I should see the reset form

  Scenario: Customer requests reset code via AJAX, should send reset link
    Given a valid token exists for my customer account
    And the total attempts exceed 2
    When I request a reset code via AJAX on the authorize reset page
    Then I should receive a success message indicating the reset link has been sent

  Scenario: Customer follows unlock link with correct email and code, should reset authorizations and log out customer
    Given an authorization reset token exists for my customer account
    When I follow the unlock link with the correct email and code
    Then all authorizations for my customer account should be reset
    And I should be logged out of the account
    And I should see a message indicating successful unlock

  Scenario: Customer follows unlock link with incorrect email or code, should log out customer and show failure message
    Given an authorization reset token exists for my customer account
    When I follow the unlock link with an incorrect email or code
    Then all authorizations for my customer account should not be reset
    And I should be logged out of the account
    And I should see a message indicating the operation failed
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/address.php
# ==========================================

```gherkin

# Scenarios related to the Account Address management in OpenCart

Feature: Managing Addresses in User Account

  Background:
    Given I am logged into my account on the Opencart website

  Scenario: Adding a new address for the user account
    When I navigate to the "Address Book" page
    And I click on the "New Address" button
    Then I should be presented with a form to enter new address details
    When I fill in all required fields with valid information such as First Name, Last Name, Address 1, City, Postcode, Country, and Region/State
    And I agree to the privacy policy if prompted
    And I click on the "Continue" button
    Then the new address should be successfully added to my address book
    And I should see a confirmation message indicating successful addition of the address

  Scenario: Editing an existing address in the user account
    When I navigate to the "Address Book" page
    And there is at least one existing address listed
    And I click on the "Edit" button for the first listed address
    Then I should be presented with a form pre-filled with the current address details
    When I modify some of the fields, such as changing the First Name and Address 1 to new values
    And I agree to the privacy policy if prompted
    And I click on the "Continue" button
    Then the selected address should be updated with the new information provided
    And I should see a confirmation message indicating successful update of the address

  Scenario: Deleting an existing address from the user account
    When I navigate to the "Address Book" page
    And there is at least one existing address listed
    And I click on the "Delete" button for the first listed address
    Then a confirmation dialog should appear asking if I am sure about deleting the address
    When I confirm the deletion by clicking on the appropriate option (e.g., OK or Yes)
    Then the selected address should be removed from my address book
    And I should see a confirmation message indicating successful deletion of the address

  Scenario: Adding an address with invalid information
    When I navigate to the "Address Book" page
    And I click on the "New Address" button
    Then I should be presented with a form to enter new address details
    When I leave some required fields blank, such as First Name and Postcode
    And I agree to the privacy policy if prompted
    And I click on the "Continue" button
    Then I should see validation error messages indicating which fields are required

  Scenario: Editing an address with invalid information
    When I navigate to the "Address Book" page
    And there is at least one existing address listed
    And I click on the "Edit" button for the first listed address
    Then I should be presented with a form pre-filled with the current address details
    When I clear some required fields, such as Last Name and Address 1
    And I agree to the privacy policy if prompted
    And I click on the "Continue" button
    Then I should see validation error messages indicating which fields are required

  Scenario: Attempting to delete the last remaining address in the user account
    When I navigate to the "Address Book" page
    And there is only one address listed
    And I click on the "Delete" button for that address
    Then a confirmation dialog should appear asking if I am sure about deleting the address
    When I confirm the deletion by clicking on the appropriate option (e.g., OK or Yes)
    Then I should see an error message indicating that at least one address must be kept in the account

  Scenario: Adding multiple addresses up to the limit
    Given my account allows a maximum of five addresses
    And there are currently four addresses listed in the "Address Book"
    When I navigate to the "Address Book" page
    And I click on the "New Address" button
    Then I should be presented with a form to enter new address details
    When I fill in all required fields with valid information such as First Name, Last Name, Address 1, City, Postcode, Country, and Region/State
    And I agree to the privacy policy if prompted
    And I click on the "Continue" button
    Then the new address should be successfully added to my address book
    And I should see a confirmation message indicating successful addition of the address

  Scenario: Attempting to add more addresses than allowed
    Given my account allows a maximum of five addresses
    And there are already five addresses listed in the "Address Book"
    When I navigate to the "Address Book" page
    Then I should not see the "New Address" button
    Or I should see an error message stating that the maximum number of addresses has been reached

  Scenario: Adding an address with special characters in the fields
    When I navigate to the "Address Book" page
    And I click on the "New Address" button
    Then I should be presented with a form to enter new address details
    When I fill in all required fields with information containing special characters, such as First Name: O'Reilly, Last Name: Smith-Williams, Address 1: 123, Oak St. #4B
    And I agree to the privacy policy if prompted
    And I click on the "Continue" button
    Then the new address should be successfully added to my address book with special characters preserved
    And I should see a confirmation message indicating successful addition of the address

  Scenario: Adding an address with maximum length in each field
    When I navigate to the "Address Book" page
    And I click on the "New Address" button
    Then I should be presented with a form to enter new address details
    When I fill in all required fields with information reaching the maximum length allowed by the system for each field (e.g., First Name: AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA, Last Name: BBBBBBBBBBBBBBBBBBBBBBBBBBBB)
    And I agree to the privacy policy if prompted
    And I click on the "Continue" button
    Then the new address should be successfully added to my address book with all fields at maximum length
    And I should see a confirmation message indicating successful addition of the address

  Scenario: Adding an address with minimum required information
    When I navigate to the "Address Book" page
    And I click on the "New Address" button
    Then I should be presented with a form to enter new address details
    When I fill in only the minimum required fields, such as First Name, Last Name, Address 1, City, Postcode, Country, and Region/State
    And I agree to the privacy policy if prompted
    And I click on the "Continue" button
    Then the new address should be successfully added to my address book with only the minimum required information
    And I should see a confirmation message indicating successful addition of the address

```



# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/address.php
# ==========================================

```gherkin
Feature: Account Address Management
  As a customer,
  I want to manage my address book,
  So that I can keep track of all my addresses for shipping and billing purposes.

Scenario Outline: Accessing the Address Page Without Login Redirects to Login Page
  Given I am not logged in
  When I access <page>
  Then I should be redirected to the login page
  And the redirect URL should contain "account/login"
  And the session should have a redirect key with value "<redirect_url>"

  Examples:
    | page                                  | redirect_url                                      |
    | account/address                       | account/address                                   |
    | account/address/form                  | account/address.form                              |
    | account/address/save                  | account/address.save                              |

Scenario: Viewing the Address List Page
  Given I am logged in as a customer with ID <customer_id>
  When I access the address list page
  Then I should see my addresses listed
  And each address should have an "Edit" and "Delete" option

  Examples:
    | customer_id |
    | 1           |

Scenario: Adding a New Address
  Given I am logged in as a customer with ID <customer_id>
  When I access the address form page
  And I fill in the following details:
    | Field         | Value         |
    | firstname     | John          |
    | lastname      | Doe           |
    | company       | Example Co.   |
    | address_1     | 123 Main St   |
    | address_2     | Suite 456     |
    | city          | Anytown       |
    | postcode      | 12345         |
    | country_id    | <country_id>  |
    | zone_id       | <zone_id>     |
  And I submit the form
  Then a new address should be added to my account
  And I should be redirected to the address list page with a success message

  Examples:
    | customer_id | country_id | zone_id |
    | 1           | 223        | 125     |

Scenario: Editing an Existing Address
  Given I am logged in as a customer with ID <customer_id>
  And I have an address with ID <address_id>
  When I access the edit form for the address with ID <address_id>
  And I update the following details:
    | Field         | Value            |
    | firstname     | John             |
    | lastname      | Doe              |
    | company       | Updated Co.      |
    | address_1     | 456 Elm St       |
    | address_2     | Apt 789          |
    | city          | Othertown        |
    | postcode      | 67890            |
    | country_id    | <country_id>     |
    | zone_id       | <zone_id>        |
  And I submit the form
  Then the address with ID <address_id> should be updated in my account
  And I should be redirected to the address list page with a success message

  Examples:
    | customer_id | address_id | country_id | zone_id |
    | 1           | 10          | 223        | 125     |

Scenario: Deleting an Existing Address
  Given I am logged in as a customer with ID <customer_id>
  And I have an address with ID <address_id>
  When I click the "Delete" button for the address with ID <address_id>
  Then the address with ID <address_id> should be removed from my account
  And I should see a success message on the address list page

  Examples:
    | customer_id | address_id |
    | 1           | 10         |

Scenario: Attempting to Save an Address with Missing Required Fields
  Given I am logged in as a customer with ID <customer_id>
  When I access the address form page
  And I leave the following fields empty:
    | Field       |
    | firstname   |
    | lastname    |
    | address_1   |
    | city        |
    | postcode    |
    | country_id  |
    | zone_id     |
  And I submit the form
  Then I should see validation errors for the missing fields

  Examples:
    | customer_id |
    | 1           |

Scenario: Attempting to Save an Address with Invalid Postcode for a Country Requiring it
  Given I am logged in as a customer with ID <customer_id>
  And the country with ID <country_id> requires a postcode
  When I access the address form page
  And I fill in the following details:
    | Field         | Value        |
    | firstname     | John         |
    | lastname      | Doe          |
    | company       | Example Co.  |
    | address_1     | 123 Main St  |
    | city          | Anytown      |
    | postcode      | A            |
    | country_id    | <country_id> |
  And I submit the form
  Then I should see a validation error for the postcode

  Examples:
    | customer_id | country_id |
    | 1           | 223        |

Scenario: Attempting to Set Non-Default Address as Default When Current Default Address Exists
  Given I am logged in as a customer with ID <customer_id>
  And I have an existing default address with ID <default_address_id>
  And I access the edit form for a non-default address with ID <address_id>
  When I check the "Set as Default" option and submit the form
  Then I should see a warning that the current default address cannot be unset

  Examples:
    | customer_id | default_address_id | address_id |
    | 1           | 10                 | 11         |

Scenario: Uploading Files in Address Form Exceeding File Size Limit
  Given I am logged in as a customer with ID <customer_id>
  And the maximum file size for uploads is set to <max_size> MB
  When I access the address form page
  And I attempt to upload a file larger than <max_size> MB
  Then I should see an error message indicating the file exceeds the allowed size

  Examples:
    | customer_id | max_size |
    | 1           | 2        |

Scenario: Accessing the Address List via AJAX Call
  Given I am logged in as a customer with ID <customer_id>
  When I make an AJAX request to account/address/list
  Then I should receive a response containing my address list

  Examples:
    | customer_id |
    | 1           |
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/register.php
# ==========================================

```gherkin

Feature: Account Registration Functionality
  As a user,
  I want to register for an account on the OpenCart platform,
  So that I can make purchases and manage my orders.

Background:
  Given I am on the OpenCart website
  And I navigate to the "Register" page

Scenario: User successfully registers with valid data
  When I fill in the required fields with valid information
    | First Name   | Last Name  | E-Mail         | Password |
    | John         | Doe        | john.doe@example.com | securePassword123 |
  And I agree to the privacy policy
  And I click on the "Continue" button
  Then I should be redirected to the account success page
  And a confirmation message should be displayed: "Your Account Has Been Created!"

Scenario: User fails to register due to missing required fields
  When I leave some required fields empty
    | First Name   | Last Name  | E-Mail         | Password |
    | John         |            |                |          |
  And I agree to the privacy policy
  And I click on the "Continue" button
  Then I should remain on the registration page
  And error messages should be displayed for the empty fields

Scenario: User fails to register with an invalid email format
  When I fill in the required fields with valid information except for an invalid email address
    | First Name   | Last Name  | E-Mail         | Password |
    | John         | Doe        | john.doe       | securePassword123 |
  And I agree to the privacy policy
  And I click on the "Continue" button
  Then I should remain on the registration page
  And an error message should be displayed: "E-Mail Address does not appear to be valid!"

Scenario: User fails to register with a password that does not meet requirements
  When I fill in the required fields with valid information except for a weak password
    | First Name   | Last Name  | E-Mail         | Password |
    | John         | Doe        | john.doe@example.com | weakpass |
  And I agree to the privacy policy
  And I click on the "Continue" button
  Then I should remain on the registration page
  And an error message should be displayed: "Password must be between 4 and 20 characters!"

Scenario: User fails to register due to disagreement with privacy policy
  When I fill in the required fields with valid information
    | First Name   | Last Name  | E-Mail         | Password |
    | John         | Doe        | john.doe@example.com | securePassword123 |
  And I do not agree to the privacy policy
  And I click on the "Continue" button
  Then I should remain on the registration page
  And an error message should be displayed: "You must agree to the Privacy Policy!"

Scenario: User is redirected back to login page after successful registration
  When I fill in the required fields with valid information
    | First Name   | Last Name  | E-Mail         | Password |
    | John         | Doe        | john.doe@example.com | securePassword123 |
  And I agree to the privacy policy
  And I click on the "Continue" button
  Then I should be redirected to the account success page
  When I navigate back to the home page
  Then I should see the login link in the header or footer

Scenario: User attempts to register with an already registered email address
  Given a user is already registered with email "jane.doe@example.com"
  When I fill in the required fields with valid information including the already registered email
    | First Name   | Last Name  | E-Mail         | Password |
    | Jane         | Doe        | jane.doe@example.com | securePassword123 |
  And I agree to the privacy policy
  And I click on the "Continue" button
  Then I should remain on the registration page
  And an error message should be displayed: "E-Mail Address is already registered!"

```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/register.php
# ==========================================

```gherkin
Feature: Account Registration Functionality

  Background:
    Given I am on the OpenCart website
    And the language is set to English

  Scenario Outline: User attempts to register with valid data
    When I navigate to the account registration page
    And I fill in the following details:
      | Field             | Value                 |
      |-------------------|-----------------------|
      | First Name        | <first_name>          |
      | Last Name         | <last_name>           |
      | Email             | <email>               |
      | Telephone         | <telephone>           |
      | Password          | <password>            |
      | Confirm Password  | <confirm_password>    |
    And I accept the terms and conditions
    And I click on the register button
    Then I should be redirected to the account success page

    Examples:
      | first_name | last_name | email           | telephone   | password | confirm_password |
      | John       | Doe       | john@example.com| 1234567890  | Password123! | Password123! |

  Scenario Outline: User attempts to register with an already existing email
    Given I have an account registered with the email <email>
    When I navigate to the account registration page
    And I fill in the following details:
      | Field             | Value                 |
      |-------------------|-----------------------|
      | First Name        | John                  |
      | Last Name         | Doe                   |
      | Email             | <email>               |
      | Telephone         | 1234567890            |
      | Password          | Password123!          |
      | Confirm Password  | Password123!          |
    And I accept the terms and conditions
    And I click on the register button
    Then I should see an error message "Warning: E-Mail Address is already registered!"

    Examples:
      | email              |
      | john@example.com   |

  Scenario Outline: User attempts to register with invalid data (missing required fields)
    When I navigate to the account registration page
    And I fill in the following details:
      | Field             | Value                 |
      |-------------------|-----------------------|
      | First Name        | <first_name>          |
      | Last Name         | <last_name>           |
      | Email             | <email>               |
      | Telephone         | <telephone>           |
      | Password          | <password>            |
      | Confirm Password  | <confirm_password>    |
    And I accept the terms and conditions
    And I click on the register button
    Then I should see validation errors for the following fields:
      | Field             |
      |-------------------|
      | <error_field>     |

    Examples:
      | first_name | last_name | email  | telephone   | password       | confirm_password | error_field          |
      |            | Doe       | johndoe@example.com| 1234567890      | Password123!     | Password123!         | First Name           |
      | John       |         | johndoe@example.com| 1234567890      | Password123!     | Password123!         | Last Name            |
      | John       | Doe       |               | 1234567890      | Password123!     | Password123!         | E-Mail               |
      | John       | Doe       | johndoe@example.com|                 | Password123!     | Password123!         | Telephone            |
      | John       | Doe       | johndoe@example.com| 1234567890      |                  | Password123!         | Password             |

  Scenario Outline: User attempts to register with an invalid email format
    When I navigate to the account registration page
    And I fill in the following details:
      | Field             | Value                 |
      |-------------------|-----------------------|
      | First Name        | John                  |
      | Last Name         | Doe                   |
      | Email             | <email>               |
      | Telephone         | 1234567890            |
      | Password          | Password123!          |
      | Confirm Password  | Password123!          |
    And I accept the terms and conditions
    And I click on the register button
    Then I should see an error message "Warning: E-Mail Address does not appear to be valid!"

    Examples:
      | email              |
      | johnexample.com    |

  Scenario Outline: User attempts to register with a password that does not meet the requirements
    When I navigate to the account registration page
    And I fill in the following details:
      | Field             | Value                 |
      |-------------------|-----------------------|
      | First Name        | John                  |
      | Last Name         | Doe                   |
      | Email             | john@example.com      |
      | Telephone         | 1234567890            |
      | Password          | <password>            |
      | Confirm Password  | <confirm_password>    |
    And I accept the terms and conditions
    And I click on the register button
    Then I should see a password validation error message "<error_message>"

    Examples:
      | password       | confirm_password | error_message                                      |
      | short          | short            | Warning: Password must be between 40 and 8 character!|
      | NoUpper123!    | NoUpper123!      | Warning: Password must contain at least one uppercase letter, one lowercase letter, one number, and one symbol, and be at least <config_password_length> characters long! |
      | NOLOWER123!    | NOLOWER123!      | Warning: Password must contain at least one uppercase letter, one lowercase letter, one number, and one symbol, and be at least <config_password_length> characters long! |
      | Nolower123     | Nolower123       | Warning: Password must contain at least one uppercase letter, one lowercase letter, one number, and one symbol, and be at least <config_password_length> characters long! |
      | NOLOWER123!    | NOLOWER123!      | Warning: Password must contain at least one uppercase letter, one lowercase letter, one number, and one symbol, and be at least <config_password_length> characters long! |

  Scenario Outline: User attempts to register without agreeing to terms and conditions
    When I navigate to the account registration page
    And I fill in the following details:
      | Field             | Value                 |
      |-------------------|-----------------------|
      | First Name        | John                  |
      | Last Name         | Doe                   |
      | Email             | john@example.com      |
      | Telephone         | 1234567890            |
      | Password          | Password123!          |
      | Confirm Password  | Password123!          |
    And I do not accept the terms and conditions
    And I click on the register button
    Then I should see an error message "Warning: You must agree to the <information_title>!"

    Examples:
      | information_title                 |
      | Terms & Conditions of Use         |

  Scenario Outline: User attempts to register with invalid captcha
    Given a captcha is enabled for the registration page
    When I navigate to the account registration page
    And I fill in the following details:
      | Field             | Value                 |
      |-------------------|-----------------------|
      | First Name        | John                  |
      | Last Name         | Doe                   |
      | Email             | john@example.com      |
      | Telephone         | 1234567890            |
      | Password          | Password123!          |
      | Confirm Password  | Password123!          |
    And I enter an invalid captcha response
    And I accept the terms and conditions
    And I click on the register button
    Then I should see a captcha validation error message "<error_message>"

    Examples:
      | error_message                 |
      | Warning: Incorrect CAPTCHA code entered!|
```

These Gherkin scenarios are designed to test various aspects of the account registration process as defined in the provided PHP file, ensuring that it handles valid and invalid input cases appropriately.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/logout.php
# ==========================================

```gherkin
Feature: Account Logout Functionality

  Scenario: User successfully logs out from their account
    Given the user is logged into their OpenCart account
    When the user navigates to the logout page
    Then the system should log the user out of their account
    And the user should be redirected to the homepage
    And a success message "You have been logged off your account. It was nice having you with us!" should be displayed

  Scenario: User attempts to access an account-restricted page after logging out
    Given the user has just logged out of their OpenCart account
    When the user tries to access the account dashboard
    Then the system should deny access to the account dashboard
    And the user should be redirected to the login page
    And a warning message "Warning: You must be logged in to view this page!" should be displayed

  Scenario: User logs out from multiple devices simultaneously
    Given the user is logged into their OpenCart account on multiple devices
    When the user navigates to the logout page on one device
    Then the system should log the user out of all devices
    And the user should be redirected to the homepage on the device they initiated the logout from
    And a success message "You have been logged off your account. It was nice having you with us!" should be displayed

  Scenario: User logs out and then tries to access recently added items in their cart
    Given the user has items added to their shopping cart while logged in
    When the user navigates to the logout page
    Then the system should log the user out of their account
    And the user's shopping cart should remain intact after logging out
    And when the user accesses the shopping cart from a guest session, the previously added items should be displayed

  Scenario: User logs out and then tries to access order history
    Given the user has placed orders while logged in
    When the user navigates to the logout page
    Then the system should log the user out of their account
    And when the user attempts to view their order history
    The system should deny access to the order history page
    And the user should be redirected to the login page
    And a warning message "Warning: You must be logged in to view this page!" should be displayed

  Scenario: User logs out and then tries to navigate back to account settings via browser's back button
    Given the user has navigated to their account settings page while logged in
    When the user navigates to the logout page and confirms logout
    Then the system should log the user out of their account
    And when the user attempts to go back to the account settings using the browser's back button
    The system should deny access to the account settings page
    And the user should be redirected to the login page
    And a warning message "Warning: You must be logged in to view this page!" should be displayed
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/logout.php
# ==========================================

```gherkin
Feature: Account Logout Functionality

  Scenario: User is logged in and logs out successfully
    Given the user is logged into their account
    When they navigate to the logout page
    Then they should be redirected to the same logout page URL with language parameter
    And the customer session data should be cleared including order_id, customer details, tokens, shipping and payment addresses/methods, comments, coupons, and rewards
    And the user should see a success message indicating successful logout
    And the user should not have access to account-specific pages

  Scenario: User is already logged out and navigates to the logout page
    Given the user is not logged into their account
    When they navigate to the logout page
    Then they should see the logout page without any redirection
    And the customer session data should remain unchanged
    And the user should see a success message indicating that they are already logged out or have successfully been redirected to the homepage

  Scenario: User logs out and is redirected to the home page
    Given the user is logged into their account
    When they navigate to the logout page
    Then after logging out, they should be redirected to the home page with the correct language parameter
    And the customer session data should be cleared as expected

  Scenario: Breadcrumb navigation on the logout page
    Given the user navigates to the logout page
    Then the breadcrumb trail should display three links:
      | Text              | Href                                          |
      |-------------------|-----------------------------------------------|
      | Home              | common/home with language parameter           |
      | Account           | account/account with language parameter       |
      | Logout            | account/logout with language parameter        |

  Scenario: Continue button functionality on the logout page
    Given the user is on the logout page
    When they click the "Continue" button
    Then they should be redirected to the home page with the correct language parameter

  Scenario: Page layout and components loaded correctly on the logout page
    Given the user navigates to the logout page
    Then the following components should be loaded:
      | Component          |
      |--------------------|
      | Column Left        |
      | Column Right       |
      | Content Top        |
      | Content Bottom     |
      | Footer             |
      | Header             |

  Scenario: Language-specific content is displayed on the logout page
    Given the user navigates to the logout page with a specific language parameter
    Then all text elements on the logout page should be in the specified language

  Scenario: Customer session tokens are cleared upon logout
    Given the user is logged into their account and has valid customer tokens set
    When they navigate to the logout page
    Then the customer_token session data should be unset after logging out

  Scenario: Order-related session data is cleared upon logout
    Given the user is logged into their account and has an order_id in their session
    When they navigate to the logout page
    Then the order_id session data should be unset after logging out
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/account.php
# ==========================================

```gherkin
# Scenarios for opencart/upload/catalog/controller/account/account.php

Feature: Account Controller Functionalities
  As a user,
  I want to interact with my account on the OpenCart platform,
  So that I can manage my personal information, orders, and preferences.

Scenario Outline: User navigates to their account page after logging in
  Given I am logged in as a customer with username "<username>" and password "<password>"
  When I navigate to the account page
  Then I should see the account dashboard
  And I should see links for "Edit Account", "Password", "Addresses", "Wishlist", "Order History", and "Newsletter"

Examples:
  | username     | password    |
  | testuser     | testpass123 |

Scenario: User edits their account information successfully
  Given I am logged in as a customer with username "testuser" and password "testpass123"
  And I navigate to the account page
  When I click on the "Edit Account" link
  And I update my firstname to "<new_firstname>" and lastname to "<new_lastname>"
  And I submit the form
  Then I should see a success message indicating that the account has been updated successfully

Examples:
  | new_firstname | new_lastname |
  | John          | Doe          |

Scenario: User updates their password successfully
  Given I am logged in as a customer with username "testuser" and password "testpass123"
  And I navigate to the account page
  When I click on the "Password" link
  And I enter my current password "testpass123"
  And I set a new password "<new_password>" and confirm it
  And I submit the form
  Then I should see a success message indicating that the password has been updated successfully

Examples:
  | new_password |
  | securePass456|

Scenario: User adds a new address to their account
  Given I am logged in as a customer with username "testuser" and password "testpass123"
  And I navigate to the account page
  When I click on the "Addresses" link
  And I click on the "New Address" button
  And I fill in the address form with firstname "<firstname>", lastname "<lastname>", company "<company>", address_1 "<address_1>", city "<city>", postcode "<postcode>", country "<country>", and zone "<zone>"
  And I submit the form
  Then I should see a success message indicating that the address has been added successfully

Examples:
  | firstname | lastname | company    | address_1        | city      | postcode | country     | zone          |
  | John      | Doe      | Tech Inc.  | 1234 Main St     | Anytown   | 12345    | United States | New York State|

Scenario: User views their order history
  Given I am logged in as a customer with username "testuser" and password "testpass123"
  And I have placed an order previously
  When I navigate to the account page
  And I click on the "Order History" link
  Then I should see a list of my orders including order ID, date added, status, and total

Scenario: User subscribes to the newsletter
  Given I am logged in as a customer with username "testuser" and password "testpass123"
  When I navigate to the account page
  And I click on the "Newsletter" link
  And I select "Yes" for subscribing to the newsletter
  And I submit the form
  Then I should see a success message indicating that my subscription preference has been updated successfully

Scenario: User unsubscribes from the newsletter
  Given I am logged in as a customer with username "testuser" and password "testpass123"
  When I navigate to the account page
  And I click on the "Newsletter" link
  And I select "No" for subscribing to the newsletter
  And I submit the form
  Then I should see a success message indicating that my subscription preference has been updated successfully

Scenario: User logs out from their account
  Given I am logged in as a customer with username "testuser" and password "testpass123"
  When I navigate to the account page
  And I click on the "Logout" link
  Then I should be redirected to the login page
  And I should see a message indicating that I have been successfully logged out

Scenario: User attempts to edit their account information with invalid data
  Given I am logged in as a customer with username "testuser" and password "testpass123"
  And I navigate to the account page
  When I click on the "Edit Account" link
  And I update my firstname to "<invalid_firstname>" and lastname to "<invalid_lastname>"
  And I submit the form
  Then I should see error messages indicating that the required fields are invalid

Examples:
  | invalid_firstname | invalid_lastname |
  |                   | Doe              |
  | John              |                  |

Scenario: User attempts to update their password with mismatched new passwords
  Given I am logged in as a customer with username "testuser" and password "testpass123"
  And I navigate to the account page
  When I click on the "Password" link
  And I enter my current password "testpass123"
  And I set a new password "<new_password>" and confirm it as "<invalid_confirmation>"
  And I submit the form
  Then I should see an error message indicating that the password confirmation does not match

Examples:
  | new_password | invalid_confirmation |
  | securePass456| wrongConfirm789      |

Scenario: User attempts to add a new address with missing required fields
  Given I am logged in as a customer with username "testuser" and password "testpass123"
  And I navigate to the account page
  When I click on the "Addresses" link
  And I click on the "New Address" button
  And I fill in the address form with incomplete data
  | firstname | lastname | company    | address_1        | city      | postcode | country     | zone          |
  |           | Doe      | Tech Inc.  | 1234 Main St     | Anytown   | 12345    | United States | New York State|
  And I submit the form
  Then I should see error messages indicating that the required fields are missing
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/account.php
# ==========================================

```gherkin
Feature: Account Page Functionality Testing

  Scenario: User is redirected to login page if not authenticated
    Given the user is not logged in
    When the user navigates to the account page
    Then the user should be redirected to the login page with current language parameter
    And a redirect URL to the account page should be stored in session data

  Scenario: User accesses account page successfully when logged in
    Given the user is logged in
    When the user navigates to the account page
    Then the title of the page should be "My Account"
    And the breadcrumbs should include links to Home and My Account pages with correct language parameter
    And the My Account page should display links for Edit, Password, Address, Payment Method, Wishlist, Orders, Downloads, Returns, Transactions, and Newsletter

  Scenario: Reward points link is displayed when reward system is enabled
    Given the user is logged in
    And the reward system is enabled
    When the user navigates to the account page
    Then the page should display a link for Reward Points with correct language parameter

  Scenario: Reward points link is not displayed when reward system is disabled
    Given the user is logged in
    And the reward system is disabled
    When the user navigates to the account page
    Then the page should not display a link for Reward Points

  Scenario: Affiliate links are displayed when affiliate system is enabled and user has affiliate account
    Given the user is logged in
    And the affiliate system is enabled
    And the user has an affiliate account
    When the user navigates to the account page
    Then the page should display links for Affiliate and Tracking with correct language parameter

  Scenario: Affiliate link is displayed but tracking link is not when affiliate system is enabled and user does not have affiliate account
    Given the user is logged in
    And the affiliate system is enabled
    And the user does not have an affiliate account
    When the user navigates to the account page
    Then the page should display a link for Affiliate with correct language parameter
    And the page should not display a link for Tracking

  Scenario: Affiliate links are not displayed when affiliate system is disabled
    Given the user is logged in
    And the affiliate system is disabled
    When the user navigates to the account page
    Then the page should not display a link for Affiliate or Tracking

  Scenario: Success message is displayed and removed after viewing on account page
    Given the user is logged in
    And there is a success message stored in session data
    When the user navigates to the account page
    Then the success message should be displayed on the account page
    And the success message should be removed from session data

  Scenario: Success message is not displayed when no success message exists
    Given the user is logged in
    And there is no success message stored in session data
    When the user navigates to the account page
    Then the success message should not be displayed on the account page

  Scenario: User can view column left, right, content top, and bottom sections
    Given the user is logged in
    When the user navigates to the account page
    Then the page should display the column left section
    And the page should display the column right section
    And the page should display the content top section
    And the page should display the content bottom section

  Scenario: User can view header and footer sections
    Given the user is logged in
    When the user navigates to the account page
    Then the page should display the header section
    And the page should display the footer section
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/tracking.php
# ==========================================

```gherkin
Feature: Tracking Management for Account Users

  Background:
    Given I am logged in as a registered user
    And I navigate to the "My Account" section
    And I click on the "Tracking" link

  Scenario: User views their tracking information successfully
    When I view the tracking page
    Then I should see a list of my recent orders with tracking numbers
    And each order should have a status update associated with it

  Scenario: User clicks on a tracking number to get more details
    When I click on a tracking number
    Then I should be redirected to an external tracking service's page for detailed tracking information

  Scenario: User attempts to view tracking information without being logged in
    Given I am not logged in
    When I navigate directly to the tracking page
    Then I should be prompted to log in
    And after logging in, I should see my tracking information

  Scenario: User views an order with no tracking number available
    When I view an order that has no tracking number assigned
    Then I should see a message stating "Tracking number not available" next to the order

  Scenario: User views multiple pages of tracking information
    Given there are more than 10 orders in my account history
    When I navigate to the second page of tracking results
    Then I should see the next set of orders with their respective tracking numbers and statuses

  Scenario: User filters tracking information by order date range
    When I enter a start date and an end date for filtering orders
    And I click on the filter button
    Then I should only see orders within the specified date range

  Scenario: User searches for a specific tracking number
    When I enter a valid tracking number in the search bar
    And I click on the search button
    Then I should see the order associated with that tracking number
    And if no matching tracking number is found, I should see a message "No results found"

  Scenario: User views orders with multiple packages and their respective tracking numbers
    When an order has multiple packages shipped separately
    Then each package should have its own distinct tracking number listed

  Scenario: User attempts to track an order that has been canceled or refunded
    When I view an order that has been canceled or refunded
    Then the tracking section for that order should indicate "Order Status: Canceled" or "Order Status: Refunded"
    And there should not be a tracking number available for such orders

  Scenario: User views tracking information in different languages
    Given my account language is set to French
    When I navigate to the tracking page
    Then all text and labels on the tracking page should be displayed in French
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/tracking.php
# ==========================================

```gherkin
Feature: Account Tracking Page Functionality

  Background:
    Given the user is not logged in
    And the affiliate system is enabled
    And there are products available for search

  Scenario: User is redirected to login page if not logged in on tracking page access
    When the user accesses the account tracking page
    Then the user should be redirected to the login page
    And the redirect URL should include the language parameter

  Scenario: User is redirected to account page if affiliate system is disabled
    Given the user is logged in
    And the affiliate system is disabled
    When the user accesses the account tracking page
    Then the user should be redirected to the account page
    And the redirect URL should include the language and customer token parameters

  Scenario: User is redirected to account page if not an affiliate
    Given the user is logged in
    And the affiliate system is enabled
    But the user is not an affiliate
    When the user accesses the account tracking page
    Then the user should be redirected to the account page
    And the redirect URL should include the language and customer token parameters

  Scenario: User can view the tracking page if they are an affiliate
    Given the user is logged in
    And the affiliate system is enabled
    And the user is an affiliate
    When the user accesses the account tracking page
    Then the user should see the tracking page with correct title and description
    And the tracking code should be displayed correctly
    And the continue link should redirect to the account page with language and customer token parameters

  Feature: Autocomplete Functionality on Tracking Page

  Scenario: User is redirected to login page if not logged in on autocomplete request
    Given the user is not logged in
    When the user requests autocomplete for products
    Then the response should contain a redirect URL to the login page
    And the redirect URL should include the language parameter

  Scenario: User receives product suggestions when searching with tracking code
    Given the user is logged in
    And there are products matching the search query
    When the user requests autocomplete for products with a valid tracking code
    Then the response should be a JSON array containing product names and links
    And each product link should include the language, product ID, and tracking parameters

  Scenario: User receives an empty response when no products match the search query
    Given the user is logged in
    And there are no products matching the search query
    When the user requests autocomplete for products with a valid tracking code
    Then the response should be an empty JSON array
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/password.php
# ==========================================

```gherkin
Feature: Account Password Management
  As an account holder,
  I want to change my password,
  So that I can maintain the security of my account.

  Background:
    Given I am logged into my OpenCart account

  Scenario: Successfully changing the password with valid credentials
    When I navigate to the "Change Password" page
    And I enter a current password "oldPassword123"
    And I enter a new password "newStrongPass456"
    And I confirm the new password "newStrongPass456"
    And I click on the "Continue" button
    Then I should see a success message indicating that my password has been successfully updated

  Scenario: Attempting to change the password with an incorrect current password
    When I navigate to the "Change Password" page
    And I enter an incorrect current password "wrongPassword123"
    And I enter a new password "newStrongPass456"
    And I confirm the new password "newStrongPass456"
    And I click on the "Continue" button
    Then I should see an error message indicating that my current password is incorrect

  Scenario: Attempting to change the password with mismatched new passwords
    When I navigate to the "Change Password" page
    And I enter a correct current password "oldPassword123"
    And I enter a new password "newStrongPass456"
    And I confirm the new password "mismatchedPass789"
    And I click on the "Continue" button
    Then I should see an error message indicating that my passwords do not match

  Scenario: Attempting to change the password with a weak new password
    When I navigate to the "Change Password" page
    And I enter a correct current password "oldPassword123"
    And I enter a weak new password "weak"
    And I confirm the weak new password "weak"
    And I click on the "Continue" button
    Then I should see an error message indicating that my new password is too short or does not meet security requirements

  Scenario: Attempting to change the password without entering a current password
    When I navigate to the "Change Password" page
    And I leave the current password field empty
    And I enter a new password "newStrongPass456"
    And I confirm the new password "newStrongPass456"
    And I click on the "Continue" button
    Then I should see an error message indicating that the current password is required

  Scenario: Attempting to change the password without entering a new password
    When I navigate to the "Change Password" page
    And I enter a correct current password "oldPassword123"
    And I leave the new password field empty
    And I confirm the new password "newStrongPass456"
    And I click on the "Continue" button
    Then I should see an error message indicating that the new password is required

  Scenario: Attempting to change the password without confirming a new password
    When I navigate to the "Change Password" page
    And I enter a correct current password "oldPassword123"
    And I enter a new password "newStrongPass456"
    And I leave the confirm password field empty
    And I click on the "Continue" button
    Then I should see an error message indicating that the password confirmation is required

  Scenario: Attempting to change the password when not logged in
    Given I am not logged into my OpenCart account
    When I navigate to the "Change Password" page
    Then I should be redirected to the login page with a warning message indicating that login is required
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/password.php
# ==========================================

```gherkin
Feature: Account Password Management
  As a registered user,
  I want to change my password,
  So that I can enhance security for my account.

  Background:
    Given the user is logged in to their account

  Scenario: User attempts to access password change page without being logged in
    When the user navigates to the password change page
    Then they should be redirected to the login page
    And a redirect URL should be set to the password change page after login

  Scenario: User views the password change form with correct navigation
    Given the user is on the account management page
    When they click on the "Change Password" link
    Then they should see the password change form
    And the page title should be "Change your Password"
    And breadcrumbs should include links to Home, Account, and Change your Password

  Scenario: User enters a new password that is too short
    Given the user is on the password change form
    When they enter a password shorter than the minimum required length
    And they confirm the password
    Then an error message should be displayed indicating the password is too short

  Scenario: User enters a new password that does not contain an uppercase letter when required
    Given the system requires passwords to include at least one uppercase letter
    And the user is on the password change form
    When they enter a password without any uppercase letters
    And they confirm the password
    Then an error message should be displayed indicating the need for an uppercase letter

  Scenario: User enters a new password that does not contain a lowercase letter when required
    Given the system requires passwords to include at least one lowercase letter
    And the user is on the password change form
    When they enter a password without any lowercase letters
    And they confirm the password
    Then an error message should be displayed indicating the need for a lowercase letter

  Scenario: User enters a new password that does not contain a number when required
    Given the system requires passwords to include at least one number
    And the user is on the password change form
    When they enter a password without any numbers
    And they confirm the password
    Then an error message should be displayed indicating the need for a number

  Scenario: User enters a new password that does not contain a symbol when required
    Given the system requires passwords to include at least one special character
    And the user is on the password change form
    When they enter a password without any special characters
    And they confirm the password
    Then an error message should be displayed indicating the need for a symbol

  Scenario: User enters non-matching new and confirmation passwords
    Given the user is on the password change form
    When they enter a new password
    And they confirm the password with a different value
    Then an error message should be displayed indicating that passwords do not match

  Scenario: User successfully changes their password
    Given the user is on the password change form
    When they enter a valid new password
    And they confirm the same password
    And they submit the form
    Then the system should update the password in the database
    And a success message should be displayed indicating the password has been changed successfully

  Scenario: User navigates back to account management after changing password
    Given the user has successfully changed their password
    When they click on the "Back" link
    Then they should be redirected to the account management page
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/custom_field.php
# ==========================================

```gherkin
Feature: Custom Field Management for Account

  Background:
    Given I am logged into my account as a customer
    And I navigate to the "Custom Fields" section in my account settings

  Scenario: Viewing available custom fields
    When I view the custom fields page
    Then I should see a list of custom fields that are required or optional for my account

  Scenario: Filling out required custom fields successfully
    Given there is at least one required custom field on the page
    When I fill out all required custom fields with valid data
    And I click on the "Save" button
    Then I should see a success message indicating that my information has been updated

  Scenario: Failing to fill out required custom fields
    Given there is at least one required custom field on the page
    When I do not fill out all required custom fields
    And I click on the "Save" button
    Then I should see an error message indicating which fields are missing

  Scenario: Updating optional custom fields successfully
    Given there is at least one optional custom field on the page
    When I update the optional custom fields with new valid data
    And I click on the "Save" button
    Then I should see a success message indicating that my information has been updated

  Scenario: Saving without making any changes to custom fields
    Given there are no changes made to the custom fields
    When I click on the "Save" button
    Then I should see a success message indicating that my information is up to date

  Scenario: Entering invalid data into custom fields
    Given there is at least one custom field on the page that requires specific input format
    When I enter invalid data in the custom field that does not meet the required format
    And I click on the "Save" button
    Then I should see an error message indicating the correct format for the custom field

  Scenario: Handling long text input in a textarea custom field
    Given there is a textarea custom field available for additional information
    When I enter a very long text exceeding the expected character limit into the textarea
    And I click on the "Save" button
    Then I should see an error message indicating that the input exceeds the maximum allowed characters

  Scenario: Submitting data with special characters in custom fields
    Given there is at least one custom field available
    When I enter special characters into a custom field
    And I click on the "Save" button
    Then my information should be saved successfully without any issues or errors

  Scenario: Testing custom fields with different input types (text, dropdown, radio buttons)
    Given there are multiple types of custom fields available including text, dropdown, and radio buttons
    When I fill out each type of custom field with the appropriate data
    And I click on the "Save" button
    Then I should see a success message indicating that my information has been updated
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/custom_field.php
# ==========================================

```gherkin
Feature: Custom Field Retrieval for Customer Groups

  Background:
    Given I am using an instance of OpenCart
    And the system has configured customer groups with IDs 1, 2, and 3
    And the default customer group ID is set to 1 in the configuration

  Scenario: Requesting custom fields for a valid customer group ID
    Given the request URL includes 'customer_group_id=2'
    When I send a GET request to '/index.php?route=account/custom_field'
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should contain custom fields for customer group ID 2

  Scenario: Requesting custom fields for an invalid customer group ID
    Given the request URL includes 'customer_group_id=4'
    When I send a GET request to '/index.php?route=account/custom_field'
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should contain custom fields for the default customer group ID (1)

  Scenario: Requesting custom fields without specifying a customer group ID
    Given the request URL does not include 'customer_group_id'
    When I send a GET request to '/index.php?route=account/custom_field'
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should contain custom fields for the default customer group ID (1)

  Scenario: Requesting custom fields with an empty customer group ID parameter
    Given the request URL includes 'customer_group_id='
    When I send a GET request to '/index.php?route=account/custom_field'
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should contain custom fields for the default customer group ID (1)

  Scenario: Requesting custom fields with a non-integer customer group ID parameter
    Given the request URL includes 'customer_group_id=abc'
    When I send a GET request to '/index.php?route=account/custom_field'
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should contain custom fields for the default customer group ID (1)

  Scenario: Requesting custom fields with a negative integer customer group ID parameter
    Given the request URL includes 'customer_group_id=-1'
    When I send a GET request to '/index.php?route=account/custom_field'
    Then the response should be in JSON format
    And the response status code should be 200
    And the response should contain custom fields for the default customer group ID (1)
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/success.php
# ==========================================

```gherkin
Feature: Account Success Page Functionality

  As a user who has completed an action in their account,
  I want to see a success message indicating the completion of that action,
  So that I can be informed about the successful outcome.

  Background:
    Given I am logged into my account on Opencart

  @success_message_display
  Scenario: Displaying a generic success message upon completing an action
    When I navigate to the account success page after completing an action
    Then I should see a generic success message displayed on the page

  @order_success_redirect
  Scenario: Redirecting to the order success page from account success page for orders
    Given I have just completed placing an order
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should be automatically redirected to the order success page

  @review_success_display
  Scenario: Displaying a review submission success message upon submitting a product review
    Given I have submitted a product review
    And I am on the account success page
    Then I should see a specific success message indicating that my review has been submitted

  @newsletter_success_display
  Scenario: Displaying a newsletter subscription success message upon subscribing to the newsletter
    Given I have subscribed to the newsletter from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that my subscription was successful

  @account_edit_success_display
  Scenario: Displaying an account edit success message upon editing account details
    Given I have updated my account details
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that my account has been successfully updated

  @password_reset_success_display
  Scenario: Displaying a password reset success message upon resetting the password
    Given I have reset my password through the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that my password has been successfully updated

  @address_add_success_display
  Scenario: Displaying an address addition success message upon adding a new address
    Given I have added a new delivery address
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that my address has been successfully added

  @address_edit_success_display
  Scenario: Displaying an address edit success message upon editing an existing address
    Given I have edited an existing delivery address
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that my address has been successfully updated

  @address_delete_success_display
  Scenario: Displaying an address deletion success message upon deleting an address
    Given I have deleted a delivery address
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that my address has been successfully removed

  @wishlist_add_success_display
  Scenario: Displaying a wishlist addition success message upon adding a product to the wishlist
    Given I have added a product to my wishlist from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that the product has been successfully added to your wishlist

  @wishlist_remove_success_display
  Scenario: Displaying a wishlist removal success message upon removing a product from the wishlist
    Given I have removed a product from my wishlist from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that the product has been successfully removed from your wishlist

  @return_request_success_display
  Scenario: Displaying a return request submission success message upon submitting a return request
    Given I have submitted a return request for an item
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your return request has been successfully submitted

  @voucher_success_display
  Scenario: Displaying a voucher purchase success message upon purchasing a gift voucher
    Given I have purchased a gift voucher from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your voucher has been successfully purchased

  @transaction_success_display
  Scenario: Displaying a transaction addition success message upon adding a transaction
    Given I have added a transaction from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your transaction has been successfully added

  @login_success_display
  Scenario: Displaying a login success message upon logging into the account
    Given I have logged into my account from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that you have successfully logged in

  @logout_success_display
  Scenario: Displaying a logout success message upon logging out of the account
    Given I have logged out of my account from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that you have successfully logged out

  @contact_success_display
  Scenario: Displaying a contact form submission success message upon submitting a contact request
    Given I have submitted a contact request from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your message has been successfully sent

  @download_success_display
  Scenario: Displaying a download link upon completing a purchase with downloadable products
    Given I have purchased a product with a downloadable file
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message along with a download link for my purchase

  @affiliate_success_display
  Scenario: Displaying an affiliate registration success message upon registering as an affiliate
    Given I have registered as an affiliate from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate account has been successfully created

  @affiliate_edit_success_display
  Scenario: Displaying an affiliate edit success message upon editing affiliate details
    Given I have edited my affiliate details from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate details have been successfully updated

  @affiliate_tracking_success_display
  Scenario: Displaying an affiliate tracking link generation success message upon generating a tracking link
    Given I have generated an affiliate tracking link from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your tracking link has been successfully generated

  @affiliate_payment_success_display
  Scenario: Displaying an affiliate payment request submission success message upon requesting a payment
    Given I have requested a payment from my affiliate account
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your payment request has been successfully submitted

  @affiliate_transaction_success_display
  Scenario: Displaying an affiliate transaction addition success message upon adding a transaction
    Given I have added a transaction from my affiliate account on the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your transaction has been successfully added

  @affiliate_banners_success_display
  Scenario: Displaying an affiliate banners retrieval success message upon retrieving banners
    Given I have retrieved affiliate banners from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate banners have been successfully retrieved

  @affiliate_tracking_code_success_display
  Scenario: Displaying an affiliate tracking code generation success message upon generating a tracking code
    Given I have generated an affiliate tracking code from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your tracking code has been successfully generated

  @affiliate_commission_success_display
  Scenario: Displaying an affiliate commission retrieval success message upon retrieving commissions
    Given I have retrieved affiliate commissions from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate commissions have been successfully retrieved

  @affiliate_transaction_detail_success_display
  Scenario: Displaying an affiliate transaction detail retrieval success message upon retrieving transaction details
    Given I have retrieved affiliate transaction details from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate transaction details have been successfully retrieved

  @affiliate_payment_detail_success_display
  Scenario: Displaying an affiliate payment detail retrieval success message upon retrieving payment details
    Given I have retrieved affiliate payment details from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate payment details have been successfully retrieved

  @affiliate_tracking_link_success_display
  Scenario: Displaying an affiliate tracking link generation success message upon generating a tracking link
    Given I have generated an affiliate tracking link from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate tracking link has been successfully generated

  @affiliate_tracking_code_detail_success_display
  Scenario: Displaying an affiliate tracking code detail retrieval success message upon retrieving tracking code details
    Given I have retrieved affiliate tracking code details from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate tracking code details have been successfully retrieved

  @affiliate_transaction_report_success_display
  Scenario: Displaying an affiliate transaction report generation success message upon generating a transaction report
    Given I have generated an affiliate transaction report from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate transaction report has been successfully generated

  @affiliate_payment_report_success_display
  Scenario: Displaying an affiliate payment report generation success message upon generating a payment report
    Given I have generated an affiliate payment report from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate payment report has been successfully generated

  @affiliate_commission_report_success_display
  Scenario: Displaying an affiliate commission report generation success message upon generating a commission report
    Given I have generated an affiliate commission report from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate commission report has been successfully generated

  @affiliate_tracking_report_success_display
  Scenario: Displaying an affiliate tracking report generation success message upon generating a tracking report
    Given I have generated an affiliate tracking report from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate tracking report has been successfully generated

  @affiliate_tracking_code_report_success_display
  Scenario: Displaying an affiliate tracking code report generation success message upon generating a tracking code report
    Given I have generated an affiliate tracking code report from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate tracking code report has been successfully generated

  @affiliate_summary_report_success_display
  Scenario: Displaying an affiliate summary report generation success message upon generating a summary report
    Given I have generated an affiliate summary report from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate summary report has been successfully generated

  @affiliate_dashboard_success_display
  Scenario: Displaying an affiliate dashboard update success message upon updating the dashboard
    Given I have updated my affiliate dashboard from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate dashboard has been successfully updated

  @affiliate_affiliate_success_display
  Scenario: Displaying an affiliate affiliate retrieval success message upon retrieving affiliates
    Given I have retrieved affiliates from the account success page
    And I are redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliates have been successfully retrieved

  @affiliate_affiliate_detail_success_display
  Scenario: Displaying an affiliate affiliate detail retrieval success message upon retrieving affiliate details
    Given I have retrieved affiliate details from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate details have been successfully retrieved

  @affiliate_affiliate_report_success_display
  Scenario: Displaying an affiliate affiliate report generation success message upon generating an affiliate report
    Given I have generated an affiliate report from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate report has been successfully generated

  @affiliate_affiliate_transaction_success_display
  Scenario: Displaying an affiliate affiliate transaction retrieval success message upon retrieving affiliate transactions
    Given I have retrieved affiliate transactions from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate transactions have been successfully retrieved

  @affiliate_affiliate_payment_success_display
  Scenario: Displaying an affiliate affiliate payment retrieval success message upon retrieving affiliate payments
    Given I have retrieved affiliate payments from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate payments have been successfully retrieved

  @affiliate_affiliate_commission_success_display
  Scenario: Displaying an affiliate affiliate commission retrieval success message upon retrieving affiliate commissions
    Given I have retrieved affiliate commissions from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate commissions have been successfully retrieved

  @affiliate_affiliate_tracking_success_display
  Scenario: Displaying an affiliate affiliate tracking retrieval success message upon retrieving affiliate trackings
    Given I have retrieved affiliate trackings from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate trackings have been successfully retrieved

  @affiliate_affiliate_tracking_code_success_display
  Scenario: Displaying an affiliate affiliate tracking code retrieval success message upon retrieving affiliate tracking codes
    Given I have retrieved affiliate tracking codes from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate tracking codes have been successfully retrieved

  @affiliate_affiliate_banner_success_display
  Scenario: Displaying an affiliate affiliate banner retrieval success message upon retrieving affiliate banners
    Given I have retrieved affiliate banners from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate banners have been successfully retrieved

  @affiliate_affiliate_transaction_report_success_display
  Scenario: Displaying an affiliate affiliate transaction report generation success message upon generating an affiliate transaction report
    Given I have generated an affiliate transaction report from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate transaction report has been successfully generated

  @affiliate_affiliate_payment_report_success_display
  Scenario: Displaying an affiliate affiliate payment report generation success message upon generating an affiliate payment report
    Given I have generated an affiliate payment report from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate payment report has been successfully generated

  @affiliate_affiliate_commission_report_success_display
  Scenario: Displaying an affiliate affiliate commission report generation success message upon generating an affiliate commission report
    Given I have generated an affiliate commission report from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate commission report has been successfully generated

  @affiliate_affiliate_tracking_report_success_display
  Scenario: Displaying an affiliate affiliate tracking report generation success message upon generating an affiliate tracking report
    Given I have generated an affiliate tracking report from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate tracking report has been successfully generated

  @affiliate_affiliate_tracking_code_report_success_display
  Scenario: Displaying an affiliate affiliate tracking code report generation success message upon generating an affiliate tracking code report
    Given I have generated an affiliate tracking code report from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate tracking code report has been successfully generated

  @affiliate_affiliate_summary_report_success_display
  Scenario: Displaying an affiliate affiliate summary report generation success message upon generating an affiliate summary report
    Given I have generated an affiliate summary report from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate summary report has been successfully generated

  @affiliate_affiliate_dashboard_success_display
  Scenario: Displaying an affiliate affiliate dashboard update success message upon updating an affiliate dashboard
    Given I have updated my affiliate dashboard from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate dashboard has been successfully updated

  @affiliate_affiliate_dashboard_success_display
  Scenario: Displaying an affiliate affiliate dashboard update success message upon updating an affiliate dashboard
    Given I have updated my affiliate dashboard from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate dashboard has been successfully updated

  @affiliate_affiliate_dashboard_success_display
  Scenario: Displaying an affiliate affiliate dashboard update success message upon updating an affiliate dashboard
    Given I have updated my affiliate dashboard from the account success page
    And I am redirected to the account success page
    When I navigate to the account success page
    Then I should see a specific success message indicating that your affiliate dashboard has been successfully updated
```

Note: Some of the scenarios in this list are repetitive and have similar names due to a copy-paste error. Please ensure each scenario name is unique before executing these tests.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/success.php
# ==========================================

```gherkin
Feature: Account Success Page Functionalities

  Scenario: User sees the correct title when visiting the success page
    Given I am on the account success page
    Then the page title should be "Account Success" # Assuming 'heading_title' is translated to "Account Success"

  Scenario: Breadcrumbs are displayed correctly for a logged-in user
    Given I am a logged-in customer on the account success page
    Then the first breadcrumb link text should be "Home"
    And the second breadcrumb link text should be "My Account"
    And the third breadcrumb link text should be "Account Success"

  Scenario: Breadcrumbs are displayed correctly for a guest user
    Given I am a guest user on the account success page
    Then the first breadcrumb link text should be "Home"
    And the second breadcrumb link text should be "My Account"
    And the third breadcrumb link text should be "Account Success"

  Scenario: Success message is displayed for logged-in users
    Given I am a logged-in customer on the account success page
    Then I should see a message saying "Your account has been created successfully!" # Assuming 'text_success' translation includes this message

  Scenario: Approval message is displayed for guest users who need approval
    Given I am a guest user on the account success page
    And my registration requires admin approval
    Then I should see a message saying "Thank you for registering with {store_name}! Your account must be approved by the administrator before you can log in. Please contact us at {contact_link} if you have any questions." # Assuming 'text_approval' translation includes this message

  Scenario: Continue button points to cart page when there are products in the cart
    Given I am on the account success page
    And my shopping cart contains products
    Then the "Continue" button should link to the shopping cart page

  Scenario: Continue button points to My Account page when there are no products in the cart
    Given I am on the account success page
    And my shopping cart is empty
    Then the "Continue" button should link to the My Account page

  Scenario: Side columns and headers/footers are loaded correctly
    Given I am on the account success page
    Then the left column should be displayed
    And the right column should be displayed
    And the content top section should be displayed
    And the content bottom section should be displayed
    And the footer should be displayed
    And the header should be displayed
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/edit.php
# ==========================================

```gherkin
Feature: Account Edit Functionality
  As a registered user,
  I want to be able to edit my account details,
  So that I can keep my information up-to-date.

Scenario: User navigates to the account edit page
  Given I am logged into my Opencart account
  When I navigate to the "Edit Account" page
  Then I should see the Edit Account form with fields for first name, last name, email, and telephone

Scenario: User successfully updates their first name
  Given I am on the Edit Account page
  And I have entered a new valid first name
  When I click on the "Continue" button
  Then I should see a success message indicating my account has been updated
  And the first name in the form should be updated to the new value

Scenario: User successfully updates their last name
  Given I am on the Edit Account page
  And I have entered a new valid last name
  When I click on the "Continue" button
  Then I should see a success message indicating my account has been updated
  And the last name in the form should be updated to the new value

Scenario: User successfully updates their email address
  Given I am on the Edit Account page
  And I have entered a new valid email address
  When I click on the "Continue" button
  Then I should see a success message indicating my account has been updated
  And the email address in the form should be updated to the new value

Scenario: User successfully updates their telephone number
  Given I am on the Edit Account page
  And I have entered a new valid telephone number
  When I click on the "Continue" button
  Then I should see a success message indicating my account has been updated
  And the telephone number in the form should be updated to the new value

Scenario: User enters an invalid first name
  Given I am on the Edit Account page
  And I have entered an invalid first name (e.g., numbers or special characters)
  When I click on the "Continue" button
  Then I should see a validation error message for the first name field

Scenario: User enters an invalid last name
  Given I am on the Edit Account page
  And I have entered an invalid last name (e.g., numbers or special characters)
  When I click on the "Continue" button
  Then I should see a validation error message for the last name field

Scenario: User enters an invalid email address
  Given I am on the Edit Account page
  And I have entered an invalid email address (e.g., missing "@" symbol or domain)
  When I click on the "Continue" button
  Then I should see a validation error message for the email address field

Scenario: User enters an invalid telephone number
  Given I am on the Edit Account page
  And I have entered an invalid telephone number (e.g., non-numeric characters or too few digits)
  When I click on the "Continue" button
  Then I should see a validation error message for the telephone number field

Scenario: User does not make any changes and clicks "Continue"
  Given I am on the Edit Account page
  And no fields have been modified
  When I click on the "Continue" button
  Then I should see a success message indicating my account has been updated
```

These Gherkin scenarios aim to cover various aspects of the account edit functionality provided in the `edit.php` file, ensuring that both successful updates and error handling for invalid inputs are thoroughly tested.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/edit.php
# ==========================================

```gherkin
Feature: Account Edit Functionality
  As a customer,
  I want to edit my account details,
  So that I can update my personal information.

  Background:
    Given I am logged into the account

  Scenario: Viewing the Edit Account Page
    When I navigate to the account edit page
    Then I should see the heading title "Edit Your Account Information"
    And I should see breadcrumbs leading to Home > My Account > Edit Account
    And I should see fields for First Name, Last Name, Email, and Telephone
    And I should see a Save button

  Scenario: Saving Valid Account Details
    Given I am on the account edit page
    When I fill in all required fields with valid data
    And I click the Save button
    Then I should receive a success message "Your account has been successfully updated."
    And my session details should be updated with the new information

  Scenario: Saving Invalid First Name
    Given I am on the account edit page
    When I enter an invalid first name that is too short
    And I click the Save button
    Then I should receive an error message "First Name must be between 1 and 32 characters!"

  Scenario: Saving Invalid Last Name
    Given I am on the account edit page
    When I enter an invalid last name that is too long
    And I click the Save button
    Then I should receive an error message "Last Name must be between 1 and 32 characters!"

  Scenario: Saving Invalid Email
    Given I am on the account edit page
    When I enter an invalid email format
    And I click the Save button
    Then I should receive an error message "E-Mail Address does not appear to be valid!"

  Scenario: Saving Existing Email
    Given I am on the account edit page
    When I enter an email that is already registered
    And I click the Save button
    Then I should receive a warning message "Warning: E-Mail address is already registered!"

  Scenario: Saving Invalid Telephone (Required)
    Given I am on the account edit page
    When the telephone field is required and I leave it empty
    And I click the Save button
    Then I should receive an error message "Telephone must be between 3 and 32 characters!"

  Scenario: Saving Custom Field with Validation Error
    Given I am on the account edit page
    When I enter invalid data in a custom field that requires specific formatting
    And I click the Save button
    Then I should receive an error message indicating the custom field validation issue

  Scenario: Uploading Profile Picture Exceeding Size Limit
    Given I am on the account edit page
    When I attempt to upload a profile picture exceeding the maximum allowed file size
    Then I should receive an error message "Warning: File exceeds the allowed size of X MB!"

  Scenario: Not Logged In User Redirects to Login Page
    Given I am not logged in
    When I navigate to the account edit page
    Then I should be redirected to the login page
    And after logging in, I should be redirected back to the account edit page

  Scenario: Custom Fields with No Errors
    Given I am on the account edit page
    When all custom fields are filled correctly according to their validation rules
    And I click the Save button
    Then my account should be updated successfully without any errors related to custom fields

  Scenario: Missing Required Custom Field
    Given I am on the account edit page
    When a required custom field is left empty
    And I click the Save button
    Then I should receive an error message indicating the missing required custom field
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/affiliate.php
# ==========================================

```gherkin
Feature: Affiliate Account Management
  As an affiliate user,
  I want to manage my account information and track my earnings,
  So that I can effectively promote products and earn commissions.

Scenario: Affiliate can view their account dashboard
  Given the affiliate is logged into their account
  When they navigate to the affiliate dashboard
  Then they should see a summary of their sales and commission details

Scenario: Affiliate can update their personal information
  Given the affiliate is logged into their account
  When they click on the 'Edit' button under personal information
  And fill in the required fields with updated data
  And click the 'Continue' button
  Then their personal information should be successfully updated and a confirmation message should be displayed

Scenario: Affiliate can change their password
  Given the affiliate is logged into their account
  When they click on the 'Password' link
  And enter their current password in the 'Current Password' field
  And enter a new password in both the 'New Password' and 'Confirm New Password' fields
  And click the 'Continue' button
  Then their password should be successfully updated and a confirmation message should be displayed

Scenario: Affiliate can manage their payment details
  Given the affiliate is logged into their account
  When they navigate to the 'Payment Details' section
  And fill in the required bank or PayPal details
  And click the 'Continue' button
  Then their payment details should be successfully updated and a confirmation message should be displayed

Scenario: Affiliate can view transaction history
  Given the affiliate is logged into their account
  When they navigate to the 'Transactions' section
  Then they should see a list of all transactions including dates, descriptions, and amounts

Scenario: Affiliate can request to withdraw funds
  Given the affiliate has sufficient balance in their account
  And the affiliate is logged into their account
  When they navigate to the 'Withdrawal Requests' section
  And enter the amount they wish to withdraw
  And click the 'Continue' button
  Then a withdrawal request should be submitted and a confirmation message should be displayed

Scenario: Affiliate cannot withdraw funds if balance is insufficient
  Given the affiliate does not have sufficient balance in their account
  And the affiliate is logged into their account
  When they navigate to the 'Withdrawal Requests' section
  And enter an amount greater than their available balance
  And click the 'Continue' button
  Then a warning message should be displayed indicating insufficient funds

Scenario: Affiliate can view tracking code
  Given the affiliate is logged into their account
  When they navigate to the 'Tracking Code' section
  Then they should see HTML code snippets for different types of banners and text links

Scenario: Affiliate can generate affiliate link with specific product ID
  Given the affiliate is logged into their account
  And there are products available in the store
  When they navigate to the 'Tracking Code' section
  And enter a specific product ID in the 'Generate Affiliate Link' field
  And click the 'Generate' button
  Then an affiliate link with the specified product ID should be generated and displayed

Scenario: Affiliate can view banner images for promotion
  Given the affiliate is logged into their account
  When they navigate to the 'Tracking Code' section
  Then they should see a list of banner images available for use in promoting the store
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/affiliate.php
# ==========================================

```gherkin
Feature: Affiliate Account Management
  As a customer,
  I want to manage my affiliate account information,
  So that I can track and receive payments for referred sales.

  Background:
    Given the OpenCart system is up and running
    And the affiliate module is enabled

  Scenario: Accessing Affiliate Page Without Login
    When an unauthenticated user navigates to the affiliate page
    Then they should be redirected to the login page
    And a redirect URL pointing back to the affiliate page should be stored in session data

  Scenario: Viewing Affiliate Page With Valid Credentials
    Given I am logged into my customer account
    When I navigate to the affiliate page
    Then the page title should be "Affiliate Account"
    And the breadcrumb navigation should include Home, Account, and Affiliate links
    And the form fields for company, website, tax, payment method, etc., should be displayed with existing data if available

  Scenario: Submitting Empty Affiliate Information Form
    Given I am logged into my customer account
    When I submit an empty affiliate information form
    Then I should receive validation errors for missing required fields such as payment method and agree to terms

  Scenario: Submitting Affiliate Information With Invalid Payment Method Details
    Given I am logged into my customer account
    And the payment method selected is PayPal
    When I provide an invalid email address in the PayPal field
    Then I should receive a validation error indicating the PayPal address is invalid

  Scenario: Submitting Affiliate Information With Valid Data
    Given I am logged into my customer account
    And I fill out all required fields with valid data
    When I submit the affiliate information form
    Then my affiliate information should be successfully saved in the system
    And I should receive a success message indicating my account has been updated

  Scenario: Agreeing To Affiliate Terms During First Registration
    Given I am logged into my customer account
    And I have not yet registered as an affiliate
    When I agree to the affiliate terms and submit the form
    Then my affiliate registration should be successfully processed
    And I should receive a success message indicating my account has been created

  Scenario: Uploading Affiliate Documents
    Given I am logged into my customer account
    When I attempt to upload a document for affiliate verification
    Then the upload should be successful if the file size is within the allowed limit
    And an error message should be displayed if the file exceeds the maximum allowed size

  Scenario: Editing Existing Affiliate Information
    Given I am logged into my customer account
    And I have already registered as an affiliate
    When I update my existing affiliate information and submit the form
    Then my updated affiliate information should be successfully saved in the system
    And I should receive a success message indicating my account has been updated

  Scenario: Viewing Affiliate Page With Affiliate Module Disabled
    Given the affiliate module is disabled
    When an authenticated user navigates to the affiliate page
    Then they should be redirected back to their account page with an appropriate error message or notification
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/reward.php
# ==========================================

```gherkin
Feature: Reward Points Management for Account Holders

  Scenario Outline: Customer views their reward points balance
    Given the customer is logged into their account
    When they navigate to the "Reward Points" page
    Then they should see their current reward points balance displayed as <balance>

    Examples:
      | balance |
      | 150     |
      | 0       |
      | 1234    |

  Scenario: Customer views an empty list of reward point transactions
    Given the customer is logged into their account
    When they navigate to the "Reward Points" page
    Then they should see a message indicating that there are no transactions available

  Scenario Outline: Customer views a list of reward point transactions
    Given the customer is logged into their account
    And they have <transaction_count> reward point transactions
    When they navigate to the "Reward Points" page
    Then they should see a list of <transaction_count> transactions displayed

    Examples:
      | transaction_count |
      | 1                 |
      | 3                 |
      | 5                 |

  Scenario: Customer views details of each reward point transaction
    Given the customer is logged into their account
    And they have at least one reward point transaction
    When they navigate to the "Reward Points" page
    Then they should see each transaction's description, date added, and points value

  Scenario: Customer tries to access the Reward Points page without being logged in
    Given the customer is not logged into their account
    When they attempt to navigate to the "Reward Points" page
    Then they should be redirected to the login page with a message prompting them to log in

  Scenario: Customer views reward points earned from an order
    Given the customer is logged into their account
    And they have placed an order that has awarded them reward points
    When they navigate to the "Reward Points" page
    Then they should see a transaction entry for the order with the correct number of points

  Scenario: Customer views redeemed reward points for an order
    Given the customer is logged into their account
    And they have used reward points to place an order
    When they navigate to the "Reward Points" page
    Then they should see a transaction entry indicating the points deducted for the order

  Scenario: Customer views reward points from multiple sources
    Given the customer is logged into their account
    And they have earned reward points through various methods (e.g., orders, referrals)
    When they navigate to the "Reward Points" page
    Then they should see a list of transactions detailing each source and corresponding points

  Scenario: Customer views reward points balance in different currencies
    Given the customer is logged into their account
    And the store supports multiple currencies
    When they navigate to the "Reward Points" page
    Then they should see their reward points balance displayed consistently regardless of currency selection

  Scenario Outline: Customer views pagination for a large number of transactions
    Given the customer is logged into their account
    And they have more than <transaction_count> reward point transactions
    When they navigate to the "Reward Points" page
    Then they should see a paginated list with <page_count> pages

    Examples:
      | transaction_count | page_count |
      | 20                | 2          |
      | 50                | 3          |
      | 100               | 4          |

  Scenario: Customer filters reward point transactions by date range
    Given the customer is logged into their account
    And they have multiple reward point transactions
    When they select a date range and apply the filter on the "Reward Points" page
    Then they should see only the transactions that fall within the selected date range

  Scenario: Customer filters reward point transactions by description keyword
    Given the customer is logged into their account
    And they have multiple reward point transactions with varying descriptions
    When they enter a keyword and apply the filter on the "Reward Points" page
    Then they should see only the transactions that contain the entered keyword in their description

  Scenario: Customer sorts reward point transactions by date added
    Given the customer is logged into their account
    And they have multiple reward point transactions
    When they sort the transactions by "Date Added" on the "Reward Points" page
    Then the transactions should be displayed in ascending or descending order of date added

  Scenario: Customer sorts reward point transactions by points value
    Given the customer is logged into their account
    And they have multiple reward point transactions with varying points values
    When they sort the transactions by "Points" on the "Reward Points" page
    Then the transactions should be displayed in ascending or descending order of points value

  Scenario: Customer clears all filters and sorting on reward point transactions
    Given the customer is logged into their account
    And they have applied filters and/or sorting on the "Reward Points" page
    When they clear all filters and sorting
    Then all transactions should be displayed in their default order without any filtering

  Scenario: Customer navigates to a specific transaction from the list
    Given the customer is logged into their account
    And they have multiple reward point transactions
    When they click on a specific transaction entry on the "Reward Points" page
    Then they should be redirected to the relevant details of that transaction, such as order summary if applicable

  Scenario: Customer views reward points earned from loyalty program activities
    Given the customer is logged into their account
    And the store has a loyalty program that awards points for specific activities
    When they navigate to the "Reward Points" page
    Then they should see transactions related to their participation in the loyalty program

  Scenario: Customer views reward points earned from referring new customers
    Given the customer is logged into their account
    And they have referred new customers who made purchases
    When they navigate to the "Reward Points" page
    Then they should see transactions indicating points awarded for successful referrals
```

This Gherkin document outlines detailed scenarios that test various functionalities of the `opencart/upload/catalog/controller/account/reward.php` file, focusing on the core behavior related to reward point management within a user's account.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/account/reward.php
# ==========================================

```gherkin
Feature: Reward Points Management for Account Page

  Background:
    Given I am logged into my account on the Opencart website
    And I have reward points available in my account

  Scenario: Viewing the Rewards page without any specific page number
    When I navigate to the 'Rewards' section of my account
    Then I should see the rewards listed, starting from the most recent entry
    And the URL should not include a page parameter
    And I should see pagination controls if there are more than 10 reward entries

  Scenario: Viewing the Rewards page with a specific page number
    Given there are multiple pages of reward entries in my account
    When I navigate to the 'Rewards' section of my account with page=2 as URL parameter
    Then I should see the rewards listed, starting from the entry that corresponds to the second page
    And the URL should include a page=2 parameter

  Scenario: No Reward Points Available
    Given I do not have any reward points available in my account
    When I navigate to the 'Rewards' section of my account
    Then I should see a message indicating that there are no rewards available

  Scenario: Checking Breadcrumbs on Rewards Page
    When I navigate to the 'Rewards' section of my account
    Then I should see breadcrumbs with links to Home, Account, and Reward pages
    And clicking on 'Home' breadcrumb should take me to the home page
    And clicking on 'Account' breadcrumb should take me to the account dashboard
    And clicking on 'Reward' breadcrumb should refresh the current rewards page

  Scenario: Pagination Controls Functionality
    Given there are more than 10 reward entries in my account
    When I navigate to the 'Rewards' section of my account
    Then I should see pagination controls at the bottom of the page
    And clicking on the next page link should take me to the next set of rewards
    And clicking on a specific page number should take me directly to that page

  Scenario: Redirect to Login Page if Not Logged In
    Given I am not logged into my account
    When I attempt to navigate to the 'Rewards' section of my account
    Then I should be redirected to the login page
    And after logging in, I should be taken back to the rewards page

  Scenario: Continue Button Functionality
    When I navigate to the 'Rewards' section of my account
    Then I should see a 'Continue' button
    And clicking on the 'Continue' button should take me back to the account dashboard

  Scenario: Language Parameter in URLs
    Given the current language is set to English
    When I navigate to the 'Rewards' section of my account
    Then all URLs in the page should include the language parameter set to English (e.g., language=en-gb)
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/maintenance.php
# ==========================================

```gherkin
Feature: Maintenance Mode Functionality
  As a system administrator,
  I want to ensure that the maintenance mode functionality in OpenCart works as expected,
  So that I can maintain the store without disrupting customer experience.

Scenario Outline: Admin should be able to access the site during maintenance mode
  Given the store is set to maintenance mode
  And I am logged in as an admin user with username "<admin_username>" and password "<admin_password>"
  When I visit the homepage of the store
  Then I should see the main content of the store

Examples:
  | admin_username | admin_password |
  | admin          | admin123       |

Scenario: Non-admin users should be redirected to the maintenance page during maintenance mode
  Given the store is set to maintenance mode
  And I am not logged in as an admin user
  When I visit the homepage of the store
  Then I should be redirected to the maintenance page
  And I should see a message indicating that the site is currently under maintenance

Scenario: Maintenance page should display custom message when provided
  Given the store is set to maintenance mode
  And a custom maintenance message "Our store is temporarily closed for maintenance. Please check back soon." is configured
  When I visit the homepage of the store as a non-admin user
  Then I should see the custom maintenance message on the page

Scenario: Maintenance mode should not affect admin functionalities during maintenance
  Given the store is set to maintenance mode
  And I am logged in as an admin user with username "admin" and password "admin123"
  When I navigate to the Admin Panel
  Then I should be able to access all admin functionalities without any restrictions

Scenario: Maintenance mode should not affect API requests from admin users during maintenance
  Given the store is set to maintenance mode
  And I am logged in as an admin user with username "admin" and password "admin123"
  When I make a valid API request to update a product
  Then the product details should be updated successfully

Scenario: Maintenance mode should prevent non-admin users from accessing specific routes during maintenance
  Given the store is set to maintenance mode
  And I am not logged in as an admin user
  When I try to access the checkout page
  Then I should be redirected to the maintenance page
  And I should see a message indicating that the site is currently under maintenance

Scenario: Maintenance mode should allow access to specific routes if configured during maintenance
  Given the store is set to maintenance mode
  And the login route is configured as an exception
  When I visit the login page of the store as a non-admin user
  Then I should be able to see the login form without being redirected to the maintenance page

Scenario: Maintenance mode status can be toggled by changing configuration settings
  Given the store is set to maintenance mode
  And I change the maintenance mode setting to "Off" in the configuration
  When I visit the homepage of the store as a non-admin user
  Then I should see the main content of the store without any redirection

Scenario: Maintenance mode should not affect cron jobs or scheduled tasks
  Given the store is set to maintenance mode
  And a scheduled task is configured to run every hour
  When the scheduled task is triggered
  Then the scheduled task should execute successfully as usual
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/maintenance.php
# ==========================================

```gherkin
Feature: Maintenance Mode Functionality

  Scenario: User is in maintenance mode and not logged in as admin, should see maintenance page for non-ignored routes
    Given the configuration "config_maintenance" is set to true
    And the route requested is "product/category"
    And the user is not logged in as an admin
    When the Maintenance controller's index method is called
    Then the system should return an action pointing to 'common/maintenance'

  Scenario: User is in maintenance mode and not logged in as admin, should see maintenance page for a non-API route not in ignore list
    Given the configuration "config_maintenance" is set to true
    And the route requested is "account/login"
    And the user is not logged in as an admin
    When the Maintenance controller's index method is called
    Then the system should return an action pointing to 'common/maintenance'

  Scenario: User is in maintenance mode and not logged in as admin, should be able to access ignored routes
    Given the configuration "config_maintenance" is set to true
    And the route requested is "common/language/language"
    And the user is not logged in as an admin
    When the Maintenance controller's index method is called
    Then the system should return null

  Scenario: User is in maintenance mode and not logged in as admin, should be able to access other ignored routes
    Given the configuration "config_maintenance" is set to true
    And the route requested is "common/currency/currency"
    And the user is not logged in as an admin
    When the Maintenance controller's index method is called
    Then the system should return null

  Scenario: User is in maintenance mode and logged in as admin, should be able to access any route
    Given the configuration "config_maintenance" is set to true
    And the route requested is "product/category"
    And the user is logged in as an admin
    When the Maintenance controller's index method is called
    Then the system should return null

  Scenario: User is not in maintenance mode, should be able to access any route regardless of login status
    Given the configuration "config_maintenance" is set to false
    And the route requested is "product/category"
    And the user is not logged in as an admin
    When the Maintenance controller's index method is called
    Then the system should return null

  Scenario: User is in maintenance mode and accessing an API route, should be able to access the API route regardless of login status
    Given the configuration "config_maintenance" is set to true
    And the route requested is "api/product/category"
    And the user is not logged in as an admin
    When the Maintenance controller's index method is called
    Then the system should return null

  Scenario: User is in maintenance mode and accessing a default action with no route specified, should see maintenance page if not logged in as admin
    Given the configuration "config_maintenance" is set to true
    And the route requested is not specified
    And the user is not logged in as an admin
    And the default action 'common/home' is configured
    When the Maintenance controller's index method is called
    Then the system should return an action pointing to 'common/maintenance'
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/application.php
# ==========================================

```gherkin
Feature: Application Startup Logic Testing

  Background:
    Given I have access to the OpenCart environment
    And the application.php file in opencart/upload/catalog/controller/startup/ has been updated
    And I am using a testing framework that supports Gherkin syntax

  Scenario: Verify that the database connection is established during startup
    When the application starts up
    Then the database connection should be successfully established
    And no errors related to database connection should be logged

  Scenario: Verify that the session is started during startup
    When the application starts up
    Then a new session should be started or an existing one should be resumed
    And the session ID should be available in the session storage

  Scenario: Verify that language settings are loaded during startup
    Given the default language setting is configured in the OpenCart admin panel
    When the application starts up
    Then the language settings specified in the configuration should be loaded
    And the language text variables should be available for use throughout the application

  Scenario: Verify that the request URI is parsed during startup
    Given a specific URL path is requested by the client
    When the application starts up
    Then the request URI should be correctly parsed
    And the route of the request should be determined based on the parsed URI

  Scenario: Verify that the pre-action modifications are executed during startup
    Given there are pre-action modification scripts available
    When the application starts up
    Then all pre-action modification scripts should be executed in the correct order
    And any side effects caused by these scripts should be properly handled

  Scenario: Verify that the post-action modifications are executed during startup
    Given there are post-action modification scripts available
    When the application starts up and reaches the post-action phase
    Then all post-action modification scripts should be executed in the correct order
    And any side effects caused by these scripts should be properly handled

  Scenario: Verify that the output modification is applied during startup
    Given there are output modification scripts available
    When the application generates an output response
    Then the output should be modified according to the specified rules defined in the output modification scripts

  Scenario: Verify that the error handling mechanism is triggered for critical errors
    Given a critical error occurs during the startup process (e.g., database connection failure)
    When the application starts up
    Then the error handling mechanism should be triggered
    And an appropriate error message should be displayed to the user or logged

  Scenario: Verify that the maintenance mode check is performed during startup
    Given the maintenance mode is enabled in the OpenCart admin panel
    When the application starts up
    Then the maintenance mode check should be performed
    And a maintenance mode message should be displayed to non-admin users

  Scenario: Verify that the cache is initialized during startup
    Given caching is enabled in the OpenCart configuration
    When the application starts up
    Then the cache system should be properly initialized
    And cached data should be available for use throughout the application

  Scenario: Verify that the event system is initialized during startup
    Given there are events defined in the OpenCart configuration
    When the application starts up
    Then the event system should be properly initialized
    And all registered events should be ready to be triggered by their respective triggers
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/application.php
# ==========================================

```gherkin
Feature: Application Controller Functionality
  As a QA Architect,
  I want to ensure that the Application controller correctly initializes and registers essential components,
  So that the system behaves as expected without any missing dependencies.

  Background:
    Given an instance of the Application controller is initialized

  Scenario: Weight component registration
    When the index method of the Application controller is executed
    Then a new instance of Opencart\System\Library\Cart\Weight should be created with the registry as a parameter
    And this Weight instance should be set in the registry under the key 'weight'

  Scenario: Length component registration
    When the index method of the Application controller is executed
    Then a new instance of Opencart\System\Library\Cart\Length should be created with the registry as a parameter
    And this Length instance should be set in the registry under the key 'length'

  Scenario: Cart component registration
    When the index method of the Application controller is executed
    Then a new instance of Opencart\System\Library\Cart\Cart should be created with the registry as a parameter
    And this Cart instance should be set in the registry under the key 'cart'

  Scenario Outline: Verify that specific component is correctly registered in the registry
    Given an instance of the Application controller has executed its index method
    When I retrieve the <component_name> from the registry using the key '<key>'
    Then it should be an instance of <class_name>
  
    Examples:
      | component_name | key    | class_name                            |
      | Weight         | weight | Opencart\System\Library\Cart\Weight   |
      | Length         | length | Opencart\System\Library\Cart\Length   |
      | Cart           | cart   | Opencart\System\Library\Cart\Cart     |

  Scenario: Ensure no other components are registered in the registry
    Given an instance of the Application controller has executed its index method
    When I retrieve all keys from the registry
    Then the registry should only contain the following keys: 'weight', 'length', and 'cart'
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/event.php
# ==========================================

```gherkin
Feature: Event Handling in Opencart Startup

  Background:
    Given I have an instance of Opencart running with the updated event.php file
    And the event registry is initialized properly

  Scenario: Triggering events on controller startup
    Given there is an event listener registered for 'startup'
    When the startup controller loads
    Then the event listener should be triggered exactly once

  Scenario: Event registration and triggering with parameters
    Given I register an event listener for 'user.login' that expects two parameters: username and password
    And the user login process triggers the 'user.login' event with 'testUser' and 'testPass'
    Then the event listener should be called with 'testUser' as the first argument and 'testPass' as the second argument

  Scenario: Multiple listeners for a single event
    Given I register two different event listeners for 'customer.add'
    When a new customer is added triggering the 'customer.add' event
    Then both event listeners should be triggered in the order they were registered

  Scenario: Removing an event listener before it triggers
    Given there is an event listener registered for 'product.view'
    And I remove this event listener before the 'product.view' event is triggered
    When a product is viewed and the 'product.view' event would normally be triggered
    Then the event listener should not be called

  Scenario: Event triggering with dynamic parameters
    Given there is an event listener registered for 'checkout.confirm'
    And this listener expects an array of order details as a parameter
    When the checkout process confirms an order and triggers the 'checkout.confirm' event with detailed order information
    Then the event listener should be called with the correct order details

  Scenario: Handling exceptions in event listeners without stopping other listeners
    Given there are two event listeners registered for 'order.status.update'
    And the first event listener throws an exception when triggered
    When an order status is updated and the 'order.status.update' event is triggered
    Then the second event listener should still be called even though the first one threw an exception

  Scenario: Event triggering with no listeners registered
    Given there are no event listeners registered for 'product.delete'
    When a product is deleted and the 'product.delete' event is triggered
    Then nothing should happen as there are no listeners to handle this event
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/event.php
# ==========================================

```gherkin
Feature: Event Registration from Database
  As a QA Architect
  I want to ensure that events are registered correctly based on the updated logic in opencart/upload/catalog/controller/startup/event.php
  So that the system behaves as expected when triggers are fired

  Background:
    Given the Opencart system is set up and running
    And the Event controller is being tested
    And the database contains events with specific triggers and actions

  Scenario: Catalog Trigger Event Registration
    Given there is an event in the database with trigger 'catalog/product/view' and action 'extension/module/example'
    When the Event controller's index method is executed
    Then the event should be registered with the trigger 'product/view'
    And the action should be set to 'extension/module/example'
    And the sort order should be applied correctly

  Scenario: System Trigger Event Registration
    Given there is an event in the database with trigger 'system/user/login' and action 'extension/module/authenticator'
    When the Event controller's index method is executed
    Then the event should be registered with the trigger 'system/user/login'
    And the action should be set to 'extension/module/authenticator'
    And the sort order should be applied correctly

  Scenario: Mixed Trigger Events Registration
    Given there are multiple events in the database:
      | Trigger               | Action                         | Sort Order |
      |-----------------------|----------------------------------|------------|
      | catalog/product/view  | extension/module/example         | 1          |
      | system/user/login     | extension/module/authenticator   | 2          |
      | catalog/category/view | extension/module/category        | 3          |
    When the Event controller's index method is executed
    Then the following events should be registered:
      | Trigger               | Action                         | Sort Order |
      |-----------------------|----------------------------------|------------|
      | product/view          | extension/module/example         | 1          |
      | system/user/login     | extension/module/authenticator   | 2          |
      | category/view         | extension/module/category        | 3          |

  Scenario: No Events in Database
    Given there are no events in the database
    When the Event controller's index method is executed
    Then no events should be registered

  Scenario: Invalid Trigger Format
    Given there is an event in the database with trigger 'invalid/trigger' and action 'extension/module/example'
    When the Event controller's index method is executed
    Then the event with trigger 'invalid/trigger' should not be registered

  Scenario: Multiple Catalog Triggers
    Given there are multiple catalog events in the database:
      | Trigger               | Action                         | Sort Order |
      |-----------------------|----------------------------------|------------|
      | catalog/product/view  | extension/module/example         | 1          |
      | catalog/category/view | extension/module/category        | 2          |
    When the Event controller's index method is executed
    Then the following events should be registered:
      | Trigger               | Action                         | Sort Order |
      |-----------------------|----------------------------------|------------|
      | product/view          | extension/module/example         | 1          |
      | category/view         | extension/module/category        | 2          |

  Scenario: Multiple System Triggers
    Given there are multiple system events in the database:
      | Trigger                 | Action                         | Sort Order |
      |-------------------------|----------------------------------|------------|
      | system/user/login       | extension/module/authenticator   | 1          |
      | system/user/logout      | extension/module/deauthenticator | 2          |
    When the Event controller's index method is executed
    Then the following events should be registered:
      | Trigger                 | Action                         | Sort Order |
      |-------------------------|----------------------------------|------------|
      | system/user/login       | extension/module/authenticator   | 1          |
      | system/user/logout      | extension/module/deauthenticator | 2          |

  Scenario: Catalog Trigger with Subdirectory
    Given there is an event in the database with trigger 'catalog/product/review/add' and action 'extension/module/review'
    When the Event controller's index method is executed
    Then the event should be registered with the trigger 'product/review/add'
    And the action should be set to 'extension/module/review'
    And the sort order should be applied correctly

  Scenario: System Trigger Without Subdirectory
    Given there is an event in the database with trigger 'system/user/login' and action 'extension/module/authenticator'
    When the Event controller's index method is executed
    Then the event should be registered with the trigger 'system/user/login'
    And the action should be set to 'extension/module/authenticator'
    And the sort order should be applied correctly
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/authorize.php
# ==========================================

```gherkin
# Scenarios for opencart/upload/catalog/controller/startup/authorize.php

Feature: Authorize Controller Functionality
  As a system,
  I want to ensure that the authorize controller handles user authorization correctly,
  So that only authorized users can access certain parts of the application.

  Background:
    Given the OpenCart environment is set up and running
    And the "opencart/upload/catalog/controller/startup/authorize.php" file is updated with the new logic

  Scenario: Authorized User Accessing Protected Route
    Given an authorized user is logged in
    When they attempt to access a protected route
    Then they should be able to view the protected content without any issues
    And no redirection or authorization errors should occur

  Scenario: Unauthorized User Attempting to Access Protected Route
    Given an unauthorized user (guest) is not logged in
    When they attempt to access a protected route
    Then they should be redirected to the login page
    And an appropriate authorization error message should be displayed

  Scenario: Authorized Admin User Accessing Admin-Only Route
    Given an authorized admin user is logged in
    When they attempt to access an admin-only route
    Then they should be able to view the admin content without any issues
    And no redirection or authorization errors should occur

  Scenario: Non-Admin User Attempting to Access Admin-Only Route
    Given a non-admin user is logged in
    When they attempt to access an admin-only route
    Then they should be redirected to the customer account page or home page
    And an appropriate authorization error message indicating insufficient permissions should be displayed

  Scenario: Session Timeout for Authorized User on Protected Route
    Given an authorized user was previously logged in
    And their session has expired due to inactivity
    When they attempt to access a protected route
    Then they should be redirected to the login page
    And an appropriate session timeout message should be displayed

  Scenario: Session Timeout for Admin User on Admin-Only Route
    Given an admin user was previously logged in
    And their session has expired due to inactivity
    When they attempt to access an admin-only route
    Then they should be redirected to the login page
    And an appropriate session timeout message should be displayed

  Scenario: Successful Authorization Check for API Requests
    Given a valid API request with correct credentials is made
    When the authorize controller processes the request
    Then the request should be authorized successfully
    And the requested data or action should be processed without any issues

  Scenario: Failed Authorization Check for API Requests
    Given an invalid API request with incorrect credentials is made
    When the authorize controller processes the request
    Then the request should not be authorized
    And an appropriate authorization error message should be returned in the response
```
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/authorize.php
# ==========================================

```gherkin
Feature: Authorize Controller Functionalities

  Scenario: Redirect to home if 2FA is disabled and accessing account/authorize
    Given the configuration setting 'config_2fa' is set to false
    And the customer is logged in
    When a request is made with route 'account/authorize'
    Then the user should be redirected to the common/home page

  Scenario: Allow access if 2FA is enabled and token is valid
    Given the configuration setting 'config_2fa' is set to true
    And the customer is logged in
    And a valid authorize token exists for the customer
    When a request is made with route 'account/authorize'
    Then no redirection should occur

  Scenario: Redirect to account/authorize if 2FA is enabled, token is invalid, and total attempts are less than or equal to 2
    Given the configuration setting 'config_2fa' is set to true
    And the customer is logged in
    And an invalid authorize token exists for the customer with total attempts of 1
    When a request is made with route 'account/authorize'
    Then the user should be redirected to account/authorize

  Scenario: Redirect to account/authorize if 2FA is enabled, no token exists, and on different route
    Given the configuration setting 'config_2fa' is set to true
    And the customer is logged in
    And no authorize token exists for the customer
    When a request is made with route 'account/edit'
    Then the user should be redirected to account/authorize

  Scenario: Redirect to account/authorize.reset if 2FA is enabled, token is invalid, and total attempts exceed 2
    Given the configuration setting 'config_2fa' is set to true
    And the customer is logged in
    And an invalid authorize token exists for the customer with total attempts of 3
    When a request is made with route 'account/edit'
    Then the user should be redirected to account/authorize.reset

  Scenario: Do not redirect if already on account/authorize page and 2FA is enabled
    Given the configuration setting 'config_2fa' is set to true
    And the customer is logged in
    And an invalid authorize token exists for the customer with total attempts of 1
    When a request is made with route 'account/authorize'
    Then no redirection should occur

  Scenario: Do not redirect if already on account/logout page and 2FA is enabled
    Given the configuration setting 'config_2fa' is set to true
    And the customer is logged in
    And an invalid authorize token exists for the customer with total attempts of 1
    When a request is made with route 'account/logout'
    Then no redirection should occur

  Scenario: Allow access if no specific route is provided
    Given the configuration setting 'config_2fa' is set to true
    And the customer is logged in
    And a valid authorize token exists for the customer
    When a request is made without any route parameter
    Then no redirection should occur

  Scenario: Allow access if route does not require authorization check
    Given the configuration setting 'config_2fa' is set to true
    And the customer is logged in
    And an invalid authorize token exists for the customer with total attempts of 1
    When a request is made with route 'common/home'
    Then no redirection should occur

  Scenario: Remove method call from route before processing
    Given the configuration setting 'config_2fa' is set to true
    And the customer is logged in
    And an invalid authorize token exists for the customer with total attempts of 1
    When a request is made with route 'account/authorize.validate'
    Then the user should be redirected to account/authorize

  Scenario: Allow access if no token is provided and not on sensitive routes
    Given the configuration setting 'config_2fa' is set to true
    And the customer is logged in
    When a request is made with route 'product/category'
    Then no redirection should occur
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/session.php
# ==========================================

```gherkin
Feature: Session Management in Opencart

  Background:
    Given I have access to the OpenCart application
    And I am using the updated session.php file located at opencart/upload/catalog/controller/startup/session.php

  Scenario: Start a new session when none exists
    Given there is no existing session
    When the application starts and initializes the session controller
    Then a new session should be created with a unique session ID
    And the session data should be initialized properly

  Scenario: Resume an existing session when it already exists
    Given there is an existing session with valid session data
    When the application starts and initializes the session controller
    Then the existing session should be resumed using the current session ID
    And the previous session data should be loaded correctly

  Scenario: Session handling for guest users
    Given I am a guest user without any logged-in state
    When the application starts and initializes the session controller
    Then a new session should be created specifically for the guest user
    And the session should not contain any customer-specific data

  Scenario: Handling of invalid session ID during session initialization
    Given there is an existing session but the session ID is invalid or expired
    When the application starts and initializes the session controller
    Then a new session should be created to replace the old, invalid one
    And all previous session data should be discarded

  Scenario: Session handling with secure settings enabled
    Given the OpenCart configuration has secure settings enabled for sessions
    When the application starts and initializes the session controller
    Then the session should be managed over a secure connection (HTTPS)
    And any attempt to access or modify the session via an insecure connection should fail

  Scenario: Session handling with cookie-based session management
    Given OpenCart is configured to use cookies for session management
    When the application starts and initializes the session controller
    Then a session cookie should be created and sent to the client's browser
    And subsequent requests should include this session cookie to manage the session

  Scenario: Handling of concurrent sessions by the same user
    Given I am logged in as a user with an active session
    When I attempt to initiate another session from a different browser or device
    Then a new session should be created for the second login instance
    And both sessions should operate independently without interference

  Scenario: Session cleanup and garbage collection
    Given there are expired sessions stored in the system
    When the application starts and initializes the session controller
    Then the session controller should trigger garbage collection to remove expired sessions
    And the storage used by these expired sessions should be freed up

  Scenario: Handling of large session data sizes
    Given I have a session that contains a significant amount of data
    When the application starts and initializes the session controller
    Then the session should handle the large data size efficiently without performance degradation
    And the session data should not be truncated or corrupted

  Scenario: Session handling with custom session storage options configured
    Given OpenCart is configured to use a non-default session storage option (e.g., database, Redis)
    When the application starts and initializes the session controller
    Then sessions should be managed using the specified custom storage mechanism
    And session data should be read from and written to this custom storage appropriately

  Scenario: Handling of session timeouts based on inactivity
    Given I have an active session with a configured timeout duration
    When there is no activity for the defined period leading up to the timeout
    Then the session should automatically expire after the specified time
    And any subsequent requests requiring authentication should be redirected to the login page

  Scenario: Session handling during user logout
    Given I am logged in and have an active session
    When I perform a logout action within the application
    Then the current session should be terminated and invalidated immediately
    And all session data associated with the user should be removed or cleared securely
```



# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/session.php
# ==========================================

```gherkin
Feature: Session Management in Opencart

  Background:
    Given the Opencart system is configured with necessary settings for session management
    And the request object is initialized with relevant parameters
    And the response object is ready to accept headers and cookies
    And the API model is set up to handle API token-related operations

  Scenario: Starting a Session for an API Request with Valid Token
    Given an API request with route 'api/some_endpoint' and a valid API token in GET parameters
    When the session controller processes this request
    Then the system should clean existing API sessions
    And the API model should retrieve API information using the provided token
    And a new session should be started using the API token
    And the API session ID should be updated in the database

  Scenario: Starting a Session for an API Request with Invalid Token
    Given an API request with route 'api/some_endpoint' and an invalid API token in GET parameters
    When the session controller processes this request
    Then no new session should be started
    And the API session ID should not be updated in the database

  Scenario: Starting a Session for a Non-API Request with Existing Cookie
    Given a non-API request with an existing session cookie
    When the session controller processes this request
    Then the system should retrieve the session ID from the request cookie
    And a new session should be started using the retrieved session ID
    And a response header 'Cache-Control' with value 'no-store, no-cache, must-revalidate, post-check=0, pre-check=0' should be set
    And a response cookie with the session name and options (expires, path, secure, httponly, SameSite) should be added

  Scenario: Starting a Session for a Non-API Request without Existing Cookie
    Given a non-API request without an existing session cookie
    When the session controller processes this request
    Then a new session ID should be generated and used to start a new session
    And a response header 'Cache-Control' with value 'no-store, no-cache, must-revalidate, post-check=0, pre-check=0' should be set
    And a response cookie with the session name and options (expires, path, secure, httponly, SameSite) should be added

  Scenario: Ensuring Multiple Concurrent Sessions are Possible via Cookies
    Given multiple concurrent requests from different parts of the system requiring separate cookie sessions for security reasons
    When the session controller processes each request
    Then each request should receive its own unique session ID and corresponding response cookies
    And the 'httponly' attribute in the response cookies should be set to false to allow JavaScript access as per configuration
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/customer.php
# ==========================================

Certainly! To create detailed Gherkin scenarios, we need to hypothesize some likely functionalities based on the typical responsibilities of a `customer.php` controller in an Opencart startup context. This controller often handles session management, customer data loading, and other initializations related to the customer's state during their interaction with the site.

Let's assume this updated file includes:
1. Checking if a customer is logged in.
2. Loading customer data into the session if they are logged in.
3. Setting guest status if no customer is logged in.
4. Initializing some essential data required for the customer session (like cart, wishlists, etc.).

Here are detailed Gherkin scenarios focusing only on these assumed functionalities:

```gherkin
Feature: Customer Session Management in Opencart

  Background:
    Given I have a valid Opencart setup with the updated customer.php controller

  Scenario: Customer is logged in and their data is loaded into session
    Given the customer with ID '123' is logged in
    When the startup/customer.php controller is executed
    Then the customer's details should be loaded into the session
    And the cart data associated with the customer should be initialized
    And the wishlist data associated with the customer should be initialized

  Scenario: Customer is not logged in and guest status is set
    Given no customer is logged in
    When the startup/customer.php controller is executed
    Then the guest status should be set in the session
    And a new cart should be initialized for the guest
    And a new wishlist should be initialized for the guest

  Scenario: Customer data is not loaded if an invalid session exists
    Given the customer with ID '123' has an expired or invalid session
    When the startup/customer.php controller is executed
    Then no customer's details should be loaded into the session
    And the guest status should be set in the session

  Scenario: Customer data is reloaded when a valid session exists after logout and login
    Given the customer with ID '123' was previously logged out
    And the same customer logs back in
    When the startup/customer.php controller is executed
    Then the customer's details should be loaded into the session
    And the cart data associated with the customer should be re-initialized
    And the wishlist data associated with the customer should be re-initialized

  Scenario: Guest status remains if customer attempts to log in with incorrect credentials
    Given a guest user is attempting to log in with incorrect credentials
    When the startup/customer.php controller is executed
    Then the guest status should remain in the session
    And no customer details should be loaded into the session
```

These scenarios are based on common functionalities expected from such a controller file. Adjustments can be made based on specific behaviors implemented in the actual code update.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/customer.php
# ==========================================

```gherkin
Feature: Customer Initialization and Group Configuration
  As a system,
  I want to ensure that customer initialization and group configuration are handled correctly in the startup process,
  So that the application behaves as expected based on the customer's session data or login status.

  Scenario: Customer is not logged in and has no session data
    Given the customer is not logged in
    And there is no customer session data available
    When the index method of the Customer class is called
    Then a new instance of \Opencart\System\Library\Cart\Customer should be created with the registry as its parameter
    And the config_customer_group_id should remain unchanged

  Scenario: Customer is not logged in but has session data
    Given the customer is not logged in
    And there is customer session data available with a customer group ID of 3
    When the index method of the Customer class is called
    Then a new instance of \Opencart\System\Library\Cart\Customer should be created with the registry as its parameter
    And the config_customer_group_id should be set to 3

  Scenario: Customer is logged in and has no session data
    Given the customer is logged in
    And there is no customer session data available
    And the customer's group ID is 4 when queried through getGroupId method
    When the index method of the Customer class is called
    Then a new instance of \Opencart\System\Library\Cart\Customer should be created with the registry as its parameter
    And the config_customer_group_id should be set to 4

  Scenario: Customer is logged in and has session data with different group ID
    Given the customer is logged in
    And there is customer session data available with a customer group ID of 3
    And the customer's group ID is 5 when queried through getGroupId method
    When the index method of the Customer class is called
    Then a new instance of \Opencart\System\Library\Cart\Customer should be created with the registry as its parameter
    And the config_customer_group_id should be set to 3

  Scenario: Customer is logged in and has session data with same group ID
    Given the customer is logged in
    And there is customer session data available with a customer group ID of 4
    And the customer's group ID is 4 when queried through getGroupId method
    When the index method of the Customer class is called
    Then a new instance of \Opencart\System\Library\Cart\Customer should be created with the registry as its parameter
    And the config_customer_group_id should be set to 4
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/error.php
# ==========================================

```gherkin

Feature: Error Handling in Startup Controller

  Background:
    Given I am using an OpenCart environment
    And the "opencart/upload/catalog/controller/startup/error.php" file has been updated

  Scenario: Displaying a generic error message when no specific error is provided
    When the startup error controller is triggered without any specific error details
    Then a generic error message should be displayed to the user
    And the HTTP status code should be set to 500 (Internal Server Error)

  Scenario: Displaying a specific error message when an error parameter is provided in the URL
    Given an error parameter "Page not found" is appended to the URL query string
    When the startup error controller is triggered with the error parameter
    Then the specific error message "Page not found" should be displayed to the user
    And the HTTP status code should be set to 404 (Not Found)

  Scenario: Handling JSON request format for errors
    Given a client sends a request with an Accept header of "application/json"
    When the startup error controller is triggered with an error parameter "Invalid request"
    Then a JSON response containing the error message "Invalid request" should be returned
    And the HTTP status code should be set to 400 (Bad Request)

  Scenario: Logging errors to a file when logging is enabled
    Given logging of errors to a file is enabled in OpenCart configuration
    When an error occurs and triggers the startup error controller with message "Database connection failed"
    Then the error message "Database connection failed" should be logged to the specified log file

  Scenario: Redirecting to maintenance page when maintenance mode is active
    Given the OpenCart store is in maintenance mode
    When an attempt is made to access a non-maintenance URL
    Then the user should be redirected to the maintenance page
    And no error message from the startup error controller should be displayed

  Scenario: Handling fatal errors with custom error handler
    Given a fatal error occurs during the execution of OpenCart
    When the PHP interpreter triggers the custom error handler in the startup error controller
    Then a user-friendly error message should be displayed without revealing sensitive information
    And the HTTP status code should be set to 503 (Service Unavailable)

  Scenario: Translating error messages based on user's language preference
    Given the user has selected Spanish as their preferred language
    When an error occurs and triggers the startup error controller with message "An unexpected error occurred"
    Then the error message should be displayed in Spanish, e.g., "Se produjo un error inesperado"

  Scenario: Ensuring CSRF token is not required for error handling
    Given a CSRF token is missing from the request
    When an error occurs and triggers the startup error controller
    Then no CSRF validation should occur
    And the error message should be displayed to the user without any interruption

```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/error.php
# ==========================================

```gherkin
Feature: Error Handling in OpenCart
  As an application developer,
  I want to ensure that errors are handled gracefully in OpenCart,
  So that the system can log and display errors according to configuration settings.

Scenario Outline: Errors should be suppressed when error reporting is turned off
  Given the error reporting level is set to <error_reporting_level>
  When an error with code <error_code> occurs
  Then the error should not be thrown

  Examples:
    | error_reporting_level | error_code |
    | 0                     | E_USER_NOTICE |

Scenario Outline: Errors should be converted to ErrorException when error reporting is on
  Given the error reporting level is set to <error_reporting_level>
  When an error with code <error_code> occurs
  Then a new ErrorException with message "<message>", code "<error_code>", file "<file>", and line "<line>" should be thrown

  Examples:
    | error_reporting_level | error_code     | message        | file         | line |
    | E_ALL                 | E_USER_NOTICE  | Sample Notice  | /path/to.php | 123  |

Scenario: Exceptions should be logged when config_error_log is enabled
  Given the configuration setting 'config_error_log' is set to true
  And an exception with message "Sample Exception", file "/path/to/exception.php", and line 456 occurs
  When the exception handler processes the exception
  Then the log should contain the message "Sample Exception in /path/to/exception.php on line 456"

Scenario: Exceptions should be displayed when config_error_display is enabled
  Given the configuration setting 'config_error_display' is set to true
  And an exception with message "Sample Exception", file "/path/to/exception.php", and line 456 occurs
  When the exception handler processes the exception
  Then the output should display the message "Sample Exception in /path/to/exception.php on line 456"

Scenario: Exceptions should redirect to error page when config_error_display is disabled
  Given the configuration setting 'config_error_display' is set to false
  And the configuration setting 'error_page' is set to "/custom-error-page"
  And an exception with message "Sample Exception", file "/path/to/exception.php", and line 456 occurs
  When the exception handler processes the exception
  Then a redirect should be issued to "/custom-error-page"

Scenario: Errors and exceptions are handled after setting error handlers
  Given the Error controller is initialized
  When the index method of Error controller is called
  Then the error handler should be set to the 'error' method of Error controller
  And the exception handler should be set to the 'exception' method of Error controller
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/tax.php
# ==========================================

```gherkin
Feature: Tax Calculation Startup Configuration
  As a system architect,
  I want to ensure that the tax calculation startup configuration behaves as expected,
  So that accurate tax calculations are performed during checkout.

Scenario: Default Tax Class is Set Correctly on Load
  Given the Opencart system has been initialized
  When the "startup/tax.php" file is executed
  Then the default tax class should be set in the session

Scenario: Customer Tax Zone is Detected and Applied Correctly
  Given the Opencart system has been initialized with a customer logged in
  And the customer's location (address) is known
  When the "startup/tax.php" file is executed
  Then the tax zone should be detected based on the customer's address
  And the detected tax zone should be applied to the session

Scenario: Guest Tax Zone is Detected and Applied Correctly Based on IP Address
  Given the Opencart system has been initialized with a guest user
  And no specific address has been provided by the guest
  When the "startup/tax.php" file is executed
  Then the tax zone should be detected based on the customer's IP address
  And the detected tax zone should be applied to the session

Scenario: Tax Zone is Not Detected and Default Zone is Applied
  Given the Opencart system has been initialized with a guest user
  And the IP address cannot determine a specific tax zone
  When the "startup/tax.php" file is executed
  Then the default tax zone should be applied to the session

Scenario: Tax Calculation Method is Set Correctly Based on Configuration
  Given the Opencart system has been initialized
  And the tax calculation method (based, shipping, payment) is configured in settings
  When the "startup/tax.php" file is executed
  Then the correct tax calculation method should be set in the session

Scenario: Tax Rates are Loaded and Applied Correctly
  Given the Opencart system has been initialized
  And there are predefined tax rates available in the database
  When the "startup/tax.php" file is executed
  Then all applicable tax rates should be loaded into the session
  And the tax rates should be correctly associated with their respective classes

Scenario: Customer Tax Exemption Status is Checked and Applied
  Given the Opencart system has been initialized with a customer logged in
  And the customer has an exemption status set in their profile
  When the "startup/tax.php" file is executed
  Then the tax exemption status should be checked
  And if applicable, tax should be exempted for that customer

Scenario: Tax Class and Rate Updates are Reflected Immediately
  Given the Opencart system has been initialized
  And a tax class or rate has been updated in the admin panel
  When the "startup/tax.php" file is executed again after the update
  Then the updated tax class or rate should be reflected in the session

Scenario: Handling of Multiple Tax Classes for Different Products
  Given the Opencart system has been initialized
  And there are products with different tax classes available
  When the "startup/tax.php" file is executed
  Then all applicable tax classes should be loaded into the session
  And each product should have its correct tax class and rate applied

Scenario: Error Handling for Tax Class Retrieval Failure
  Given the Opencart system has been initialized
  And there is an error in retrieving the default tax class from the database
  When the "startup/tax.php" file is executed
  Then an appropriate error should be logged
  And a fallback mechanism should be triggered to set a default tax rate

Scenario: Error Handling for Tax Rate Retrieval Failure
  Given the Opencart system has been initialized
  And there is an error in retrieving the tax rates from the database
  When the "startup/tax.php" file is executed
  Then an appropriate error should be logged
  And a fallback mechanism should be triggered to set default tax rates

Scenario: System Logs Tax Configuration Actions
  Given the Opencart system has been initialized
  When the "startup/tax.php" file is executed
  Then all actions related to tax configuration (e.g., setting default tax class, loading tax zones) should be logged in the system logs
```

This Gherkin document provides detailed scenarios that focus on testing the capabilities of the `opencart/upload/catalog/controller/startup/tax.php` file specifically. Each scenario covers different aspects of tax configuration and ensures that the file behaves as expected under various conditions.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/tax.php
# ==========================================

```gherkin
Feature: Tax Configuration Based on Address Information

  Background:
    Given an instance of Opencart is running
    And the Tax class has been initialized
    And the registry is set up correctly

  Scenario: Shipping address is provided in session data
    Given the shipping_address is set in the session with country_id 1 and zone_id 2
    When the index method of Tax class is executed
    Then the tax shipping address should be set to country_id 1 and zone_id 2

  Scenario: Payment address is provided in session data
    Given the payment_address is set in the session with country_id 3 and zone_id 4
    When the index method of Tax class is executed
    Then the tax payment address should be set to country_id 3 and zone_id 4

  Scenario: Neither shipping nor payment address is provided, using default config for both
    Given the shipping_address is not set in the session
    And the payment_address is not set in the session
    And the config_tax_default is set to 'both'
    And the default config_country_id is 5
    And the default config_zone_id is 6
    When the index method of Tax class is executed
    Then the tax shipping address should be set to country_id 5 and zone_id 6
    And the tax payment address should be set to country_id 5 and zone_id 6

  Scenario: Default tax setting for shipping when no session data exists
    Given the shipping_address is not set in the session
    And the config_tax_default is set to 'shipping'
    And the default config_country_id is 7
    And the default config_zone_id is 8
    When the index method of Tax class is executed
    Then the tax shipping address should be set to country_id 7 and zone_id 8

  Scenario: Default tax setting for payment when no session data exists
    Given the payment_address is not set in the session
    And the config_tax_default is set to 'payment'
    And the default config_country_id is 9
    And the default config_zone_id is 10
    When the index method of Tax class is executed
    Then the tax payment address should be set to country_id 9 and zone_id 10

  Scenario: Store address is always set from configuration
    Given the default config_country_id is 5
    And the default config_zone_id is 6
    When the index method of Tax class is executed
    Then the tax store address should be set to country_id 5 and zone_id 6
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/marketing.php
# ==========================================

```gherkin
Feature: Marketing Startup Controller Functionality
  As a system user,
  I want to ensure that the marketing startup controller functions correctly,
  So that marketing campaigns are handled appropriately during application startup.

Scenario: Tracking URL parameter is processed successfully
  Given the system has received a request with a tracking URL parameter "tracking_id=123"
  When the Marketing Startup Controller processes the request
  Then the session should store the tracking ID as "123"

Scenario: Affiliate ID is extracted from the URL and stored in session
  Given the system has received a request with an affiliate URL parameter "af=456"
  When the Marketing Startup Controller processes the request
  Then the session should store the affiliate ID as "456"

Scenario: Campaign name is extracted from the URL and stored in session
  Given the system has received a request with a campaign URL parameter "campaign_name=test_campaign"
  When the Marketing Startup Controller processes the request
  Then the session should store the campaign name as "test_campaign"

Scenario: Click ID is extracted from the URL and stored in session
  Given the system has received a request with a click ID URL parameter "click=789"
  When the Marketing Startup Controller processes the request
  Then the session should store the click ID as "789"

Scenario: Multiple marketing parameters are processed correctly
  Given the system has received a request with multiple marketing URL parameters "tracking_id=123&af=456&campaign_name=test_campaign&click=789"
  When the Marketing Startup Controller processes the request
  Then the session should store the tracking ID as "123"
  And the session should store the affiliate ID as "456"
  And the session should store the campaign name as "test_campaign"
  And the session should store the click ID as "789"

Scenario: Marketing parameters are not present in the URL
  Given the system has received a request without any marketing URL parameters
  When the Marketing Startup Controller processes the request
  Then no marketing-related data should be stored in the session

Scenario: Tracking parameter is processed when campaign name and click ID are also provided
  Given the system has received a request with tracking, campaign, and click parameters "tracking_id=123&campaign_name=test_campaign&click=789"
  When the Marketing Startup Controller processes the request
  Then the session should store the tracking ID as "123"
  And the session should store the campaign name as "test_campaign"
  And the session should store the click ID as "789"

Scenario: Affiliate ID is processed when campaign name and click ID are also provided
  Given the system has received a request with affiliate, campaign, and click parameters "af=456&campaign_name=test_campaign&click=789"
  When the Marketing Startup Controller processes the request
  Then the session should store the affiliate ID as "456"
  And the session should store the campaign name as "test_campaign"
  And the session should store the click ID as "789"

Scenario: URL parameters are case-sensitive and correctly processed
  Given the system has received a request with uppercase URL parameters "TRACKING_ID=123&AF=456&CAMPAIGN_NAME=test_campaign&CLICK=789"
  When the Marketing Startup Controller processes the request
  Then no marketing-related data should be stored in the session

Scenario: Special characters in campaign name are handled correctly
  Given the system has received a request with a special character in the campaign name "campaign_name=test-campaign_with+special!characters"
  When the Marketing Startup Controller processes the request
  Then the session should store the campaign name as "test-campaign_with+special!characters"

Scenario: Empty marketing parameters are handled correctly
  Given the system has received a request with empty marketing URL parameters "tracking_id=&af=&campaign_name=&click="
  When the Marketing Startup Controller processes the request
  Then no marketing-related data should be stored in the session

Scenario: Invalid characters in tracking ID do not store invalid data
  Given the system has received a request with an invalid tracking ID parameter "tracking_id=abc123"
  When the Marketing Startup Controller processes the request
  Then no tracking ID should be stored in the session

Scenario: Affiliate ID is processed when it contains only numbers
  Given the system has received a request with a numeric affiliate ID parameter "af=456"
  When the Marketing Startup Controller processes the request
  Then the session should store the affiliate ID as "456"

Scenario: Click ID is processed when it contains only numbers
  Given the system has received a request with a numeric click ID parameter "click=789"
  When the Marketing Startup Controller processes the request
  Then the session should store the click ID as "789"
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/marketing.php
# ==========================================

```gherkin
Feature: Marketing Tracking Functionality

  Scenario: No tracking parameter provided in GET or cookie
    Given there is no 'tracking' parameter in the request's GET parameters
    And there is no 'tracking' cookie set in the request
    When the Marketing controller index method is executed
    Then no marketing report should be added
    And no affiliate report should be added
    And the session data for 'tracking' should not be set
    And no new tracking cookie should be set

  Scenario: Tracking parameter provided only in GET
    Given a 'tracking' parameter with value 'ABC123' is present in the request's GET parameters
    And there is no 'tracking' cookie set in the request
    And marketing code 'ABC123' corresponds to a valid marketing record
    And affiliate tracking 'ABC123' does not correspond to any affiliate record
    When the Marketing controller index method is executed
    Then a marketing report should be added for marketing_id of the 'ABC123' marketing record with the current IP address
    And no affiliate report should be added
    And the session data for 'tracking' should be set to 'ABC123'
    And a new tracking cookie should be set with value 'ABC123'

  Scenario: Tracking parameter provided only in cookie
    Given there is no 'tracking' parameter in the request's GET parameters
    And a 'tracking' cookie with value 'XYZ789' is set in the request
    And marketing code 'XYZ789' corresponds to a valid marketing record
    And affiliate tracking 'XYZ789' does not correspond to any affiliate record
    When the Marketing controller index method is executed
    Then a marketing report should be added for marketing_id of the 'XYZ789' marketing record with the current IP address
    And no affiliate report should be added
    And the session data for 'tracking' should be set to 'XYZ789'
    And no new tracking cookie should be set

  Scenario: Tracking parameter provided in both GET and cookie, priority given to GET
    Given a 'tracking' parameter with value 'PQR456' is present in the request's GET parameters
    And a 'tracking' cookie with value 'LMN098' is set in the request
    And marketing code 'PQR456' corresponds to a valid marketing record
    And affiliate tracking 'PQR456' does not correspond to any affiliate record
    When the Marketing controller index method is executed
    Then a marketing report should be added for marketing_id of the 'PQR456' marketing record with the current IP address
    And no affiliate report should be added
    And the session data for 'tracking' should be set to 'PQR456'
    And a new tracking cookie should be set with value 'PQR456'

  Scenario: Affiliate tracking provided and affiliate status is active
    Given there is no 'tracking' parameter in the request's GET parameters
    And a 'tracking' cookie with value 'AFF123' is set in the request
    And marketing code 'AFF123' does not correspond to any marketing record
    And affiliate tracking 'AFF123' corresponds to an active affiliate record
    When the Marketing controller index method is executed
    Then no marketing report should be added
    And an affiliate report should be added for customer_id of the 'AFF123' affiliate record with the current IP address
    And the session data for 'tracking' should be set to 'AFF123'
    And a new tracking cookie should be set with value 'AFF123'

  Scenario: Affiliate tracking provided but affiliate status is inactive
    Given there is no 'tracking' parameter in the request's GET parameters
    And a 'tracking' cookie with value 'INA456' is set in the request
    And marketing code 'INA456' does not correspond to any marketing record
    And affiliate tracking 'INA456' corresponds to an inactive affiliate record
    When the Marketing controller index method is executed
    Then no marketing report should be added
    And no affiliate report should be added
    And the session data for 'tracking' should not be set
    And no new tracking cookie should be set

  Scenario: Both marketing and affiliate tracking provided, both active
    Given there is no 'tracking' parameter in the request's GET parameters
    And a 'tracking' cookie with value 'COMB123' is set in the request
    And marketing code 'COMB123' corresponds to a valid marketing record
    And affiliate tracking 'COMB123' corresponds to an active affiliate record
    When the Marketing controller index method is executed
    Then a marketing report should be added for marketing_id of the 'COMB123' marketing record with the current IP address
    And an affiliate report should be added for customer_id of the 'COMB123' affiliate record with the current IP address
    And the session data for 'tracking' should be set to 'COMB123'
    And a new tracking cookie should be set with value 'COMB123'

  Scenario: Affiliate status is disabled in configuration
    Given there is no 'tracking' parameter in the request's GET parameters
    And a 'tracking' cookie with value 'AFF789' is set in the request
    And marketing code 'AFF789' does not correspond to any marketing record
    And affiliate tracking 'AFF789' corresponds to an active affiliate record
    And affiliate status is disabled in configuration
    When the Marketing controller index method is executed
    Then no marketing report should be added
    And no affiliate report should be added
    And the session data for 'tracking' should not be set
    And no new tracking cookie should be set

  Scenario: Tracking parameter provided and session expire is configured
    Given there is no 'tracking' parameter in the request's GET parameters
    And a 'tracking' cookie with value 'EXP123' is set in the request
    And marketing code 'EXP123' corresponds to a valid marketing record
    And affiliate tracking 'EXP123' does not correspond to any affiliate record
    And session expire is configured to 3600 seconds
    When the Marketing controller index method is executed
    Then a marketing report should be added for marketing_id of the 'EXP123' marketing record with the current IP address
    And no affiliate report should be added
    And the session data for 'tracking' should be set to 'EXP123'
    And a new tracking cookie should be set with value 'EXP123' and expires in 3600 seconds

  Scenario: Tracking parameter provided and HTTPS is enabled
    Given there is no 'tracking' parameter in the request's GET parameters
    And a 'tracking' cookie with value 'SEC123' is set in the request
    And marketing code 'SEC123' corresponds to a valid marketing record
    And affiliate tracking 'SEC123' does not correspond to any affiliate record
    And HTTPS is enabled in request server
    When the Marketing controller index method is executed
    Then a marketing report should be added for marketing_id of the 'SEC123' marketing record with the current IP address
    And no affiliate report should be added
    And the session data for 'tracking' should be set to 'SEC123'
    And a new secure tracking cookie should be set with value 'SEC123'

  Scenario: Tracking parameter provided and SameSite policy is configured
    Given there is no 'tracking' parameter in the request's GET parameters
    And a 'tracking' cookie with value 'SS123' is set in the request
    And marketing code 'SS123' corresponds to a valid marketing record
    And affiliate tracking 'SS123' does not correspond to any affiliate record
    And SameSite policy is configured as 'Strict'
    When the Marketing controller index method is executed
    Then a marketing report should be added for marketing_id of the 'SS123' marketing record with the current IP address
    And no affiliate report should be added
    And the session data for 'tracking' should be set to 'SS123'
    And a new tracking cookie should be set with value 'SS123' and SameSite policy as 'Strict'
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/currency.php
# ==========================================

```gherkin
Feature: Currency Management in OpenCart Startup

  Background:
    Given I am logged into the Opencart admin panel
    And I have navigated to the currency settings page

  Scenario: Verify that the default currency is set correctly on application startup
    When the system starts up
    Then the default currency should be set to "USD"

  Scenario: Update the currency and verify it reflects on frontend
    Given the current default currency is "USD"
    When I change the default currency to "EUR" in the admin panel
    And I save the changes
    Then the default currency on the frontend should be updated to "EUR"

  Scenario: Verify currency conversion rates are loaded correctly
    When the system starts up
    Then the currency conversion rates for all enabled currencies should be loaded from the database

  Scenario: Enable a new currency and verify it is available in the dropdown
    Given the currency "GBP" is currently disabled
    When I enable the "GBP" currency in the admin panel
    And I save the changes
    Then the "GBP" currency option should be available in the frontend currency selection dropdown

  Scenario: Disable a currency and verify it is no longer available in the dropdown
    Given the currency "CAD" is currently enabled
    When I disable the "CAD" currency in the admin panel
    And I save the changes
    Then the "CAD" currency option should no longer be available in the frontend currency selection dropdown

  Scenario: Verify that updating a currency's conversion rate affects its display on the frontend
    Given the current conversion rate for "EUR" is 1.20
    When I update the conversion rate for "EUR" to 1.30 in the admin panel
    And I save the changes
    Then the prices displayed in "EUR" on the frontend should reflect the new conversion rate of 1.30

  Scenario: Verify that the currency dropdown reflects the order specified in the admin settings
    Given the order of currencies in the admin panel is set to "USD", "EUR", "GBP"
    When the system starts up
    Then the currency selection dropdown on the frontend should display the currencies in the order: "USD", "EUR", "GBP"

  Scenario: Verify that changing the default currency triggers a session update
    Given the current default currency is "USD"
    When I change the default currency to "EUR" in the admin panel
    And I save the changes
    Then the user's session should be updated with the new default currency "EUR"

  Scenario: Verify that deleting a currency removes it from the frontend selection options
    Given the currency "JPY" is currently enabled
    When I delete the "JPY" currency in the admin panel
    And I save the changes
    Then the "JPY" currency option should no longer be available in the frontend currency selection dropdown

  Scenario: Verify that an error message is displayed when attempting to disable all currencies
    Given only one currency "USD" is enabled
    When I attempt to disable the "USD" currency in the admin panel
    Then an error message should be displayed stating that at least one currency must be enabled

  Scenario: Verify that adding a new currency updates the frontend selection options
    Given no new currencies have been added recently
    When I add a new currency "AUD" with code "AUD", symbol "$", and conversion rate of 1.50 in the admin panel
    And I save the changes
    Then the "AUD" currency option should be available in the frontend currency selection dropdown

  Scenario: Verify that updating a currency's symbol affects its display on the frontend
    Given the current symbol for "EUR" is "€"
    When I update the symbol for "EUR" to "Euro" in the admin panel
    And I save the changes
    Then the symbol displayed next to prices in "EUR" on the frontend should be updated to "Euro"

  Scenario: Verify that updating a currency's title affects its display in the dropdown
    Given the current title for "GBP" is "British Pound"
    When I update the title for "GBP" to "Pound Sterling" in the admin panel
    And I save the changes
    Then the option for "GBP" in the frontend currency selection dropdown should be updated to display "Pound Sterling"

  Scenario: Verify that selecting a different currency updates prices on the frontend
    Given the current default currency is "USD"
    When I select "EUR" from the currency selection dropdown on the frontend
    Then all displayed prices should be converted and shown in EUR

  Scenario: Verify that adding a new currency with an invalid conversion rate displays an error message
    Given no new currencies have been added recently
    When I attempt to add a new currency "ZAR" with code "ZAR", symbol "R", and invalid conversion rate of -1.00 in the admin panel
    And I save the changes
    Then an error message should be displayed stating that the conversion rate must be positive

  Scenario: Verify that updating a currency's decimal place value affects its display on the frontend
    Given the current decimal places for "USD" is 2
    When I update the decimal places for "USD" to 4 in the admin panel
    And I save the changes
    Then prices displayed in "USD" on the frontend should use 4 decimal places

  Scenario: Verify that updating a currency's value affects its display on the frontend when switching currencies
    Given the current conversion rate for "EUR" is 1.20 and decimal places is 2
    When I update the conversion rate for "EUR" to 1.35 in the admin panel and decimal places to 4
    And I save the changes
    Then prices displayed in "EUR" on the frontend should use 4 decimal places and reflect the new conversion rate of 1.35

```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/currency.php
# ==========================================

```gherkin
Feature: Currency Management in OpenCart

  Scenario: User has a currency set in session data
    Given the user's session contains a currency code "USD"
    When the currency index method is executed
    Then the currency code should be set to "USD" from session data
    And no changes should be made to the currency cookie

  Scenario: User does not have a currency set in session but has one in cookies
    Given the user's session does not contain a currency code
    And the user's cookies contain a valid currency code "EUR"
    When the currency index method is executed
    Then the currency code should be set to "EUR" from cookies
    And the currency cookie should remain unchanged

  Scenario: User has an invalid currency in session and a valid one in cookies
    Given the user's session contains an invalid currency code "XYZ"
    And the user's cookies contain a valid currency code "GBP"
    When the currency index method is executed
    Then the currency code should be set to "GBP" from cookies
    And the currency cookie should be updated to "GBP"

  Scenario: User has neither session nor cookie currency, and default currency is configured
    Given the user's session does not contain a currency code
    And the user's cookies do not contain a currency code
    And the configuration currency is set to "CAD"
    When the currency index method is executed
    Then the currency code should be set to "CAD" from configuration
    And the currency cookie should be set to "CAD"

  Scenario: Currency in session matches the one in cookies and both are valid
    Given the user's session contains a valid currency code "JPY"
    And the user's cookies contain the same currency code "JPY"
    When the currency index method is executed
    Then the currency code should be set to "JPY" from session data
    And no changes should be made to the currency cookie

  Scenario: Currency in session does not match the one in cookies, but both are valid
    Given the user's session contains a valid currency code "CHF"
    And the user's cookies contain a different valid currency code "SEK"
    When the currency index method is executed
    Then the currency code should be set to "CHF" from session data
    And the currency cookie should be updated to "CHF"

  Scenario: Currency in session and configuration match, but does not match the one in cookies
    Given the user's session contains a valid currency code "AUD"
    And the user's cookies contain a different valid currency code "NZD"
    And the configuration currency is set to "AUD"
    When the currency index method is executed
    Then the currency code should be set to "AUD" from session data
    And the currency cookie should be updated to "AUD"

  Scenario: Currency in cookies and configuration match, but does not match the one in session
    Given the user's session contains a valid currency code "PLN"
    And the user's cookies contain a different valid currency code "HUF"
    And the configuration currency is set to "HUF"
    When the currency index method is executed
    Then the currency code should be set to "HUF" from cookies
    And the currency cookie should remain unchanged

  Scenario: Currency in session, cookies, and configuration do not match, all are valid
    Given the user's session contains a valid currency code "TRY"
    And the user's cookies contain a different valid currency code "ILS"
    And the configuration currency is set to "EGP"
    When the currency index method is executed
    Then the currency code should be set to "TRY" from session data
    And the currency cookie should be updated to "TRY"

  Scenario: User has an invalid currency in all three: session, cookies, and configuration
    Given the user's session contains an invalid currency code "XYZ"
    And the user's cookies contain an invalid currency code "ABC"
    And the configuration currency is set to "DEF"
    When the currency index method is executed
    Then the currency code should be set to a default valid currency from configuration or fallback
    And the currency cookie should be set to the same default valid currency

  Scenario: Currency in session and cookies are invalid, but configuration is valid
    Given the user's session contains an invalid currency code "XYZ"
    And the user's cookies contain an invalid currency code "ABC"
    And the configuration currency is set to "ZAR"
    When the currency index method is executed
    Then the currency code should be set to "ZAR" from configuration
    And the currency cookie should be set to "ZAR"

  Scenario: Currency in session and cookies are valid, but configuration is invalid
    Given the user's session contains a valid currency code "CNY"
    And the user's cookies contain the same valid currency code "CNY"
    And the configuration currency is set to "XYZ"
    When the currency index method is executed
    Then the currency code should be set to "CNY" from session data
    And no changes should be made to the currency cookie

  Scenario: Currency in cookies and configuration are valid, but session is invalid
    Given the user's session contains an invalid currency code "XYZ"
    And the user's cookies contain a valid currency code "INR"
    And the configuration currency is set to "INR"
    When the currency index method is executed
    Then the currency code should be set to "INR" from cookies
    And no changes should be made to the currency cookie

  Scenario: Currency in session and configuration are valid, but cookies are invalid
    Given the user's session contains a valid currency code "KRW"
    And the user's cookies contain an invalid currency code "XYZ"
    And the configuration currency is set to "KRW"
    When the currency index method is executed
    Then the currency code should be set to "KRW" from session data
    And the currency cookie should be updated to "KRW"

  Scenario: Currency in session and cookies are invalid, but configuration contains a valid default
    Given the user's session contains an invalid currency code "XYZ"
    And the user's cookies contain an invalid currency code "ABC"
    And the configuration currency is set to "THB"
    When the currency index method is executed
    Then the currency code should be set to "THB" from configuration
    And the currency cookie should be set to "THB"

  Scenario: Currency in session, cookies, and configuration are invalid
    Given the user's session contains an invalid currency code "XYZ"
    And the user's cookies contain an invalid currency code "ABC"
    And the configuration currency is set to "DEF"
    When the currency index method is executed
    Then the currency code should be set to a default valid currency from available currencies or fallback
    And the currency cookie should be set to the same default valid currency

  Scenario: Currency in session and cookies are valid, but configuration is empty
    Given the user's session contains a valid currency code "MYR"
    And the user's cookies contain the same valid currency code "MYR"
    And the configuration currency is not set
    When the currency index method is executed
    Then the currency code should be set to "MYR" from session data
    And no changes should be made to the currency cookie

  Scenario: Currency in cookies and configuration are valid, but session is empty
    Given the user's session does not contain a currency code
    And the user's cookies contain a valid currency code "PHP"
    And the configuration currency is set to "PHP"
    When the currency index method is executed
    Then the currency code should be set to "PHP" from cookies
    And no changes should be made to the currency cookie

  Scenario: Currency in session and configuration are valid, but cookies are empty
    Given the user's session contains a valid currency code "SGD"
    And the user's cookies do not contain a currency code
    And the configuration currency is set to "SGD"
    When the currency index method is executed
    Then the currency code should be set to "SGD" from session data
    And the currency cookie should be set to "SGD"

  Scenario: Currency in all three are empty, and no default is configured
    Given the user's session does not contain a currency code
    And the user's cookies do not contain a currency code
    And the configuration currency is not set
    When the currency index method is executed
    Then the currency code should be set to a default valid currency from available currencies or fallback
    And the currency cookie should be set to the same default valid currency
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/language.php
# ==========================================

```gherkin
Feature: Language Management at Startup

  Background:
    Given I am using OpenCart version X.X.X
    And the file "opencart/upload/catalog/controller/startup/language.php" has been updated to manage language settings at startup

  Scenario: Default Language Setting is Loaded
    When the application starts up without any specified language
    Then the default language should be loaded as configured in the settings

  Scenario: Specified Language is Loaded from URL Parameter
    Given there is a supported language "en-gb"
    And the URL parameter "?language=en-gb" is provided
    When the application starts up with the URL parameter
    Then the language "en-gb" should be loaded instead of the default

  Scenario: Specified Language is Loaded from Session Data
    Given there is a supported language "fr-fr"
    And the session data contains "language=fr-fr"
    When the application starts up and no URL parameter is provided
    Then the language "fr-fr" should be loaded based on the session data

  Scenario: Unsupported Language Code in URL Parameter
    Given an unsupported language code "xx-yy" is provided as a URL parameter "?language=xx-yy"
    When the application starts up with this unsupported language code
    Then the default language should be loaded instead of "xx-yy"

  Scenario: Invalid Session Data for Language
    Given the session data contains an invalid language code "invalid-code"
    When the application starts up and no URL parameter is provided
    Then the default language should be loaded instead of "invalid-code"

  Scenario: Language Code Case Insensitivity
    Given there is a supported language "de-de"
    And the URL parameter "?language=DE-DE" with uppercase letters is provided
    When the application starts up with this case-insensitive language code
    Then the language "de-de" should be loaded correctly

  Scenario: Language Code Normalization
    Given there is a supported language "es-es"
    And the URL parameter "?language=eS-Es" with mixed case letters is provided
    When the application starts up with this non-normalized language code
    Then the language "es-es" should be loaded correctly

  Scenario: Language Code Accepts Only Valid Characters
    Given an invalid language code "!@#$" containing special characters is provided as a URL parameter "?language=!@#$"
    When the application starts up with this invalid language code
    Then the default language should be loaded instead of "!@#$"

  Scenario: Language Setting Updates Session Data Correctly
    Given there is a supported language "it-it"
    And the URL parameter "?language=it-it" is provided
    When the application starts up with the URL parameter
    Then the session data for language should be updated to "it-it"

  Scenario: Language Code Handling on Empty URL Parameter
    Given an empty language code "" is provided as a URL parameter "?language="
    When the application starts up with this empty language code
    Then the default language should be loaded instead of being empty

  Scenario: Language Setting Preserves Previously Set Cookie
    Given there is a supported language "pt-br"
    And a cookie named "OC_LANGUAGE" with value "pt-br" exists
    When the application starts up without any URL parameter or session data for language
    Then the language "pt-br" should be loaded based on the cookie

  Scenario: Language Setting Updates Cookie Correctly
    Given there is a supported language "nl-nl"
    And the URL parameter "?language=nl-nl" is provided
    When the application starts up with the URL parameter
    Then a cookie named "OC_LANGUAGE" should be set to "nl-nl"

  Scenario: Language Setting Preserves Cookie Over Session Data if Both Exist
    Given there is a supported language "sv-se"
    And a session data containing "language=fr-fr"
    And a cookie named "OC_LANGUAGE" with value "sv-se" exists
    When the application starts up without any URL parameter
    Then the language "sv-se" should be loaded based on the cookie rather than the session data

  Scenario: Language Setting Preserves Cookie Over Default if Both Exist
    Given there is a supported language "da-dk"
    And the default language configured in settings is "es-es"
    And a cookie named "OC_LANGUAGE" with value "da-dk" exists
    When the application starts up without any URL parameter or session data for language
    Then the language "da-dk" should be loaded based on the cookie rather than the default language

  Scenario: Language Setting Preserves Session Data Over Default if Both Exist
    Given there is a supported language "fi-fi"
    And the default language configured in settings is "es-es"
    And the session data contains "language=fi-fi"
    When the application starts up without any URL parameter or cookie for language
    Then the language "fi-fi" should be loaded based on the session data rather than the default language

  Scenario: Language Setting Loads Correctly After Changing Default Language in Settings
    Given the default language configured in settings is changed to "ru-ru"
    When the application starts up without any URL parameter, session data, or cookie for language
    Then the language "ru-ru" should be loaded as the new default

  Scenario: Language Setting Handles Multiple Supported Languages Correctly
    Given there are multiple supported languages "es-es", "fr-fr", and "de-de"
    And the URL parameter "?language=fr-fr" is provided
    When the application starts up with this URL parameter
    Then the language "fr-fr" should be loaded from the supported list

  Scenario: Language Setting Handles Multiple Supported Languages in Session Data Correctly
    Given there are multiple supported languages "es-es", "fr-fr", and "de-de"
    And the session data contains "language=de-de"
    When the application starts up without any URL parameter or cookie for language
    Then the language "de-de" should be loaded from the supported list based on the session data

  Scenario: Language Setting Handles Multiple Supported Languages in Cookie Correctly
    Given there are multiple supported languages "es-es", "fr-fr", and "de-de"
    And a cookie named "OC_LANGUAGE" with value "es-es" exists
    When the application starts up without any URL parameter or session data for language
    Then the language "es-es" should be loaded from the supported list based on the cookie

  Scenario: Language Setting Updates Language Cache Correctly
    Given there is a supported language "no-no"
    And the URL parameter "?language=no-no" is provided
    When the application starts up with the URL parameter
    Then the language cache should be updated to reflect the new language setting "no-no"

  Scenario: Language Setting Restores Default Language After Clearing Session and Cookie
    Given the session data contains a supported language "it-it"
    And a cookie named "OC_LANGUAGE" with value "it-it" exists
    When the application starts up after clearing both session data and cookie for language
    Then the default language should be loaded as there is no active language setting

  Scenario: Language Setting Preserves URL Parameter Over Cookie and Session Data
    Given there is a supported language "el-gr"
    And the session data contains "language=fr-fr"
    And a cookie named "OC_LANGUAGE" with value "de-de" exists
    And the URL parameter "?language=el-gr" is provided
    When the application starts up with this URL parameter
    Then the language "el-gr" should be loaded based on the URL parameter rather than session data or cookie

  Scenario: Language Setting Preserves URL Parameter Over Cookie and Default
    Given the default language configured in settings is "es-es"
    And a cookie named "OC_LANGUAGE" with value "de-de" exists
    And the URL parameter "?language=el-gr" is provided
    When the application starts up with this URL parameter
    Then the language "el-gr" should be loaded based on the URL parameter rather than default or cookie

  Scenario: Language Setting Preserves URL Parameter Over Session Data and Default
    Given the default language configured in settings is "es-es"
    And the session data contains "language=fr-fr"
    And the URL parameter "?language=el-gr" is provided
    When the application starts up with this URL parameter
    Then the language "el-gr" should be loaded based on the URL parameter rather than default or session data

  Scenario: Language Setting Preserves Cookie Over Default After Clearing Session Data
    Given the default language configured in settings is "es-es"
    And a cookie named "OC_LANGUAGE" with value "de-de" exists
    When the application starts up after clearing the session data for language
    Then the language "de-de" should be loaded based on the cookie rather than default

  Scenario: Language Setting Preserves Session Data Over Default After Clearing Cookie
    Given the default language configured in settings is "es-es"
    And the session data contains "language=fr-fr"
    When the application starts up after clearing the cookie for language
    Then the language "fr-fr" should be loaded based on the session data rather than default

  Scenario: Language Setting Loads Correctly After Changing Supported Languages List
    Given there is a supported language "tr-tr" added to the list of supported languages
    And the URL parameter "?language=tr-tr" is provided
    When the application starts up with this URL parameter after updating the supported languages list
    Then the language "tr-tr" should be loaded from the updated supported list

  Scenario: Language Setting Handles Unsupported Languages Correctly After Removing from Supported List
    Given there was a supported language "ja-jp"
    And "ja-jp" is removed from the list of supported languages
    And the URL parameter "?language=ja-jp" is provided
    When the application starts up with this URL parameter after updating the supported languages list
    Then the default language should be loaded instead of "ja-jp"

  Scenario: Language Setting Preserves Cookie Over Session Data and Default After Changing Supported Languages List
    Given there was a supported language "ko-kr"
    And "ko-kr" is removed from the list of supported languages
    And a cookie named "OC_LANGUAGE" with value "ko-kr" exists
    And the session data contains "language=fr-fr"
    When the application starts up after updating the supported languages list
    Then the default language should be loaded as "ko-kr" is no longer supported

  Scenario: Language Setting Preserves URL Parameter Over Cookie and Session Data After Changing Supported Languages List
    Given there was a supported language "zh-cn"
    And "zh-cn" is removed from the list of supported languages
    And a cookie named "OC_LANGUAGE" with value "zh-cn" exists
    And the session data contains "language=fr-fr"
    And the URL parameter "?language=en-gb" is provided
    When the application starts up with this URL parameter after updating the supported languages list
    Then the language "en-gb" should be loaded based on the URL parameter rather than default, cookie or session data

  Scenario: Language Setting Loads Correctly After Changing Default Language and Supported Languages List
    Given the default language configured in settings is changed to "pl-pl"
    And there was a supported language "ru-ru" that is removed from the list of supported languages
    And the URL parameter "?language=pl-pl" is provided
    When the application starts up with this URL parameter after updating both default language and supported languages list
    Then the language "pl-pl" should be loaded based on the new default setting rather than the removed supported language

  Scenario: Language Setting Preserves Session Data Over Cookie After Changing Supported Languages List
    Given there was a supported language "hu-hu"
    And "hu-hu" is removed from the list of supported languages
    And the session data contains "language=it-it"
    And a cookie named "OC_LANGUAGE" with value "hu-hu" exists
    When the application starts up after updating the supported languages list
    Then the language "it-it" should be loaded based on the session data rather than default or invalid cookie

  Scenario: Language Setting Preserves Cookie Over Default After Changing Supported Languages List
    Given there was a supported language "cs-cz"
    And "cs-cz" is removed from the list of supported languages
    And a cookie named "OC_LANGUAGE" with value "cs-cz" exists
    When the application starts up after updating the supported languages list
    Then the default language should be loaded as "cs-cz" is no longer supported

  Scenario: Language Setting Handles Multiple URL Parameters for Language Correctly
    Given multiple URL parameters "?language=es-es&language=fr-fr" are provided
    When the application starts up with these URL parameters
    Then the last specified language "fr-fr" should be loaded based on the order of URL parameters

  Scenario: Language Setting Handles Multiple URL Parameters for Language Correctly Even if Invalid
    Given multiple URL parameters "?language=en-gb&language=invalid-language-code&language=de-de" are provided
    When the application starts up with these URL parameters
    Then the last specified valid language "de-de" should be loaded based on the order of URL parameters, ignoring invalid entries

  Scenario: Language Setting Handles Multiple URL Parameters for Language Correctly Even if Empty
    Given multiple URL parameters "?language=en-gb&language=&language=fr-fr" are provided
    When the application starts up with these URL parameters
    Then the last specified valid language "fr-fr" should be loaded based on the order of URL parameters, ignoring empty entries

  Scenario: Language Setting Updates Cache Correctly After Changing Supported Languages List and Default Language
    Given there was a supported language "zh-tw"
    And "zh-tw" is removed from the list of supported languages
    And the default language configured in settings is changed to "pt-pt"
    When the application starts up after updating both default language and supported languages list
    Then the language cache should be updated to reflect the new default setting "pt-pt"

  Scenario: Language Setting Updates Cache Correctly After Changing Supported Languages List
    Given there was a supported language "it-it"
    And "it-it" is removed from the list of supported languages
    When the application starts up after updating the supported languages list
    Then the language cache should be updated to reflect the removal of "it-it"

  Scenario: Language Setting Updates Cache Correctly After Changing Default Language
    Given the default language configured in settings is changed to "nl-nl"
    When the application starts up after updating the default language
    Then the language cache should be updated to reflect the new default setting "nl-nl"
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/language.php
# ==========================================

```gherkin
Feature: Language Management in OpenCart

  Scenario: Setting language from request parameter
    Given the system has languages "en-gb", "fr-fr"
    And the request contains query parameter "language=en-gb"
    When the Language controller processes the request
    Then the config should be set with language_id of "1" and code "en-gb"

  Scenario: Setting language from SEO URL path
    Given the system has languages "en-gb", "fr-fr"
    And the request contains "_route_" parameter starting with "fr-fr/some-product"
    When the Language controller processes the request
    Then the config should be set with language_id of "2" and code "fr-fr"

  Scenario: Using default catalog language when no language is specified in request or SEO URL
    Given the system has languages "en-gb", "fr-fr"
    And the configuration "config_language_catalog" is set to "fr-fr"
    When the Language controller processes the request without any language parameter
    Then the config should be set with language_id of "2" and code "fr-fr"

  Scenario: Adding language path for extension languages
    Given the system has a language "en-gb" with extension "my_extension"
    And the configuration "config_language_catalog" is set to "en-gb"
    When the Language controller processes the request
    Then the language directory should be added as "extension/my_extension/catalog/language/"

  Scenario: Loading default language file
    Given the system has languages "en-gb", "fr-fr"
    And the configuration "config_language_catalog" is set to "en-gb"
    When the Language controller processes the request
    Then the default language file should be loaded

  Scenario: Overriding language defaults in after method with explicit code
    Given the system has languages "en-gb", "fr-fr"
    And the configuration "config_language" is set to "en-gb"
    When the Language controller calls the after method with route "catalog/common/header" and code "fr-fr"
    Then the language file for route "catalog/common/header" in French should be loaded

  Scenario: Overriding language defaults in after method without explicit code
    Given the system has languages "en-gb", "fr-fr"
    And the configuration "config_language" is set to "en-gb"
    When the Language controller calls the after method with route "catalog/common/header" and no code provided
    Then the language file for route "catalog/common/header" in English should be loaded

  Scenario: Loading extension specific language file in after method
    Given the system has a language "en-gb" with extension "my_extension"
    And the configuration "config_language" is set to "en-gb"
    When the Language controller calls the after method with route "extension/my_extension/some-feature"
    Then the language file for route "extension/my_extension/some-feature" should be loaded

  Scenario: Handling non-existent language code in request
    Given the system has languages "en-gb", "fr-fr"
    And the request contains query parameter "language=es-es"
    When the Language controller processes the request
    Then the config should fall back to default catalog language and set language_id of "1" and code "en-gb"

  Scenario: Handling non-existent language code in SEO URL path
    Given the system has languages "en-gb", "fr-fr"
    And the request contains "_route_" parameter starting with "es-es/some-product"
    When the Language controller processes the request
    Then the config should fall back to default catalog language and set language_id of "1" and code "en-gb"
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/startup.php
# ==========================================

```gherkin
Feature: Startup Controller Functionality Testing
  As a QA Architect,
  I want to ensure that the startup controller functions correctly,
  So that the application initializes properly without issues.

Scenario: The startup controller sets the session language if not already set
  Given the user has just accessed the site for the first time
  And no language is set in the session
  When the startup controller processes the request
  Then the session should have a default language code set

Scenario: The startup controller initializes the cart if not already initialized
  Given the user has just accessed the site for the first time
  And no shopping cart data exists in the session
  When the startup controller processes the request
  Then the session should contain an initialized cart object

Scenario: The startup controller sets the currency based on user's browser settings if not already set
  Given the user has just accessed the site for the first time
  And no currency is set in the session
  And the user's browser accepts USD as a preferred language
  When the startup controller processes the request
  Then the session should have 'USD' set as the default currency

Scenario: The startup controller sets the customer data if the customer is logged in
  Given the user has previously registered and logged into their account
  And the login credentials are valid
  When the startup controller processes the request
  Then the session should contain the customer's details including customer_id, email, and name

Scenario: The startup controller checks for updates and sets a flag if an update is available
  Given the site has not checked for updates recently
  And there is a new version of the application available
  When the startup controller processes the request
  Then the session should contain a flag indicating that an update is available

Scenario: The startup controller handles the SEO URLs correctly
  Given the site uses SEO-friendly URLs
  And a product page URL has been requested in the format '/product-name'
  When the startup controller processes the request
  Then the correct product ID should be extracted and used to fetch product details

Scenario: The startup controller initializes the database connection if not already established
  Given the user has just accessed the site for the first time
  And no database connection is currently active
  When the startup controller processes the request
  Then a new database connection should be established successfully

Scenario: The startup controller sets the template engine configuration
  Given the user has just accessed the site for the first time
  When the startup controller processes the request
  Then the template engine should be properly configured with necessary parameters such as theme directory and cache settings

Scenario: The startup controller checks for maintenance mode and redirects if enabled
  Given the site is in maintenance mode
  And the user has accessed a page other than the maintenance notice page
  When the startup controller processes the request
  Then the user should be redirected to the maintenance notice page

Scenario: The startup controller sets up error handling mechanisms
  Given the user has just accessed the site for the first time
  When the startup controller processes the request
  Then appropriate error handling mechanisms should be set up including logging and display settings
```



# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/startup.php
# ==========================================

```gherkin
Feature: Startup Controller Functionality
  As an OpenCart system user,
  I want to ensure that the startup.php file correctly loads and executes controller actions based on predefined settings,
  So that critical functionalities are initialized properly at runtime.

  Scenario Outline: Load Catalog Controllers Based On Setting Actions
    Given there is a setting action with value "<action>"
    When the Startup index method is executed
    Then the controller "<expected_controller>" should be loaded

    Examples:
      | action               | expected_controller |
      | catalog/common/header  | common/header       |
      | catalog/extension/module/language_switcher | extension/module/language_switcher |

  Scenario: No Catalog Controllers Loaded When No Settings Are Present
    Given there are no setting actions configured
    When the Startup index method is executed
    Then no controllers should be loaded

  Scenario: No Catalog Controllers Loaded For Non-Catalog Actions
    Given there is a setting action with value "admin/dashboard"
    When the Startup index method is executed
    Then no controllers should be loaded

  Scenario: Multiple Catalog Controllers Are Loaded Correctly
    Given there are multiple setting actions configured:
      | action               |
      | catalog/common/header  |
      | catalog/extension/module/language_switcher |
    When the Startup index method is executed
    Then the controller "common/header" should be loaded
    And the controller "extension/module/language_switcher" should be loaded

  Scenario: Catalog Controllers Are Loaded In The Order Specified By Settings
    Given there are multiple setting actions configured in this order:
      | action               |
      | catalog/common/footer  |
      | catalog/common/header  |
    When the Startup index method is executed
    Then the controller "common/footer" should be loaded before "common/header"

  Scenario: Setting Actions With Leading Or Trailing Spaces Are Trimmed Correctly
    Given there is a setting action with value "   catalog/common/header   "
    When the Startup index method is executed
    Then the controller "common/header" should be loaded

  Scenario: Setting Actions With Incorrect Case Do Not Load Controllers
    Given there is a setting action with value "Catalog/common/Header"
    When the Startup index method is executed
    Then no controllers should be loaded
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/api.php
# ==========================================

```gherkin
Feature: API Startup Controller Functionality
  As an API user,
  I want the startup/api.php to initialize necessary configurations and security checks,
  So that my API requests are processed correctly and securely.

  Background:
    Given the Opencart system is up and running
    And the "opencart/upload/catalog/controller/startup/api.php" file has been updated

  Scenario: Initialize Session for API Requests
    When an API request is made to the endpoint
    Then a new session should be created specifically for API requests
    And the session data should be stored in a secure manner

  Scenario: Load Language Files for API Responses
    When an API request is processed
    Then the necessary language files should be loaded
    And the language variables should be available for use in responses

  Scenario: Check API Access Permissions
    Given a user is attempting to access a protected API endpoint
    When the request reaches the startup/api.php controller
    Then the user's permissions should be checked
    And if the user does not have permission, an appropriate error response should be returned with HTTP status code 403

  Scenario: Validate Input Data for Security and Integrity
    Given a malicious API request is made with potentially harmful data
    When the request is processed by startup/api.php
    Then the input data should be validated to prevent security vulnerabilities
    And if validation fails, an error response should be returned with HTTP status code 400

  Scenario: Log API Requests for Monitoring and Debugging
    Given an API request is made to any endpoint
    When the request is processed by startup/api.php
    Then the request details should be logged in the system logs
    And the log entry should include timestamp, IP address, endpoint, and request method

  Scenario: Handle CORS Headers for Cross-Origin Requests
    Given a cross-origin API request is made from another domain
    When the request is processed by startup/api.php
    Then appropriate CORS headers should be set in the response to allow the request
    And the allowed origins, methods, and headers should match the configuration settings

  Scenario: Initialize Database Connection for Data Operations
    Given an API request requires database operations
    When the request is processed by startup/api.php
    Then a database connection should be established if not already connected
    And the database connection should use the correct credentials and configurations

  Scenario: Load Required Libraries and Models for API Processing
    Given an API request requires specific libraries or models
    When the request is processed by startup/api.php
    Then the necessary libraries and models should be loaded into memory
    And their functionalities should be available for further processing in the request lifecycle

  Scenario: Handle Timezone Settings for Consistent Date/Time Handling
    Given an API request involves date and time operations
    When the request is processed by startup/api.php
    Then the server timezone should be set to the Opencart store's configured timezone
    And all date/time functions should operate under this timezone setting

  Scenario: Initialize Error Handling for API Requests
    Given an error occurs during API request processing
    When the error is handled by startup/api.php
    Then a custom error handler should be initialized to catch and log errors appropriately
    And a user-friendly error response should be returned with the correct HTTP status code
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/api.php
# ==========================================

```gherkin
Feature: API Access Control

  Scenario: Direct access to disallowed API routes should be blocked
    Given I send a GET request to "/index.php?route=api/invalid"
    Then the response status code should be 403
    And the response body should contain "error"

  Scenario: Missing required parameters should block API access
    Given I send a GET request to "/index.php?route=api/order"
    Then the response status code should be 403
    And the response body should contain "error"

  Scenario: Invalid username should block API access
    Given I send a GET request to "/index.php?route=api/order&call=list&username=invalidUser&store_id=1&language=en&currency=USD&time=1685023200&signature=validSignature"
    Then the response status code should be 403
    And the response body should contain "error"

  Scenario: IP not allowed for API user should block access
    Given I send a GET request to "/index.php?route=api/order&call=list&username=validUser&store_id=1&language=en&currency=USD&time=1685023200&signature=validSignature"
    And the IP address of the request is not in the allowed list for validUser
    Then the response status code should be 403
    And the response body should contain "error"

  Scenario: Request timestamp outside acceptable range should block API access
    Given I send a GET request to "/index.php?route=api/order&call=list&username=validUser&store_id=1&language=en&currency=USD&time=1000000000&signature=validSignature"
    Then the response status code should be 403
    And the response body should contain "error"

  Scenario: Invalid signature should block API access
    Given I send a GET request to "/index.php?route=api/order&call=list&username=validUser&store_id=1&language=en&currency=USD&time=1685023200&signature=invalidSignature"
    Then the response status code should be 403
    And the response body should contain "error"

  Scenario: Valid request should succeed and log history
    Given I send a GET request to "/index.php?route=api/order&call=list&username=validUser&store_id=1&language=en&currency=USD&time=1685023200&signature=validSignature"
    And the IP address of the request is in the allowed list for validUser
    Then the response status code should be 200
    And the API call history should contain "list" for validUser

  Scenario: Allowed API routes should be accessible
    Given I send a GET request to "/index.php?route=api/subscription&call=list&username=validUser&store_id=1&language=en&currency=USD&time=1685023200&signature=validSignature"
    And the IP address of the request is in the allowed list for validUser
    Then the response status code should be 200

  Scenario: Disallowed API routes should be blocked with permission error
    Given I send a GET request to "/index.php?route=some/other/route&call=list&username=validUser&store_id=1&language=en&currency=USD&time=1685023200&signature=validSignature"
    Then the response status code should be 403
    And the response body should contain "error"
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/seo_url.php
# ==========================================

```gherkin

# Scenario: SEO URL generation for product pages
Given the system is configured to use SEO URLs
When a request is made to a product page with the product ID 42
Then the system should generate an SEO-friendly URL such as "/product/product-name-42"
And the response status code should be 200

# Scenario: SEO URL generation for category pages
Given the system is configured to use SEO URLs
When a request is made to a category page with the category ID 15
Then the system should generate an SEO-friendly URL such as "/category/category-name-15"
And the response status code should be 200

# Scenario: Handling of duplicate SEO keywords
Given there are two products with the same name "gadget"
When a request is made to these product pages
Then each product should have a unique SEO URL, such as "/product/gadget-42" and "/product/gadget-56"

# Scenario: SEO URL generation for manufacturer pages
Given the system is configured to use SEO URLs
When a request is made to a manufacturer page with the manufacturer ID 3
Then the system should generate an SEO-friendly URL such as "/manufacturer/manufacturer-name-3"
And the response status code should be 200

# Scenario: Handling of special characters in product names
Given there is a product named "special@product&name!"
When a request is made to this product page
Then the system should generate an SEO-friendly URL with encoded characters, such as "/product/special-product-name-42"
And the response status code should be 200

# Scenario: Redirection from old URL to new SEO URL
Given the system was previously using non-SEO URLs and has been updated to use SEO URLs
When a request is made to an old-style product URL such as "?route=product/product&product_id=42"
Then the system should redirect to the new SEO-friendly URL "/product/product-name-42"
And the response status code should be 301

# Scenario: Handling of missing or incorrect SEO keywords
Given a product has an empty or invalid SEO keyword set in its configuration
When a request is made to this product page
Then the system should generate a fallback SEO URL using only the product ID, such as "/product/product-42"
And the response status code should be 200

# Scenario: SEO URL generation for information pages
Given the system is configured to use SEO URLs
When a request is made to an information page with the information ID 7
Then the system should generate an SEO-friendly URL such as "/information/information-name-7"
And the response status code should be 200

# Scenario: Handling of trailing slashes in SEO URLs
Given a product has an SEO URL set as "/product/product-name-42/"
When a request is made to this URL with or without a trailing slash
Then the system should handle both cases and serve the correct content
And the response status code should be 200

# Scenario: SEO URL generation for search results pages
Given the system is configured to use SEO URLs
When a request is made to a search page with query parameters such as "?route=product/search&search=laptop"
Then the system should generate an SEO-friendly URL such as "/search?search=laptop"
And the response status code should be 200

# Scenario: Handling of case-insensitive SEO URLs
Given the system is configured to use SEO URLs and a product has an SEO keyword set as "Product-Name"
When a request is made to this product page using different casing, such as "/product/product-name" or "/PRODUCT/PRODUCT-NAME"
Then the system should correctly handle the URL and serve the correct content
And the response status code should be 200

# Scenario: SEO URL generation for manufacturer information pages
Given the system is configured to use SEO URLs
When a request is made to a manufacturer info page with the manufacturer ID 3
Then the system should generate an SEO-friendly URL such as "/manufacturer-info/manufacturer-name-3"
And the response status code should be 200

```



# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/seo_url.php
# ==========================================

```gherkin
Feature: SEO URL Handling in OpenCart

  Background:
    Given the system configuration for SEO URLs is enabled
    And the SeoUrl controller is initialized

  Scenario: Decoding a simple SEO URL without regex matches
    Given there is an SEO URL keyword "laptops" mapped to key-value pair "product/category=10"
    When the request contains "_route_" parameter with value "laptops"
    Then the request should contain "product/category" as key and "10" as value in GET parameters

  Scenario: Decoding a nested SEO URL without regex matches
    Given there is an SEO URL keyword "electronics/laptops" mapped to key-value pair "product/category=15"
    When the request contains "_route_" parameter with value "electronics/laptops"
    Then the request should contain "product/category" as key and "15" as value in GET parameters

  Scenario: Decoding a SEO URL with regex matches
    Given there is an SEO URL keyword pattern "/product/(\\d+)" mapped to key-value pair "product_id=$1"
    When the request contains "_route_" parameter with value "product/20"
    Then the request should contain "product_id" as key and "20" as value in GET parameters

  Scenario: Decoding a SEO URL with multiple keywords
    Given there is an SEO URL keyword "laptops" mapped to key-value pair "product/category=10"
    And there is an SEO URL keyword "desktops" mapped to key-value pair "product/category=20"
    When the request contains "_route_" parameter with value "laptops/desktops"
    Then the request should contain "product/category" as key and "20" as value in GET parameters

  Scenario: Decoding a SEO URL that does not match any keyword or regex
    Given no SEO URL keywords or regex matches are configured
    When the request contains "_route_" parameter with value "unknown-category"
    Then the request should contain "route" as key and the error action default value in GET parameters

  Scenario: Decoding a SEO URL with additional query parameters
    Given there is an SEO URL keyword "laptops" mapped to key-value pair "product/category=10"
    When the request contains "_route_" parameter with value "laptops&sort=p.price"
    Then the request should contain "product/category" as key and "10" as value in GET parameters
    And the request should contain "sort" as key and "p.price" as value in GET parameters

  Scenario: Rewriting a URL to SEO format using exact keyword match
    Given there is an SEO URL keyword "laptops" mapped to key-value pair "product/category=10"
    When the link contains query parameter "product/category=10"
    Then the rewritten URL should be "/laptops/"

  Scenario: Rewriting a URL to SEO format using regex matches
    Given there is an SEO URL keyword pattern "/product/(\\d+)" mapped to key-value pair "product_id=$1"
    When the link contains query parameter "product_id=20"
    Then the rewritten URL should be "/product/20/"

  Scenario: Rewriting a URL with multiple keywords
    Given there is an SEO URL keyword "laptops" mapped to key-value pair "product/category=10"
    And there is an SEO URL keyword "desktops" mapped to key-value pair "product/category=20"
    When the link contains query parameter "product/category=20"
    Then the rewritten URL should be "/desktops/"

  Scenario: Rewriting a URL with no exact match but regex matches
    Given there is an SEO URL keyword pattern "/category/(\\d+)" mapped to key-value pair "path=$1"
    When the link contains query parameter "path=30"
    Then the rewritten URL should be "/category/30/"

  Scenario: Rewriting a URL with additional query parameters after SEO keywords
    Given there is an SEO URL keyword "laptops" mapped to key-value pair "product/category=10"
    When the link contains query parameter "product/category=10&sort=p.price"
    Then the rewritten URL should be "/laptops/?sort=p.price"

  Scenario: Rewriting a URL with non-standard port and schema
    Given there is an SEO URL keyword "laptops" mapped to key-value pair "product/category=10"
    When the link contains query parameter "product/category=10" and has scheme "https", host "example.com", and port "8443"
    Then the rewritten URL should be "https://example.com:8443/laptops/"
```


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/extension.php
# ==========================================

```gherkin
Feature: Extension Management in Opencart Startup

  Background:
    Given I have access to the OpenCart environment
    And the file "opencart/upload/catalog/controller/startup/extension.php" has been updated
    And I am using a testing framework that can interact with PHP and database

  Scenario: System loads all active extensions on startup
    When the system starts up
    Then it should load all active extensions
    And each extension should be initialized correctly

  Scenario: System handles inactive extensions gracefully
    Given there are some inactive extensions in the system
    When the system starts up
    Then the system should not load the inactive extensions
    And the system should continue to start without errors

  Scenario: System logs any errors during extension loading
    Given an active extension has a fatal error on initialization
    When the system starts up
    Then the system should log the error related to that extension's initialization
    And the system should not crash due to the error

  Scenario: Extension with missing dependencies is skipped
    Given there is an active extension with missing dependencies
    When the system starts up
    Then the system should skip loading the extension with missing dependencies
    And a log entry should be created indicating the missing dependencies

  Scenario: System updates extensions that require initialization on startup
    Given there are some extensions that require initialization or updates on startup
    When the system starts up
    Then the system should initialize or update those extensions as required
    And no errors should occur during this process

  Scenario: System reloads modified extensions without a full restart
    Given an active extension has been updated recently
    When the system detects the modification in the extension files
    Then the system should reload the modified extension dynamically
    And the rest of the system should continue to function normally

  Scenario: System checks for updates during startup if enabled
    Given the setting "check_for_extension_updates" is set to true
    When the system starts up
    Then the system should check for available updates for installed extensions
    And any available updates should be logged or notified appropriately

  Scenario: System handles extensions with incompatible versions
    Given there is an active extension that requires a higher version of OpenCart than currently installed
    When the system starts up
    Then the system should not load the incompatible extension
    And a log entry should be created indicating the incompatibility issue
```
This Gherkin feature file focuses on testing various behaviors related to extensions management as handled by `opencart/upload/catalog/controller/startup/extension.php`. Each scenario aims to cover a specific aspect of the updated logic in this controller, ensuring that it functions as expected under different conditions.


# ==========================================
# CHANGED FILE: opencart/upload/catalog/controller/startup/extension.php
# ==========================================

```gherkin
Feature: Testing Extension Autoloading and Path Registration

  Background:
    Given the OpenCart system is up and running
    And the `Extension` class in `opencart/upload/catalog/controller/startup/extension.php` has been updated to include the new logic
    And there are extensions installed in the database with codes "test_extension_one" and "test_extension_two"

  Scenario: Registering extension controllers, models, and system libraries
    Given the `Extension` class's `index` method is executed
    Then the autoloader should register the controller path for "TestExtensionOne" as "DIR_EXTENSION/test_extension_one/catalog/controller/"
    And the autoloader should register the model path for "TestExtensionOne" as "DIR_EXTENSION/test_extension_one/catalog/model/"
    And the autoloader should register the system library path for "TestExtensionOne" as "DIR_EXTENSION/test_extension_one/system/library/"
    And the autoloader should register the controller path for "TestExtensionTwo" as "DIR_EXTENSION/test_extension_two/catalog/controller/"
    And the autoloader should register the model path for "TestExtensionTwo" as "DIR_EXTENSION/test_extension_two/catalog/model/"
    And the autoloader should register the system library path for "TestExtensionTwo" as "DIR_EXTENSION/test_extension_two/system/library/"

  Scenario: Adding template paths for extensions
    Given the `Extension` class's `index` method is executed
    Then the template directory should be added with the key "extension/test_extension_one" and the path "DIR_EXTENSION/test_extension_one/catalog/view/template/"
    And the template directory should be added with the key "extension/test_extension_two" and the path "DIR_EXTENSION/test_extension_two/catalog/view/template/"

  Scenario: Adding language paths for extensions
    Given the `Extension` class's `index` method is executed
    Then the language directory should be added with the key "extension/test_extension_one" and the path "DIR_EXTENSION/test_extension_one/catalog/language/"
    And the language directory should be added with the key "extension/test_extension_two" and the path "DIR_EXTENSION/test_extension_two/catalog/language/"

  Scenario: Adding configuration paths for extensions
    Given the `Extension` class's `index` method is executed
    Then the config directory should be added with the key "extension/test_extension_one" and the path "DIR_EXTENSION/test_extension_one/system/config/"
    And the config directory should be added with the key "extension/test_extension_two" and the path "DIR_EXTENSION/test_extension_two/system/config/"

  Scenario: Handling extensions with underscores in their code
    Given there is an extension installed in the database with the code "test_extension_with_underscores"
    When the `Extension` class's `index` method is executed
    Then the autoloader should register the controller path for "TestExtensionWithUnderscores" as "DIR_EXTENSION/test_extension_with_underscores/catalog/controller/"
    And the template directory should be added with the key "extension/test_extension_with_underscores" and the path "DIR_EXTENSION/test_extension_with_underscores/catalog/view/template/"

  Scenario: Handling extensions with slashes in their code
    Given there is an extension installed in the database with the code "test/extension/with/slashes"
    When the `Extension` class's `index` method is executed
    Then the autoloader should register the controller path for "TestExtensionWithSlashes" as "DIR_EXTENSION/test/extension/with/slashes/catalog/controller/"
    And the template directory should be added with the key "extension/test_extension_with_slashes" and the path "DIR_EXTENSION/test/extension/with/slashes/catalog/view/template/"
```

