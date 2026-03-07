# Low Level Test Cases - OpenCart
*Generated on: 2026-03-01 17:02:17*



## MODULE: Checkout Process (Cart, Shipping, Payment)
---
### Exhaustive Low-Level Manual Test Cases for the 'Checkout Process (Cart, Shipping, Payment)' Module

#### 1. **Test Case ID:** TC001  
**Description:** Verify adding products to the cart successfully.  
**Pre-conditions:**  
- User is logged out from the system.  
- The website is loaded and accessible.  

**Step-by-Step Actions:**  
1. Navigate to the homepage.  
2. Select a product and click "Add to Cart".  
3. Repeat step 2 with another product.  
4. Click on the shopping cart icon in the header.  
5. Check the cart contents.  

**Expected Results:**  
- Both selected products appear in the cart.  
- Correct quantity and price details are displayed for each product.  
- A "Proceed to Checkout" button is visible.  

---

#### 2. **Test Case ID:** TC002  
**Description:** Verify updating quantities in the cart.  
**Pre-conditions:**  
- User has added products to the cart as per TC001.  

**Step-by-Step Actions:**  
1. In the shopping cart page, increase the quantity of one of the products.  
2. Decrease the quantity of another product to zero.  
3. Update the cart by clicking "Update" or pressing Enter key.  

**Expected Results:**  
- Selected product's quantity updates correctly.  
- Zero quantity product disappears from the cart.  
- Cart total amount reflects the changes.  

---

#### 3. **Test Case ID:** TC003  
**Description:** Verify removing products from the cart.  
**Pre-conditions:**  
- User has added products to the cart as per TC001.  

**Step-by-Step Actions:**  
1. On the shopping cart page, click the "Remove" link next to a product.  
2. Confirm the removal when prompted.  

**Expected Results:**  
- Selected product is removed from the cart.  
- Cart total amount decreases accordingly.  
- "Proceed to Checkout" button remains visible.  

---

#### 4. **Test Case ID:** TC004  
**Description:** Verify navigating to the checkout page.  
**Pre-conditions:**  
- User has products in the cart.  

**Step-by-Step Actions:**  
1. From the shopping cart page, click "Proceed to Checkout".  
2. Review the order summary and continue to payment methods.  

**Expected Results:**  
- User is redirected to the checkout page.  
- Order summary matches the cart items.  
- Payment method options are visible.  

---

#### 5. **Test Case ID:** TC005  
**Description:** Verify setting shipping address.  
**Pre-conditions:**  
- User is on the checkout page.  

**Step-by-Step Actions:**  
1. Click "Continue" to proceed to shipping address.  
2. Fill in all required fields (address, city, zip code).  
3. Save the address and click "Continue".  

**Expected Results:**  
- Validated shipping address appears on the review page.  
- Continue button is enabled.  

---

#### 6. **Test Case ID:** TC006  
**Description:** Verify selecting a shipping method.  
**Pre-conditions:**  
- User has validated shipping address.  

**Step-by-Step Actions:**  
1. Click "Continue" to proceed to shipping method selection.  
2. Select an available shipping method.  
3. Click "Continue".  

**Expected Results:**  
- Selected shipping method appears on the review page.  
- Continue button is enabled.  

---

#### 7. **Test Case ID:** TC007  
**Description:** Verify setting payment address same as shipping address.  
**Pre-conditions:**  
- User is on the checkout page.  

**Step-by-Step Actions:**  
1. Click "Continue" to proceed to payment address.  
2. Check the box "My delivery and billing addresses are the same."  
3. Click "Continue".  

**Expected Results:**  
- Payment address fields pre-populate with shipping address details.  
- Continue button is enabled.  

---

#### 8. **Test Case ID:** TC008  
**Description:** Verify setting different payment address.  
**Pre-conditions:**  
- User is on the checkout page.  

**Step-by-Step Actions:**  
1. Click "Continue" to proceed to payment address.  
2. Uncheck the box "My delivery and billing addresses are the same.".  
3. Fill in all required fields (address, city, zip code).  
4. Click "Continue".  

**Expected Results:**  
- Different payment address fields are filled.  
- Continue button is enabled.  

---

#### 9. **Test Case ID:** TC009  
**Description:** Verify selecting a payment method.  
**Pre-conditions:**  
- User has validated payment address.  

**Step-by-Step Actions:**  
1. Click "Continue" to proceed to payment method selection.  
2. Select an available payment method.  
3. Click "Continue".  

**Expected Results:**  
- Selected payment method appears on the review page.  
- Place Order button is enabled.  

---

#### 10. **Test Case ID:** TC010  
**Description:** Verify placing an order.  
**Pre-conditions:**  
- User has validated payment method.  

**Step-by-Step Actions:**  
1. Click "Place Order" button.  
2. Review the final order details and place the order.  

**Expected Results:**  
- Order confirmation page displays with order number.  
- Email notification sent to user with order details.  
- Order status updated in the admin panel.  

---

#### 11. **Test Case ID:** TC011  
**Description:** Verify handling empty cart during checkout.  
**Pre-Conditions:**  
- User attempts to navigate to the checkout page without any items in the cart.  

**Step-by-Step Actions:**  
1. Navigate directly to the checkout page.  
2. Attempt to proceed to payment methods.  

**Expected Results:**  
- Error message indicating no items in the cart is displayed.  
- Checkout process halted.  

---

#### 12. **Test Case ID:** TC012  
**Description:** Verify handling invalid shipping address.  
**Pre-Conditions:**  
- User is on the checkout page.  

**Step-by-Step Actions:**  
1. Click "Continue" to proceed to shipping address.  
2. Leave mandatory fields blank.  
3. Click "Continue".  

**Expected Results:**  
- Error messages for missing fields are displayed.  
- Checkout process halted until all fields are filled.  

---

#### 13. **Test Case ID:** TC013  
**Description:** Verify handling invalid payment address.  
**Pre-Conditions:**  
- User is on the checkout page after validating shipping address.  

**Step-by-Step Actions:**  
1. Click "Continue" to proceed to payment address.  
2. Leave mandatory fields blank.  
3. Click "Continue".  

**Expected Results:**  
- Error messages for missing fields are displayed.  
- Checkout process halted until all fields are filled.  

---

#### 14. **Test Case ID:** TC014  
**Description:** Verify handling unavailable shipping method.  
**Pre-Conditions:**  
- User is on the checkout page after validating payment address.  

**Step-by-Step Actions:**  
1. Click "Continue" to proceed to shipping method selection.  
2. Try to select an unavailable shipping method.  
3. Click "Continue".  

**Expected Results:**  
- Error message indicating unavailable shipping method is displayed.  
- Checkout process halted until a valid method is selected.  

---

#### 15. **Test Case ID:** TC015  
**Description:** Verify handling unavailable payment method.  
**Pre-Conditions:**  
- User is on the checkout page after validating shipping method.  

**Step-by-Step Actions:**  
1. Click "Continue" to proceed to payment method selection.  
2. Try to select an unavailable payment method.  
3. Click "Continue".  

**Expected Results:**  
- Error message indicating unavailable payment method is displayed.  
- Checkout process halted until a valid method is selected.  

---

#### 16. **Test Case ID:** TC016  
**Description:** Verify handling incorrect payment information.  
**Pre-Conditions:**  
- User is on the checkout page after validating payment method.  

**Step-by-Step Actions:**  
1. Click "Continue" to proceed to payment method validation.  
2. Provide incorrect credit card details (e.g., expired date, invalid CVV).  
3. Click "Place Order".  

**Expected Results:**  
- Error message indicating payment failure is displayed.  
- Checkout process halted until correct details are provided.  

---

#### 17. **Test Case ID:** TC017  
**Description:** Verify handling insufficient funds for payment.  
**Pre-Conditions:**  
- User is on the checkout page after validating payment method.  

**Step-by-Step Actions:**  
1. Click "Continue" to proceed to payment method validation.  
2. Provide sufficient credit card details but insufficient funds.  
3. Click "Place Order".  

**Expected Results:**  
- Error message indicating insufficient funds is displayed.  
- Checkout process halted until sufficient funds are available.  

---

#### 18. **Test Case ID:** TC018  
**Description:** Verify handling declined credit card transaction.  
**Pre-Conditions:**  
- User is on the checkout page after validating payment method.  

**Step-by-Step Actions:**  
1. Click "Continue" to proceed to payment method validation.  
2. Provide a credit card number known to be declined by the processor.  
3. Click "Place Order".  

**Expected Results:**  
- Error message indicating declined transaction is displayed.  
- Checkout process halted until a different method is used.  

---

#### 19. **Test Case ID:** TC019  
**Description:** Verify handling multiple failed attempts at placing an order.  
**Pre-Conditions:**  
- User has attempted to place an order multiple times but failed due to issues like incorrect payment information.  

**Step-by-Step Actions:**  
1. Retry placing the order after correcting the issues.  
2. Repeat the process several times.  

**Expected Results:**  
- Once corrected, order should be placed successfully.  
- Subsequent attempts should fail again until issues are resolved.  

---

#### 20. **Test Case ID:** TC020  
**Description:** Verify handling browser refresh during checkout.  
**Pre-Conditions:**  
- User is in the middle of the checkout process.  

**Step-by-Step Actions:**  
1. Refresh the browser while in the checkout process.  
2. Observe the current progress and ability to resume.  

**Expected Results:**  
- Browser refresh does not cause data loss.  
- User can resume the checkout process where they left off.  

---

These test cases cover various aspects of the checkout process, including successful transactions, handling errors, and edge cases. They ensure that the entire flow from adding products to placing orders works seamlessly across different scenarios.

## MODULE: User Account Management (Login, Profile, Orders)
---
### Detailed Low-Level Manual Test Cases for User Account Management (Login, Profile, Orders)

#### **Test Case 1: Verify Successful Login**
**Test ID:** TC001

**Description:** Ensure users can successfully log into their account using valid credentials.

**Pre-Conditions:**
1. A user has an existing account with valid email and password.
2. The user is not currently logged in.

**Step-by-Step Actions:**
1. Navigate to the login page (`http://<domain>/index.php?route=account/login`).
2. Enter the registered email address in the "Email" field.
3. Enter the registered password in the "Password" field.
4. Click the "Login" button.

**Expected Results:**
1. The user should be redirected to the account dashboard page (`http://<domain>/index.php?route=account/account`).
2. A success message indicating successful login should be displayed.
3. The user's profile information should be visible on the dashboard.
4. The user should have access to all features available to logged-in users.

---

#### **Test Case 2: Verify Failed Login with Invalid Credentials**
**Test ID:** TC002

**Description:** Ensure users cannot log in with invalid credentials.

**Pre-Conditions:**
1. A user has an existing account with valid email and password.
2. The user is not currently logged in.

**Step-by-Step Actions:**
1. Navigate to the login page (`http://<domain>/index.php?route=account/login`).
2. Enter the registered email address in the "Email" field.
3. Enter an incorrect password in the "Password" field.
4. Click the "Login" button.

**Expected Results:**
1. The user should remain on the login page.
2. An error message indicating "Invalid Email or Password" should be displayed.
3. The user should not be able to access any account-related features.

---

#### **Test Case 3: Verify Logout Functionality**
**Test ID:** TC003

**Description:** Ensure users can log out from their account.

**Pre-Conditions:**
1. A user has an existing account with valid email and password.
2. The user is currently logged in.

**Step-by-Step Actions:**
1. Navigate to the account dashboard page (`http://<domain>/index.php?route=account/account`).
2. Click the "Logout" link located at the top right corner of the page.

**Expected Results:**
1. The user should be redirected to the home page (`http://<domain>/index.php?route=common/home`).
2. The user should see a login form instead of the account dashboard.
3. The user should no longer have access to any account-related features.

---

#### **Test Case 4: Verify Resetting Forgotten Password**
**Test ID:** TC004

**Description:** Ensure users can reset their forgotten password.

**Pre-Conditions:**
1. A user has an existing account with a registered email address.
2. The user does not remember the current password.

**Step-by-Step Actions:**
1. Navigate to the login page (`http://<domain>/index.php?route=account/login`).
2. Click the "Forgotten Password?" link below the password field.
3. Enter the registered email address in the "E-Mail" field.
4. Click the "Send" button.

**Expected Results:**
1. The user should receive an email containing a password reset link.
2. When clicking the password reset link, the user should be directed to a page where they can set a new password.
3. After setting a new password, the user should be able to log in using the new password.

---

#### **Test Case 5: Verify Viewing Order History**
**Test ID:** TC005

**Description:** Ensure users can view their order history.

**Pre-Conditions:**
1. A user has placed one or more orders.
2. The user is logged in.

**Step-by-Step Actions:**
1. Navigate to the account dashboard page (`http://<domain>/index.php?route=account/account`).
2. Click the "Order History" tab located under the "My Account" section.

**Expected Results:**
1. The user should see a list of all their past orders.
2. Each order should display details such as order number, date, status, and total amount.
3. Users should be able to click on each order to view more details.

---

#### **Test Case 6: Verify Editing Profile Information**
**Test ID:** TC006

**Description:** Ensure users can edit their profile information.

**Pre-Conditions:**
1. A user has an existing account with valid email and password.
2. The user is logged in.

**Step-by-Step Actions:**
1. Navigate to the account dashboard page (`http://<domain>/index.php?route=account/account`).
2. Click the "Edit" link located next to the "Account" heading.
3. Modify the desired fields such as first name, last name, email, etc.
4. Click the "Continue" button.

**Expected Results:**
1. The user's profile information should be updated in the database.
2. A success message indicating successful update should be displayed.
3. The user should see the updated information reflected on the account dashboard.

---

#### **Test Case 7: Verify Adding New Address**
**Test ID:** TC007

**Description:** Ensure users can add a new delivery address.

**Pre-Conditions:**
1. A user has an existing account with valid email and password.
2. The user is logged in.

**Step-by-Step Actions:**
1. Navigate to the account dashboard page (`http://<domain>/index.php?route=account/account`).
2. Click the "Addresses" tab located under the "My Account" section.
3. Click the "Add New Address" button.
4. Fill in the required fields such as first name, last name, address, city, post code, etc.
5. Select the appropriate country and zone.
6. Click the "Save" button.

**Expected Results:**
1. The new address should be added to the user's address book in the database.
2. A success message indicating successful addition should be displayed.
3. The new address should appear in the list of addresses on the account dashboard.

---

#### **Test Case 8: Verify Deleting an Existing Address**
**Test ID:** TC008

**Description:** Ensure users can delete an existing delivery address.

**Pre-Conditions:**
1. A user has an existing account with multiple addresses.
2. The user is logged in.

**Step-by-Step Actions:**
1. Navigate to the account dashboard page (`http://<domain>/index.php?route=account/account`).
2. Click the "Addresses" tab located under the "My Account" section.
3. Find the address to be deleted and click the "Delete" link next to it.
4. Confirm the deletion when prompted.

**Expected Results:**
1. The selected address should be removed from the user's address book in the database.
2. A success message indicating successful deletion should be displayed.
3. The deleted address should no longer appear in the list of addresses on the account dashboard.

---

#### **Test Case 9: Verify Changing Default Payment Method**
**Test ID:** TC009

**Description:** Ensure users can change their default payment method.

**Pre-Conditions:**
1. A user has an existing account with multiple payment methods.
2. The user is logged in.

**Step-by-Step Actions:**
1. Navigate to the account dashboard page (`http://<domain>/index.php?route=account/account`).
2. Click the "Payment Methods" tab located under the "My Account" section.
3. Select the desired payment method and click the "Set As Default" button.

**Expected Results:**
1. The selected payment method should become the default payment method in the database.
2. A success message indicating successful change should be displayed.
3. The user's default payment method should reflect the selection on the account dashboard.

---

#### **Test Case 10: Verify Changing Default Shipping Method**
**Test ID:** TC010

**Description:** Ensure users can change their default shipping method.

**Pre-Conditions:**
1. A user has an existing account with multiple shipping methods.
2. The user is logged in.

**Step-by-Step Actions:**
1. Navigate to the account dashboard page (`http://<domain>/index.php?route=account/account`).
2. Click the "Shipping Methods" tab located under the "My Account" section.
3. Select the desired shipping method and click the "Set As Default" button.

**Expected Results:**
1. The selected shipping method should become the default shipping method in the database.
2. A success message indicating successful change should be displayed.
3. The user's default shipping method should reflect the selection on the account dashboard.

---

#### **Test Case 11: Verify Adding a New Credit Card**
**Test ID:** TC011

**Description:** Ensure users can add a new credit card as a payment method.

**Pre-Conditions:**
1. A user has an existing account with valid email and password.
2. The user is logged in.

**Step-by-Step Actions:**
1. Navigate to the account dashboard page (`http://<domain>/index.php?route=account/account`).
2. Click the "Payments" tab located under the "My Account" section.
3. Click the "Add New Credit Card" button.
4. Enter the required card details such as card number, expiration date, CVV, etc.
5. Click the "Save" button.

**Expected Results:**
1. The new credit card should be added to the user's payment methods in the database.
2. A success message indicating successful addition should be displayed.
3. The new credit card should appear in the list of payment methods on the account dashboard.

---

#### **Test Case 12: Verify Removing a Credit Card**
**Test ID:** TC012

**Description:** Ensure users can remove an existing credit card from their payment methods.

**Pre-Conditions:**
1. A user has an existing account with multiple credit cards.
2. The user is logged in.

**Step-by-Step Actions:**
1. Navigate to the account dashboard page (`http://<domain>/index.php?route=account/account`).
2. Click the "Payments" tab located under the "My Account" section.
3. Find the credit card to be removed and click the "Remove" link next to it.
4. Confirm the removal when prompted.

**Expected Results:**
1. The selected credit card should be removed from the user's payment methods in the database.
2. A success message indicating successful removal should be displayed.
3. The deleted credit card should no longer appear in the list of payment methods on the account dashboard.

---

#### **Test Case 13: Verify Viewing Order Details**
**Test ID:** TC013

**Description:** Ensure users can view detailed information about a specific order.

**Pre-Conditions:**
1. A user has placed one or more orders.
2. The user is logged in.

**Step-by-Step Actions:**
1. Navigate to the account dashboard page (`http://<domain>/index.php?route=account/account`).
2. Click the "Order History" tab located under the "My Account" section.
3. Find the desired order and click on its order number.
4. Review the details including items ordered, total cost, shipping details, etc.

**Expected Results:**
1. The user should be directed to a page displaying detailed information about the selected order.
2. All relevant order details should be accurately displayed.
3. Users should be able to print the order receipt or return to the order history page.

---

#### **Test Case 14: Verify Canceling an Order**
**Test ID:** TC014

**Description:** Ensure users can cancel an order before it has been shipped.

**Pre-Conditions:**
1. A user has placed an order that has not yet been shipped.
2. The user is logged in.

**Step-by-Step Actions:**
1. Navigate to the account dashboard page (`http://<domain>/index.php?route=account/account`).
2. Click the "Order History" tab located under the "My Account" section.
3. Find the order to be canceled and click on its order number.
4. Click the "Cancel Order" button.
5. Follow the prompts to confirm cancellation.

**Expected Results:**
1. The order should be marked as canceled in the database.
2. A confirmation message indicating successful cancellation should be displayed.
3. The user should receive an email notification about the order cancellation.
4. The order details page should indicate that the order has been canceled.

---

#### **Test Case 15: Verify Tracking Shipped Order**
**Test ID:** TC015

**Description:** Ensure users can track the status of a shipped order.

**Pre-Conditions:**
1. A user has placed an order that has already been shipped.
2. The user is logged in.

**Step-by-Step Actions:**
1. Navigate to the account dashboard page (`http://<domain>/index.php?route=account/account`).
2. Click the "Order History" tab located under the "My Account" section.
3. Find the shipped order and click on its order number.
4. Look for a tracking section and enter the provided tracking number.
5. Click the "Track" button.

**Expected Results:**
1. The user should be directed to a tracking page showing the current status of the shipment.
2. The tracking information should include updates on the delivery progress.
3. Users should be able to refresh the tracking information or return to the order details page.

---

#### **Test Case 16: Verify Downloading Order Invoices**
**Test ID:** TC016

**Description:** Ensure users can download invoices for completed orders.

**Pre-Conditions:**
1. A user has placed one or more completed orders.
2. The user is logged in.

**Step-by-Step Actions:**
1. Navigate to the account dashboard page (`http://<domain>/index.php?route=account/account`).
2. Click the "Order History" tab located under the "My Account" section.
3. Find the desired completed order and click on its order number.
4. Locate the "Download Invoice" option and click it.

**Expected Results:**
1. The user should be directed to a page displaying the invoice document.
2. Users should be able to save or print the invoice as needed.
3. The downloaded file should match the original invoice format and contain accurate order details.

---

#### **Test Case 17: Verify Accessing Customer Support**
**Test ID:** TC017

**Description:** Ensure users can contact customer support via the account dashboard.

**Pre-Conditions:**
1. A user has an existing account with valid email and password.
2. The user is logged in.

**Step-by-Step Actions:**
1. Navigate to the account dashboard page (`http://<domain>/index.php?route=account/account`).
2. Click the "Support" tab located under the "My Account" section.
3. Follow the instructions to submit a support request.

**Expected Results:**
1. The user should be directed to a page allowing them to submit a support request.
2. Users should be able to provide details such as issue description, email, etc.
3. The support team should receive the submitted request and respond accordingly.

---

#### **Test Case 18: Verify Managing Subscriptions**
**Test ID:** TC018

**Description:** Ensure users can manage subscriptions associated with their account.

**Pre-Conditions:**
1. A user has an active subscription associated with their account.
2. The user is logged in.

**Step-by-Step Actions:**
1. Navigate to the account dashboard page (`http://<domain>/index.php?route=account/account`).
2. Click the "Subscriptions" tab located under the "My Account" section.
3. View the list of active subscriptions.
4. Perform actions such as pause, resume, or cancel a subscription as needed.

**Expected Results:**
1. The user should see a list of all active subscriptions.
2. Users should be able to perform actions like pausing, resuming, or cancelling a subscription.
3. Changes made to subscriptions should be reflected in the database and affect future billing cycles.

---

#### **Test Case 19: Verify Managing Rewards Points**
**Test ID:** TC019

**Description:** Ensure users can manage their rewards points balance.

**Pre-Conditions:**
1. A user has earned rewards points through purchases.
2. The user is logged in.

**Step-by-Step Actions:**
1. Navigate to the account dashboard page (`http://<domain>/index.php?route=account/account`).
2. Click the "Rewards" tab located under the "My Account" section.
3. View the current rewards points balance.
4. If applicable, redeem rewards points for discounts or other benefits.

**Expected Results:**
1. The user should see their current rewards points balance.
2. Users should be able to redeem rewards points for discounts or other benefits.
3. Changes in rewards points balance should be reflected in the database and affect subsequent transactions.

---

#### **Test Case 20: Verify Managing Transactions**
**Test ID:** TC020

**Description:** Ensure users can view and manage their transaction history.

**Pre-Conditions:**
1. A user has made one or more transactions.
2. The user is logged in.

**Step-by-Step Actions:**
1. Navigate to the account dashboard page (`http://<domain>/index.php?route=account/account`).
2. Click the "Transactions" tab located under the "My Account" section.
3. View the list of transactions.
4. Perform actions such as viewing details or filtering transactions as needed.

**Expected Results:**
1. The user should see a list of all transactions.
2. Users should be able to view transaction details and filter transactions based on various criteria.
3. Transaction data should be accurate and up-to-date.

---

#### **Test Case 21: Verify Handling Duplicate Accounts**
**Test ID:** TC021

**Description:** Ensure the system handles duplicate accounts gracefully.

**Pre-Conditions:**
1. Multiple accounts exist with the same email address.
2. The system allows registration with the same email address.

**Step-by-Step Actions:**
1. Attempt to register a new account using an email address associated with an existing account.
2. Follow the registration process as usual.

**Expected Results:**
1. The system should detect the duplicate email address and prompt the user to use a different email.
2. The registration process should fail, and an appropriate error message should be displayed.
3. No new account should be created with the duplicate email address.

---

#### **Test Case 22: Verify Handling Expired Sessions**
**

## MODULE: Product Catalog (Categories, Search, Compare)
---
### Detailed Manual Test Cases for the 'Product Catalog (Categories, Search, Compare)' Module

#### 1. Test Case ID: TC001
**Description:** Verify that the product categories are displayed correctly when accessing the main page.

**Pre-Conditions:**
- The OpenCart store is running with default or custom categories configured.
- User has access to the store front end.

**Step-by-Step Actions:**
1. Navigate to the home page of the OpenCart store.
2. Observe the category menu or sidebar.

**Expected Results:**
- All categories are listed as expected.
- Each category link navigates to its respective products page.
- Category names are displayed accurately.
- Categories are organized hierarchically if applicable.

---

#### 2. Test Case ID: TC002
**Description:** Verify that clicking on a category redirects to the correct products list page.

**Pre-Conditions:**
- A specific category exists with at least one product.
- User has access to the store front end.

**Step-by-Step Actions:**
1. Navigate to the home page.
2. Click on a specific category from the category menu or sidebar.
3. Observe the URL in the browser's address bar.
4. Scroll through the list of products.

**Expected Results:**
- The URL reflects the selected category path.
- The page displays products associated with the selected category.
- Products are sorted according to the default settings (e.g., newest first).

---

#### 3. Test Case ID: TC003
**Description:** Verify that the search functionality works correctly.

**Pre-Conditions:**
- At least one product exists in the store.
- User has access to the store front end.

**Step-by-Step Actions:**
1. Navigate to the home page.
2. Enter keywords into the search box.
3. Click the search button.
4. Observe the results list.

**Expected Results:**
- The search results display products matching the entered keywords.
- Results are sorted according to relevance.
- If no matches are found, an appropriate message is displayed.

---

#### 4. Test Case ID: TC004
**Description:** Verify that the compare feature allows users to add multiple products for comparison.

**Pre-Conditions:**
- Multiple products exist in the store.
- User has access to the store front end.

**Step-by-Step Actions:**
1. Navigate to the products list page.
2. Select two or more products.
3. Click the "Add to Compare" button next to each selected product.
4. Access the "Compare" page via the top navigation menu or footer.

**Expected Results:**
- Selected products appear in the compare table.
- Users can view detailed information about each product side by side.
- Products can be removed from the compare list using the remove button.

---

#### 5. Test Case ID: TC005
**Description:** Verify that the compare feature limits the number of products that can be compared.

**Pre-Conditions:**
- Multiple products exist in the store.
- User has access to the store front end.

**Step-by-Step Actions:**
1. Navigate to the products list page.
2. Select three products.
3. Attempt to click the "Add to Compare" button for a fourth product.
4. Observe the system response.

**Expected Results:**
- The system prevents adding more than the maximum allowed number of products (usually 4).
- An appropriate error message is displayed indicating the limit has been reached.

---

#### 6. Test Case ID: TC006
**Description:** Verify that the search results respect pagination.

**Pre-Conditions:**
- There are more products than can fit on a single page.
- User has access to the store front end.

**Step-by-Step Actions:**
1. Navigate to the home page.
2. Enter keywords into the search box and perform a search.
3. Observe the total number of search results.
4. Click on the next page link.

**Expected Results:**
- The second page displays the remaining search results.
- Pagination controls (next/previous) function correctly.
- Each page shows the correct subset of search results.

---

#### 7. Test Case ID: TC007
**Description:** Verify that sorting options work correctly for product lists.

**Pre-Conditions:**
- At least one product exists in the store.
- User has access to the store front end.

**Step-by-Step Actions:**
1. Navigate to a products list page.
2. Click on different sorting options (e.g., price low to high, rating).
3. Observe the order of products on the page.

**Expected Results:**
- Products are re-sorted according to the selected option.
- Sorting persists across pages if pagination is used.
- Default sorting option is applied upon initial load.

---

#### 8. Test Case ID: TC008
**Description:** Verify that filtering options work correctly for product lists.

**Pre-Conditions:**
- At least one product exists in the store.
- User has access to the store front end.

**Step-by-Step Actions:**
1. Navigate to a products list page.
2. Apply filter criteria (e.g., price range, brand).
3. Observe the filtered list of products.

**Expected Results:**
- Only products matching the applied filters are displayed.
- Filters persist across pages if pagination is used.
- Filter criteria can be cleared or reset.

---

#### 9. Test Case ID: TC009
**Description:** Verify that product details page displays all necessary information.

**Pre-Conditions:**
- A specific product exists in the store.
- User has access to the store front end.

**Step-by-Step Actions:**
1. Navigate to the products list page.
2. Click on a product to open its detail page.
3. Observe the product information displayed.

**Expected Results:**
- Product name is displayed prominently.
- Product description is provided.
- Price and availability status are shown.
- Add to cart and compare buttons are present.
- Product images are displayed (if available).

---

#### 10. Test Case ID: TC010
**Description:** Verify that the compare feature handles products with different prices.

**Pre-Steps Conditions:**
- Two products with different prices exist in the store.
- User has access to the store front end.

**Step-by-Step Actions:**
1. Navigate to the products list page.
2. Select both products for comparison.
3. Access the "Compare" page.
4. Observe the price comparison section.

**Expected Results:**
- Prices of both products are displayed.
- The difference between prices is highlighted.
- Comparison includes other relevant attributes like rating, reviews, etc.

---

These test cases cover various aspects of the product catalog module, including category display, search functionality, compare feature, pagination, sorting, filtering, and product detail page. They should help ensure that the module functions correctly under normal conditions and edge cases.

## MODULE: Admin Dashboard (Settings, Analytics)
---
Certainly! To generate comprehensive low-level manual test cases for the 'Admin Dashboard (Settings, Analytics)' module in OpenCart, we need to consider both functional and edge cases. Below are the test cases along with the corresponding descriptions, pre-conditions, step-by-step actions, and expected results.

### Test Case 1: Verify Login Functionality
**Test ID:** TC_001

**Description:** This test case checks whether the admin can successfully log in using valid credentials.

**Pre-Conditions:**
1. The OpenCart admin panel is accessible.
2. The admin username and password are known.

**Step-by-Step Actions:**
1. Launch the browser and navigate to the OpenCart admin URL.
2. Enter the valid admin username in the username field.
3. Enter the valid admin password in the password field.
4. Click on the "Login" button.

**Expected Results:**
1. The user should be redirected to the admin dashboard.
2. A success message indicating successful login should be displayed.

### Test Case 2: Verify Invalid Username Login
**Test ID:** TC_002

**Description:** This test case checks whether the system prevents access with an invalid username.

**Pre-Conditions:**
1. The OpenCart admin panel is accessible.
2. An incorrect admin username is known.

**Step-by-Step Actions:**
1. Launch the browser and navigate to the OpenCart admin URL.
2. Enter an incorrect admin username in the username field.
3. Enter the correct admin password in the password field.
4. Click on the "Login" button.

**Expected Results:**
1. The user should stay on the login page.
2. An error message indicating invalid username should be displayed.

### Test Case 3: Verify Invalid Password Login
**Test ID:** TC_003

**Description:** This test case checks whether the system prevents access with an invalid password.

**Pre-Conditions:**
1. The OpenCart admin panel is accessible.
2. An incorrect admin password is known.

**Step-by-Step Actions:**
1. Launch the browser and navigate to the OpenCart admin URL.
2. Enter the correct admin username in the username field.
3. Enter an incorrect admin password in the password field.
4. Click on the "Login" button.

**Expected Results:**
1. The user should stay on the login page.
2. An error message indicating invalid password should be displayed.

### Test Case 4: Verify Logout Functionality
**Test ID:** TC_004

**Description:** This test case checks whether the admin can successfully log out from the dashboard.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.

**Step-by-Step Actions:**
1. Navigate to the admin dashboard.
2. Click on the "Logout" button.

**Expected Results:**
1. The user should be redirected to the login page.
2. A logout confirmation message should be displayed.

### Test Case 5: Verify Access to Settings Page
**Test ID:** TC_005

**Description:** This test case checks whether the admin can access the settings page.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.

**Step-by-Step Actions:**
1. Navigate to the admin dashboard.
2. Click on the "System" menu.
3. Click on the "Settings" sub-menu item.

**Expected Results:**
1. The settings page should be displayed.
2. The page should contain sections for general settings, store information, payment settings, etc.

### Test Case 6: Verify Edit Store Information
**Test ID:** TC_006

**Description:** This test case checks whether the admin can edit store information.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The settings page is accessible.

**Step-by-Step Actions:**
1. Navigate to the settings page.
2. Locate the "Store Information" section.
3. Modify the store name, address, phone number, etc.
4. Click on the "Save" button.

**Expected Results:**
1. The store information should be updated in the database.
2. A success message indicating successful update should be displayed.

### Test Case 7: Verify Add New User
**Test ID:** TC_007

**Description:** This test case checks whether the admin can add a new user.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The users page is accessible.

**Step-by-Step Actions:**
1. Navigate to the users page.
2. Click on the "Add New User" button.
3. Fill in the required fields: username, email, password, group, status, etc.
4. Click on the "Save" button.

**Expected Results:**
1. The new user should be added to the database.
2. A success message indicating successful addition should be displayed.

### Test Case 8: Verify Edit Existing User
**Test ID:** TC_008

**Description:** This test case checks whether the admin can edit an existing user.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The users page is accessible.
3. There is at least one existing user.

**Step-by-Step Actions:**
1. Navigate to the users page.
2. Select an existing user and click on the "Edit" button.
3. Modify the user's details: username, email, password, group, status, etc.
4. Click on the "Save" button.

**Expected Results:**
1. The selected user's details should be updated in the database.
2. A success message indicating successful update should be displayed.

### Test Case 9: Verify Delete User
**Test ID:** TC_009

**Description:** This test case checks whether the admin can delete an existing user.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The users page is accessible.
3. There is at least one existing user.

**Step-by-Step Actions:**
1. Navigate to the users page.
2. Select an existing user and click on the "Delete" button.
3. Confirm the deletion.

**Expected Results:**
1. The selected user should be removed from the database.
2. A success message indicating successful deletion should be displayed.

### Test Case 10: Verify View Analytics Reports
**Test ID:** TC_010

**Description:** This test case checks whether the admin can view analytics reports.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Review the available reports such as sales report, order report, customer report, etc.

**Expected Results:**
1. The analytics reports should be displayed.
2. The reports should provide accurate data about sales, orders, customers, etc.

### Test Case 11: Verify Export Analytics Report
**Test ID:** TC_011

**Description:** This test case checks whether the admin can export analytics reports.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.
3. At least one report is generated.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Select a report to export.
3. Click on the "Export" button.
4. Choose the desired format (CSV, PDF, Excel).

**Expected Results:**
1. The selected report should be exported in the chosen format.
2. The exported file should contain accurate data from the selected report.

### Test Case 12: Verify Print Analytics Report
**Test ID:** TC_012

**Description:** This test case checks whether the admin can print analytics reports.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.
3. At least one report is generated.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Select a report to print.
3. Click on the "Print" button.

**Expected Results:**
1. The selected report should open in a printable format.
2. The printed report should contain accurate data from the selected report.

### Test Case 13: Verify Filter Analytics Reports
**Test ID:** TC_013

**Description:** This test case checks whether the admin can filter analytics reports.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.
3. At least one report is generated.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Use the filters to narrow down the report data (e.g., date range, product category).
3. Apply the filters.

**Expected Results:**
1. The report should display filtered data based on the applied filters.
2. The filtered data should accurately reflect the selected criteria.

### Test Case 14: Verify Clear Analytics Filters
**Test ID:** TC_014

**Description:** This test case checks whether the admin can clear analytics filters.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.
3. The filters have been applied to the report.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Apply filters to the report.
3. Click on the "Clear" button.

**Expected Results:**
1. The report should reset to its default view without any applied filters.
2. The report should display all data again.

### Test Case 15: Verify View Sales Report
**Test ID:** TC_015

**Description:** This test case checks whether the admin can view the sales report.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Click on the "Sales Report" tab.
3. Review the sales data.

**Expected Results:**
1. The sales report should be displayed.
2. The report should show details such as total sales, top-selling products, etc.

### Test Case 16: Verify View Order Report
**Test ID:** TC_016

**Description:** This test case checks whether the admin can view the order report.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Click on the "Order Report" tab.
3. Review the order data.

**Expected Results:**
1. The order report should be displayed.
2. The report should show details such as total orders, completed orders, pending orders, etc.

### Test Case 17: Verify View Customer Report
**Test ID:** TC_017

**Description:** This test case checks whether the admin can view the customer report.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Click on the "Customer Report" tab.
3. Review the customer data.

**Expected Results:**
1. The customer report should be displayed.
2. The report should show details such as total customers, active customers, inactive customers, etc.

### Test Case 18: Verify View Product Report
**Test ID:** TC_018

**Description:** This test case checks whether the admin can view the product report.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Click on the "Product Report" tab.
3. Review the product data.

**Expected Results:**
1. The product report should be displayed.
2. The report should show details such as total products, best-selling products, unpopular products, etc.

### Test Case 19: Verify View Coupon Report
**Test ID:** TC_019

**Description:** This test case checks whether the admin can view the coupon report.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Click on the "Coupon Report" tab.
3. Review the coupon data.

**Expected Results:**
1. The coupon report should be displayed.
2. The report should show details such as total coupons, redeemed coupons, unused coupons, etc.

### Test Case 20: Verify View Return Report
**Test ID:** TC_020

**Description:** This test case checks whether the admin can view the return report.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Click on the "Return Report" tab.
3. Review the return data.

**Expected Results:**
1. The return report should be displayed.
2. The report should show details such as total returns, resolved returns, unresolved returns, etc.

### Test Case 21: Verify View Inventory Report
**Test ID:** TC_021

**Description:** This test case checks whether the admin can view the inventory report.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Click on the "Inventory Report" tab.
3. Review the inventory data.

**Expected Results:**
1. The inventory report should be displayed.
2. The report should show details such as total stock, low stock, out-of-stock items, etc.

### Test Case 22: Verify View Traffic Sources Report
**Test ID:** TC_022

**Description:** This test case checks whether the admin can view the traffic sources report.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Click on the "Traffic Sources Report" tab.
3. Review the traffic source data.

**Expected Results:**
1. The traffic sources report should be displayed.
2. The report should show details such as organic traffic, direct traffic, referral traffic, etc.

### Test Case 23: Verify View Referral Report
**Test ID:** TC_023

**Description:** This test case checks whether the admin can view the referral report.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Click on the "Referral Report" tab.
3. Review the referral data.

**Expected Results:**
1. The referral report should be displayed.
2. The report should show details such as top referrers, referrals per source, etc.

### Test Case 24: Verify View Abandoned Cart Report
**Test ID:** TC_024

**Description:** This test case checks whether the admin can view the abandoned cart report.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Click on the "Abandoned Cart Report" tab.
3. Review the abandoned cart data.

**Expected Results:**
1. The abandoned cart report should be displayed.
2. The report should show details such as abandoned carts, cart abandonment rate, average cart value, etc.

### Test Case 25: Verify View Conversion Rate Report
**Test ID:** TC_025

**Description:** This test case checks whether the admin can view the conversion rate report.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Click on the "Conversion Rate Report" tab.
3. Review the conversion rate data.

**Expected Results:**
1. The conversion rate report should be displayed.
2. The report should show details such as total conversions, conversion rate percentage, conversion rate by source, etc.

### Test Case 26: Verify View Average Order Value Report
**Test ID:** TC_026

**Description:** This test case checks whether the admin can view the average order value report.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Click on the "Average Order Value Report" tab.
3. Review the average order value data.

**Expected Results:**
1. The average order value report should be displayed.
2. The report should show details such as total average order value, average order value by month, average order value by product, etc.

### Test Case 27: Verify View Customer Lifetime Value Report
**Test ID:** TC_027

**Description:** This test case checks whether the admin can view the customer lifetime value report.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Click on the "Customer Lifetime Value Report" tab.
3. Review the customer lifetime value data.

**Expected Results:**
1. The customer lifetime value report should be displayed.
2. The report should show details such as total customer lifetime value, CLV by customer, CLV by product, etc.

### Test Case 28: Verify View Customer Acquisition Cost Report
**Test ID:** TC_028

**Description:** This test case checks whether the admin can view the customer acquisition cost report.

**Pre-Conditions:**
1. The admin is logged into the OpenCart admin dashboard.
2. The analytics page is accessible.

**Step-by-Step Actions:**
1. Navigate to the analytics page.
2. Click on the "Customer Acquisition Cost Report" tab.
3. Review the customer acquisition cost data.

**Expected Results:**
1. The customer acquisition cost report should be displayed.
2. The report should show details such as total customer acquisition cost, CAC by channel, CAC by product, etc.

### Test Case 29: Verify View Marketing Campaigns Report
**Test ID

## MODULE: Inventory Management
---
**Low-Level Manual Test Cases for the 'Inventory Management' Module**

### Test Case 1: Add Product with Valid Data

**Test ID:** TC001

**Description:** Verify that a product can be added successfully using valid data.

**Pre-conditions:**
1. The inventory management module is enabled.
2. The user has administrative privileges.

**Step-by-Step Actions:**
1. Log in as an administrator.
2. Navigate to the "Catalog" menu.
3. Click on "Products".
4. Click on the "Add Product" button.
5. Fill out the following fields with valid data:
   - Name: "Laptop"
   - Model: "LPT123"
   - Price: "$999.99"
   - Quantity: "10"
   - Status: "Enabled"
6. Click on the "Save" button.

**Expected Results:**
1. The product should be added successfully without any errors.
2. The product details (Name, Model, Price, Quantity, Status) should match the input values.
3. A success message should appear indicating that the product has been added.

### Test Case 2: Edit Product with Valid Data

**Test ID:** TC002

**Description:** Verify that a product can be edited successfully using valid data.

**Pre-conditions:**
1. A product named "Laptop" exists in the inventory.
2. The inventory management module is enabled.
3. The user has administrative privileges.

**Step-by-Step Actions:**
1. Log in as an administrator.
2. Navigate to the "Catalog" menu.
3. Click on "Products".
4. Find the product "Laptop" and click on its edit icon.
5. Update the following fields with valid data:
   - Price: "$1,299.99"
   - Quantity: "5"
6. Click on the "Save" button.

**Expected Results:**
1. The product should be updated successfully without any errors.
2. The updated product details (Price, Quantity) should match the new input values.
3. A success message should appear indicating that the product has been updated.

### Test Case 3: Delete Product

**Test ID:** TC003

**Description:** Verify that a product can be deleted successfully.

**Pre-conditions:**
1. A product named "Laptop" exists in the inventory.
2. The inventory management module is enabled.
3. The user has administrative privileges.

**Step-by-Step Actions:**
1. Log in as an administrator.
2. Navigate to the "Catalog" menu.
3. Click on "Products".
4. Find the product "Laptop" and click on its delete icon.
5. Confirm the deletion by clicking on the "Confirm" button.

**Expected Results:**
1. The product should be deleted successfully without any errors.
2. The product should no longer appear in the list of products.
3. A success message should appear indicating that the product has been deleted.

### Test Case 4: Search for a Product

**Test ID:** TC004

**Description:** Verify that a product can be searched for successfully.

**Pre-conditions:**
1. A product named "Laptop" exists in the inventory.
2. The inventory management module is enabled.
3. The user has administrative privileges.

**Step-by-Step Actions:**
1. Log in as an administrator.
2. Navigate to the "Catalog" menu.
3. Click on "Products".
4. Enter "Laptop" in the search box.
5. Press the "Search" button.

**Expected Results:**
1. The product "Laptop" should appear in the search results.
2. The search results should display all relevant information about the product.

### Test Case 5: Filter Products by Category

**Test ID:** TC005

**Description:** Verify that products can be filtered by category.

**Pre-conditions:**
1. Products are categorized under different categories.
2. The inventory management module is enabled.
3. The user has administrative privileges.

**Step-by-Step Actions:**
1. Log in as an administrator.
2. Navigate to the "Catalog" menu.
3. Click on "Products".
4. Select a category from the filter options.
5. Apply the filter.

**Expected Results:**
1. Only products belonging to the selected category should be displayed.
2. The filtered products should match the expected criteria.

### Test Case 6: Sort Products by Price

**Test ID:** TC006

**Description:** Verify that products can be sorted by price.

**Pre-conditions:**
1. Products have prices assigned.
2. The inventory management module is enabled.
3. The user has administrative privileges.

**Step-by-Step Actions:**
1. Log in as an administrator.
2. Navigate to the "Catalog" menu.
3. Click on "Products".
4. Select "Sort by Price" from the sorting options.
5. Apply the sort.

**Expected Results:**
1. Products should be displayed in ascending or descending order of their prices.
2. The sorted products should match the expected order.

### Test Case 7: View Product Details

**Test ID:** TC007

**Description:** Verify that product details can be viewed successfully.

**Pre-conditions:**
1. A product named "Laptop" exists in the inventory.
2. The inventory management module is enabled.
3. The user has access to the product details page.

**Step-by-Step Actions:**
1. Log in as an authorized user.
2. Navigate to the product listing page.
3. Find the product "Laptop" and click on its view link.
4. Review the product details.

**Expected Results:**
1. The product details page should display all relevant information about the product.
2. The product details should include name, model, price, quantity, description, etc.

### Test Case 8: Check Out of Stock Products

**Test ID:** TC008

**Description:** Verify that products marked as out of stock cannot be purchased.

**Pre-Condition:**
1. A product named "Laptop" has a quantity of 0.
2. The inventory management module is enabled.
3. The user has access to the checkout process.

**Step-by-Step Actions:**
1. Log in as an authorized user.
2. Add the product "Laptop" to the shopping cart.
3. Attempt to proceed to checkout.

**Expected Results:**
1. The product "Laptop" should not be available for purchase due to being out of stock.
2. An error message should appear indicating that the product is currently unavailable.

### Test Case 9: Import Products Using CSV File

**Test ID:** TC009

**Description:** Verify that products can be imported successfully using a CSV file.

**Pre-conditions:**
1. The inventory management module is enabled.
2. The user has administrative privileges.
3. A CSV file containing product data is available.

**Step-by-Step Actions:**
1. Log in as an administrator.
2. Navigate to the "Catalog" menu.
3. Click on "Products".
4. Click on the "Import" button.
5. Upload the CSV file.
6. Click on the "Start Import" button.

**Expected Results:**
1. The products listed in the CSV file should be imported successfully.
2. Each product's details should match the corresponding entries in the CSV file.
3. A success message should appear indicating that the import was successful.

### Test Case 10: Export Products to CSV File

**Test ID:** TC010

**Description:** Verify that products can be exported successfully to a CSV file.

**Pre-conditions:**
1. There are multiple products in the inventory.
2. The inventory management module is enabled.
3. The user has administrative privileges.

**Step-by-Step Actions:**
1. Log in as an administrator.
2. Navigate to the "Catalog" menu.
3. Click on "Products".
4. Click on the "Export" button.
5. Select the desired export format (CSV).
6. Click on the "Start Export" button.

**Expected Results:**
1. A CSV file containing the product data should be downloaded.
2. The CSV file should include all relevant product details such as name, model, price, quantity, etc.
3. The CSV file should be formatted correctly according to industry standards.

### Test Case 11: Handle Large Number of Products

**Test ID:** TC011

**Description:** Verify that the system handles large numbers of products efficiently.

**Pre-conditions:**
1. The inventory contains over 10,000 products.
2. The inventory management module is enabled.
3. The server resources are sufficient.

**Step-by-Step Actions:**
1. Log in as an administrator.
2. Navigate to the "Catalog" menu.
3. Click on "Products".
4. Perform various operations such as searching, filtering, and sorting.

**Expected Results:**
1. The system should handle large numbers of products efficiently without performance degradation.
2. All operations should complete within acceptable time limits.
3. The system should remain responsive and stable during high-load conditions.

### Test Case 12: Handle Concurrent User Access

**Test ID:** TC012

**Description:** Verify that the system handles concurrent user access effectively.

**Pre-conditions:**
1. Multiple users are logged into the system simultaneously.
2. The inventory management module is enabled.
3. The server resources are sufficient.

**Step-by-Step Actions:**
1. Simulate multiple users accessing the product listing page concurrently.
2. Perform various operations such as adding products to the cart, editing product details, and deleting products.

**Expected Results:**
1. The system should handle concurrent user access without conflicts or errors.
2. Users should be able to perform operations simultaneously without interfering with each other.
3. The system should maintain data integrity and consistency across concurrent accesses.

### Test Case 13: Backup and Restore Inventory Data

**Test ID:** TC013

**Description:** Verify that inventory data can be backed up and restored successfully.

**Pre-conditions:**
1. The inventory contains multiple products.
2. The inventory management module is enabled.
3. The backup tool is accessible.

**Step-by-Step Actions:**
1. Log in as an administrator.
2. Navigate to the "System" menu.
3. Click on "Backup".
4. Choose the desired backup type (Full or Incremental).
5. Start the backup process.
6. Once the backup is complete, restore it to a different environment or backup location.

**Expected Results:**
1. The inventory data should be backed up successfully without any loss of information.
2. The restored inventory data should match the original data.
3. The restoration process should complete successfully without errors.

### Test Case 14: Validate Product Attributes

**Test ID:** TC014

**Description:** Verify that product attributes are validated correctly before saving.

**Pre-conditions:**
1. The inventory management module is enabled.
2. The user has administrative privileges.

**Step-by-Step Actions:**
1. Log in as an administrator.
2. Navigate to the "Catalog" menu.
3. Click on "Products".
4. Click on the "Add Product" button.
5. Fill out the required fields with invalid data (e.g., negative quantity, non-numeric price).
6. Click on the "Save" button.

**Expected Results:**
1. The system should validate the product attributes before saving.
2. Error messages should appear indicating the specific validation failures.
3. The product should not be saved until all validation errors are resolved.

### Test Case 15: Monitor System Logs During Operations

**Test ID:** TC015

**Description:** Verify that system logs capture relevant events during inventory management operations.

**Pre-conditions:**
1. The inventory management module is enabled.
2. The system logging feature is enabled.
3. Various inventory management operations are performed.

**Step-by-Step Actions:**
1. Perform various inventory management operations such as adding, editing, and deleting products.
2. Review the system logs after completing the operations.

**Expected Results:**
1. The system logs should capture all relevant events related to inventory management operations.
2. Each log entry should contain timestamp, operation type, affected product details, and any associated error messages.
3. The system logs should help in troubleshooting issues and auditing system activity.

These test cases cover a wide range of scenarios to ensure the robustness and reliability of the inventory management module in OpenCart. They address both functional and non-functional requirements, including edge cases and potential error handling.

## MODULE: API & Headless Modules
---
**Test Case 1:** Validate API endpoint availability

* **Test ID:** TC001
* **Description:** Verify the availability of the API endpoints required for the 'API & Headless Modules' module.
* **Pre-conditions:** Ensure that the API module is enabled in the OpenCart admin panel.
* **Step-by-Step Actions:**
    1. Log in to the OpenCart admin panel.
    2. Navigate to Extensions > Modules.
    3. Search for 'API & Headless Modules'.
    4. Click on the module name and ensure it is installed and enabled.
    5. Access the API documentation page via a web browser (e.g., http://localhost/opencart/index.php?route=extension/api/documentation).
* **Expected Results:** The API documentation page should load successfully without any errors or issues.

**Test Case 2:** Verify authentication token generation

* **Test ID:** TC002
* **Description:** Check that the system generates a valid authentication token upon successful login.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a POST request to the /index.php?route=api/login endpoint.
    2. In the request body, include the username and password in JSON format.
    3. Send the request.
* **Expected Results:** A valid authentication token should be returned in the response. The status code should be 200 OK.

**Test Case 3:** Validate product retrieval

* **Test ID:** TC003
* **Description:** Confirm that products can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are products available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/product endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of products should be returned in the response. The status code should be 200 OK.

**Test Case 4:** Verify product creation

* **Test ID:** TC004
* **Description:** Check that a new product can be created through the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a POST request to the /index.php?route=api/product/insert endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. In the request body, include the product details in JSON format.
    4. Send the request.
* **Expected Results:** A confirmation message indicating successful product creation should be returned in the response. The status code should be 200 OK.

**Test Case 5:** Validate product update

* **Test ID:** TC005
* **Description:** Check that an existing product can be updated through the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there is at least one product available for updating.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a PUT request to the /index.php?route=api/product/update/{product_id} endpoint.
    2. Replace {product_id} with the actual product ID.
    3. Add the authentication token obtained from TC002 as a header in the request.
    4. In the request body, include the updated product details in JSON format.
    5. Send the request.
* **Expected Results:** A confirmation message indicating successful product update should be returned in the response. The status code should be 200 OK.

**Test Case 6:** Verify product deletion

* **Test ID:** TC006
* **Description:** Check that an existing product can be deleted through the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there is at least one product available for deletion.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a DELETE request to the /index.php?route=api/product/delete/{product_id} endpoint.
    2. Replace {product_id} with the actual product ID.
    3. Add the authentication token obtained from TC002 as a header in the request.
    4. Send the request.
* **Expected Results:** A confirmation message indicating successful product deletion should be returned in the response. The status code should be 200 OK.

**Test Case 7:** Validate order retrieval

* **Test ID:** TC007
* **Description:** Confirm that orders can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are orders available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/order endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of orders should be returned in the response. The status code should be 200 OK.

**Test Case 8:** Verify customer retrieval

* **Test ID:** TC008
* **Description:** Confirm that customers can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are customers available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/customer endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of customers should be returned in the response. The status code should be 200 OK.

**Test Case 9:** Verify category retrieval

* **Test ID:** TC009
* **Description:** Confirm that categories can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are categories available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/category endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of categories should be returned in the response. The status code should be 200 OK.

**Test Case 10:** Verify review retrieval

* **Test ID:** TC010
* **Description:** Confirm that reviews can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are reviews available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/review endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of reviews should be returned in the response. The status code should be 200 OK.

**Test Case 11:** Verify coupon retrieval

* **Test ID:** TC011
* **Description:** Confirm that coupons can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are coupons available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/coupon endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of coupons should be returned in the response. The status code should be 200 OK.

**Test Case 12:** Verify voucher retrieval

* **Test ID:** TC012
* **Description:** Confirm that vouchers can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are vouchers available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/voucher endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of vouchers should be returned in the response. The status code should be 200 OK.

**Test Case 13:** Verify newsletter subscription retrieval

* **Test ID:** TC013
* **Description:** Confirm that newsletter subscriptions can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are newsletter subscribers available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/newsletter/endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of newsletter subscribers should be returned in the response. The status code should be 200 OK.

**Test Case 14:** Verify manufacturer retrieval

* **Test ID:** TC014
* **Description:** Confirm that manufacturers can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are manufacturers available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/manufacturer endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of manufacturers should be returned in the response. The status code should be 200 OK.

**Test Case 15:** Verify information retrieval

* **Test ID:** TC015
* **Description:** Confirm that information pages can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are information pages available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/information endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of information pages should be returned in the response. The status code should be 200 OK.

**Test Case 16:** Verify blog post retrieval

* **Test ID:** TC016
* **Description:** Confirm that blog posts can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are blog posts available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/blog/post endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of blog posts should be returned in the response. The status code should be 200 OK.

**Test Case 17:** Verify blog comment retrieval

* **Test ID:** TC017
* **Description:** Confirm that blog comments can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are blog comments available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/blog/comment endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of blog comments should be returned in the response. The status code should be 200 OK.

**Test Case 18:** Verify banner retrieval

* **Test ID:** TC018
* **Description:** Confirm that banners can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are banners available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/banner endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of banners should be returned in the response. The status code should be 200 OK.

**Test Case 19:** Verify slideshow retrieval

* **Test ID:** TC019
* **Description:** Confirm that slideshows can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are slideshows available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/slideshow endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of slideshows should be returned in the response. The status code should be 200 OK.

**Test Case 20:** Verify language retrieval

* **Test ID:** TC020
* **Description:** Confirm that languages can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are languages available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/language endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of languages should be returned in the response. The status code should be 200 OK.

**Test Case 21:** Verify currency retrieval

* **Test ID:** TC021
* **Description:** Confirm that currencies can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are currencies available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/currency endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of currencies should be returned in the response. The status code should be 200 OK.

**Test Case 22:** Verify country retrieval

* **Test ID:** TC022
* **Description:** Confirm that countries can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are countries available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/country endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of countries should be returned in the response. The status code should be 200 OK.

**Test Case 23:** Verify zone retrieval

* **Test ID:** TC023
* **Description:** Confirm that zones can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are zones available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/zone endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of zones should be returned in the response. The status code should be 200 OK.

**Test Case 24:** Verify tax class retrieval

* **Test ID:** TC024
* **Description:** Confirm that tax classes can be retrieved from the API using a valid authentication token.
* **Pre-Conditions:** Ensure that the API module is enabled and configured with the correct credentials, and that there are tax classes available in the store.
* **Step-by-Step Actions:**
    1. Use a tool like Postman to send a GET request to the /index.php?route=api/tax_class endpoint.
    2. Add the authentication token obtained from TC002 as a header in the request.
    3. Send the request.
* **Expected Results:** A list of tax classes should be returned in the response. The status code should be

## MODULE: Coupon and Discount System
---
### Detailed Document: Low-Level Manual Test Cases for the 'Coupon and Discount System' Module

#### Test Case 1: Applying a Valid Coupon Code
**Test ID:** TC_001  
**Description:** Verify that a valid coupon code can be applied successfully during checkout.  
**Pre-Conditions:**  
1. A user is logged in with an active account.  
2. The shopping cart contains at least one product.  
3. A valid coupon code exists in the system.  

**Step-by-Step Actions:**  
1. Navigate to the shopping cart page.  
2. Click on the "Checkout" button.  
3. On the payment information page, enter the valid coupon code into the provided field.  
4. Click on the "Apply Coupon" button.  
5. Proceed through the checkout process until reaching the confirmation page.  

**Expected Results:**  
1. The coupon code should be displayed under the order summary section.  
2. The total amount should reflect the discount applied by the coupon.  
3. The user should receive a success message indicating that the coupon has been applied successfully.  

#### Test Case 2: Applying an Invalid Coupon Code
**Test ID:** TC_002  
**Description:** Verify that an invalid coupon code cannot be applied and results in an appropriate error message.  
**Pre-Conditions:**  
1. A user is logged in with an active account.  
2. The shopping cart contains at least one product.  

**Step-by-Step Actions:**  
1. Navigate to the shopping cart page.  
2. Click on the "Checkout" button.  
3. On the payment information page, enter an invalid coupon code into the provided field.  
4. Click on the "Apply Coupon" button.  
5. Attempt to proceed through the checkout process.  

**Expected Results:**  
1. An error message should be displayed indicating that the coupon code is invalid or expired.  
2. The total amount should remain unchanged.  
3. The user should not be able to proceed to the next step in the checkout process.  

#### Test Case 3: Removing a Coupon Code
**Test ID:** TC_003  
**Description:** Verify that a previously applied coupon code can be removed successfully.  
**Pre-Conditions:**  
1. A user is logged in with an active account.  
2. The shopping cart contains at least one product.  
3. A valid coupon code has been applied during checkout.  

**Step-by-Step Actions:**  
1. Navigate to the shopping cart page.  
2. Click on the "Checkout" button.  
3. On the payment information page, remove the applied coupon code by clicking on the "Remove Coupon" link.  
4. Proceed through the checkout process until reaching the confirmation page.  

**Expected Results:**  
1. The coupon code should no longer be displayed under the order summary section.  
2. The total amount should revert to its original value without any discounts.  
3. The user should receive a success message indicating that the coupon has been removed successfully.  

#### Test Case 4: Coupon Expiry Date
**Test ID:** TC_004  
**Description:** Verify that a coupon code becomes inactive once it expires.  
**Pre-Conditions:**  
1. A user is logged in with an active account.  
2. The shopping cart contains at least one product.  
3. An expired coupon code exists in the system.  

**Step-by-Step Actions:**  
1. Navigate to the shopping cart page.  
2. Click on the "Checkout" button.  
3. On the payment information page, enter the expired coupon code into the provided field.  
4. Click on the "Apply Coupon" button.  
5. Attempt to proceed through the checkout process.  

**Expected Results:**  
1. An error message should be displayed indicating that the coupon code has expired.  
2. The total amount should remain unchanged.  
3. The user should not be able to proceed to the next step in the checkout process.  

#### Test Case 5: Multiple Coupon Applications
**Test ID:** TC_005  
**Description:** Verify that multiple coupon codes can be applied simultaneously.  
**Pre-Conditions:**  
1. A user is logged in with an active account.  
2. The shopping cart contains at least one product.  
3. Two valid coupon codes exist in the system.  

**Step-by-Step Actions:**  
1. Navigate to the shopping cart page.  
2. Click on the "Checkout" button.  
3. On the payment information page, enter the first valid coupon code into the provided field.  
4. Click on the "Apply Coupon" button.  
5. Enter the second valid coupon code into the provided field.  
6. Click on the "Apply Coupon" button.  
7. Proceed through the checkout process until reaching the confirmation page.  

**Expected Results:**  
1. Both coupon codes should be displayed under the order summary section.  
2. The total amount should reflect the combined discounts applied by both coupons.  
3. The user should receive a success message indicating that both coupons have been applied successfully.  

#### Test Case 6: Coupon Restrictions
**Test ID:** TC_006  
**Description:** Verify that coupon restrictions such as minimum purchase amount are enforced.  
**Pre-Conditions:**  
1. A user is logged in with an active account.  
2. The shopping cart contains products totaling less than the minimum required for the coupon.  
3. A valid coupon code with a minimum purchase requirement exists in the system.  

**Step-by-Step Actions:**  
1. Navigate to the shopping cart page.  
2. Click on the "Checkout" button.  
3. On the payment information page, enter the valid coupon code into the provided field.  
4. Click on the "Apply Coupon" button.  
5. Attempt to proceed through the checkout process.  

**Expected Results:**  
1. An error message should be displayed indicating that the minimum purchase amount requirement is not met.  
2. The total amount should remain unchanged.  
3. The user should not be able to proceed to the next step in the checkout process.  

#### Test Case 7: Coupon Application During Guest Checkout
**Test ID:** TC_007  
**Description:** Verify that a guest user can apply a valid coupon code during checkout.  
**Pre-Conditions:**  
1. A guest user is logged in.  
2. The shopping cart contains at least one product.  
3. A valid coupon code exists in the system.  

**Step-by-Step Actions:**  
1. Navigate to the shopping cart page.  
2. Click on the "Checkout" button.  
3. On the payment information page, enter the valid coupon code into the provided field.  
4. Click on the "Apply Coupon" button.  
5. Proceed through the checkout process until reaching the confirmation page.  

**Expected Results:**  
1. The coupon code should be displayed under the order summary section.  
2. The total amount should reflect the discount applied by the coupon.  
3. The guest user should receive a success message indicating that the coupon has been applied successfully.  

#### Test Case 8: Coupon Application with Free Shipping
**Test ID:** TC_008  
**Description:** Verify that a coupon code granting free shipping works correctly during checkout.  
**Pre-Conditions:**  
1. A user is logged in with an active account.  
2. The shopping cart contains at least one product.  
3. A valid coupon code granting free shipping exists in the system.  

**Step-by-Step Actions:**  
1. Navigate to the shopping cart page.  
2. Click on the "Checkout" button.  
3. On the payment information page, enter the valid coupon code into the provided field.  
4. Click on the "Apply Coupon" button.  
5. Proceed through the checkout process until reaching the confirmation page.  

**Expected Results:**  
1. The coupon code should be displayed under the order summary section.  
2. The total amount should reflect the discount applied by the coupon.  
3. Free shipping should be indicated in the order summary.  
4. The user should receive a success message indicating that the coupon has been applied successfully.  

#### Test Case 9: Coupon Application with Minimum Order Value
**Test ID:** TC_009  
**Description:** Verify that a coupon code requiring a minimum order value works correctly during checkout.  
**Pre-Conditions:**  
1. A user is logged in with an active account.  
2. The shopping cart contains products totaling exactly the minimum required for the coupon.  
3. A valid coupon code requiring a minimum order value exists in the system.  

**Step-by-Step Actions:**  
1. Navigate to the shopping cart page.  
2. Click on the "Checkout" button.  
3. On the payment information page, enter the valid coupon code into the provided field.  
4. Click on the "Apply Coupon" button.  
5. Proceed through the checkout process until reaching the confirmation page.  

**Expected Results:**  
1. The coupon code should be displayed under the order summary section.  
2. The total amount should reflect the discount applied by the coupon.  
3. The user should receive a success message indicating that the coupon has been applied successfully.  

#### Test Case 10: Coupon Application with Maximum Order Value
**Test ID:** TC_010  
**Description:** Verify that a coupon code limiting the maximum order value works correctly during checkout.  
**Pre-Conditions:**  
1. A user is logged in with an active account.  
2. The shopping cart contains products totaling more than the maximum allowed by the coupon.  
3. A valid coupon code limiting the maximum order value exists in the system.  

**Step-by-Step Actions:**  
1. Navigate to the shopping cart page.  
2. Click on the "Checkout" button.  
3. On the payment information page, enter the valid coupon code into the provided field.  
4. Click on the "Apply Coupon" button.  
5. Attempt to proceed through the checkout process.  

**Expected Results:**  
1. An error message should be displayed indicating that the maximum order value limit has been exceeded.  
2. The total amount should remain unchanged.  
3. The user should not be able to proceed to the next step in the checkout process.  

#### Test Case 11: Coupon Application with Quantity Limits
**Test ID:** TC_011  
**Description:** Verify that a coupon code with quantity limits works correctly during checkout.  
**Pre-Conditions:**  
1. A user is logged in with an active account.  
2. The shopping cart contains products within the specified quantity limits for the coupon.  
3. A valid coupon code with quantity limits exists in the system.  

**Step-by-Step Actions:**  
1. Navigate to the shopping cart page.  
2. Click on the "Checkout" button.  
3. On the payment information page, enter the valid coupon code into the provided field.  
4. Click on the "Apply Coupon" button.  
5. Proceed through the checkout process until reaching the confirmation page.  

**Expected Results:**  
1. The coupon code should be displayed under the order summary section.  
2. The total amount should reflect the discount applied by the coupon.  
3. The user should receive a success message indicating that the coupon has been applied successfully.  

#### Test Case 12: Coupon Application with Different Product Categories
**Test ID:** TC_012  
**Description:** Verify that a coupon code targeting specific product categories works correctly during checkout.  
**Pre-Conditions:**  
1. A user is logged in with an active account.  
2. The shopping cart contains products from different categories, including those targeted by the coupon.  
3. A valid coupon code targeting specific product categories exists in the system.  

**Step-by-Step Actions:**  
1. Navigate to the shopping cart page.  
2. Click on the "Checkout" button.  
3. On the payment information page, enter the valid coupon code into the provided field.  
4. Click on the "Apply Coupon" button.  
5. Proceed through the checkout process until reaching the confirmation page.  

**Expected Results:**  
1. The coupon code should only be applicable to products within the targeted categories.  
2. The total amount should reflect the discount applied by the coupon only to eligible products.  
3. The user should receive a success message indicating that the coupon has been applied successfully.  

#### Test Case 13: Coupon Application with Specific Products Only
**Test ID:** TC_013  
**Description:** Verify that a coupon code applying only to specific products works correctly during checkout.  
**Pre-Conditions:**  
1. A user is logged in with an active account.  
2. The shopping cart contains products, including some targeted by the coupon.  
3. A valid coupon code applying only to specific products exists in the system.  

**Step-by-Step Actions:**  
1. Navigate to the shopping cart page.  
2. Click on the "Checkout" button.  
3. On the payment information page, enter the valid coupon code into the provided field.  
4. Click on the "Apply Coupon" button.  
5. Proceed through the checkout process until reaching the confirmation page.  

**Expected Results:**  
1. The coupon code should only be applicable to the specific products listed.  
2. The total amount should reflect the discount applied by the coupon only to the targeted products.  
3. The user should receive a success message indicating that the coupon has been applied successfully.  

#### Test Case 14: Coupon Application with Cart Subtotal Limit
**Test ID:** TC_014  
**Description:** Verify that a coupon code with a cart subtotal limit works correctly during checkout.  
**Pre-Conditions:**  
1. A user is logged in with an active account.  
2. The shopping cart contains products totaling less than the cart subtotal limit for the coupon.  
3. A valid coupon code with a cart subtotal limit exists in the system.  

**Step-by-Step Actions:**  
1. Navigate to the shopping cart page.  
2. Click on the "Checkout" button.  
3. On the payment information page, enter the valid coupon code into the provided field.  
4. Click on the "Apply Coupon" button.  
5. Attempt to proceed through the checkout process.  

**Expected Results:**  
1. An error message should be displayed indicating that the cart subtotal limit has not been met.  
2. The total amount should remain unchanged.  
3. The user should not be able to proceed to the next step in the checkout process.  

#### Test Case 15: Coupon Application with Exclusions
**Test ID:** TC_015  
**Description:** Verify that a coupon code with exclusions works correctly during checkout.  
**Pre-Conditions:**  
1. A user is logged in with an active account.  
2. The shopping cart contains products, including some excluded by the coupon.  
3. A valid coupon code with exclusions exists in the system.  

**Step-by-Step Actions:**  
1. Navigate to the shopping cart page.  
2. Click on the "Checkout" button.  
3. On the payment information page, enter the valid coupon code into the provided field.  
4. Click on the "Apply Coupon" button.  
5. Proceed through the checkout process until reaching the confirmation page.  

**Expected Results:**  
1. The coupon code should only be applicable to products not excluded.  
2. The total amount should reflect the discount applied by the coupon only to non-excluded products.  
3. The user should receive a success message indicating that the coupon has been applied successfully.  

#### Test Case 16: Coupon Application with Multiple Discounts
**Test ID:** TC_016  
**Description:** Verify that multiple coupons can be applied simultaneously with different types of discounts (e.g., percentage off and fixed amount).  
**Pre-Steps:**  
1. Create two different coupons with distinct types of discounts (e.g., one percentage off and another fixed amount).  
2. Ensure that these coupons do not conflict with each other's conditions.  

**Step-by-Step Actions:**  
1. Navigate to the shopping cart page.  
2. Click on the "Checkout" button.  
3. On the payment information page, enter the first coupon code into the provided field.  
4. Click on the "Apply Coupon" button.  
5. Enter the second coupon code into the provided field.  
6. Click on the "Apply Coupon" button.  
7. Proceed through the checkout process until reaching the confirmation page.  

**Expected Results:**  
1. Both coupon codes should be displayed under the order summary section.  
2. The total amount should reflect the combined discounts applied by both coupons, considering their types and interactions.  
3. The user should receive a success message indicating that both coupons have been applied successfully.  

#### Test Case 17: Coupon Application with Special Offers
**Test ID:** TC_017  
**Description:** Verify that special offers can be applied using coupon codes during checkout.  
**Pre-Conditions:**  
1. A user is logged in with an active account.  
2. The shopping cart contains at least one product.  
3. A valid special offer coupon code exists in the system.  

**Step-by-Step Actions:**  
1. Navigate to the shopping cart page.  
2. Click on the "Checkout" button.  
3. On the payment information page, enter the valid special offer coupon code into the provided field.  
4. Click on the "Apply Coupon" button.  
5. Proceed through the checkout process until reaching the confirmation page.  

**Expected Results:**  
1. The special offer details should be displayed under the order summary section.  
2. The total amount should reflect the special offer discount applied by the coupon.  
3. The user should receive a success message indicating that the special offer has been applied successfully.  

#### Test Case 18: Coupon Application with Time-based Promotions
**Test ID:** TC_018  
**Description:** Verify that time-based promotions can be applied using coupon codes during checkout.  
**Pre-Conditions:**  
1. A user is logged in with an active account.  
2. The shopping cart contains at least one product.  
3. A valid time-based promotion coupon code exists in the system.  
4. The current date and time must fall within the promotion period.  

**Step-by-Step Actions:**  
1. Navigate to the shopping cart page.  
2. Click on the "Checkout" button.  
3. On the payment information page, enter the valid time-based promotion coupon code into the provided field.  
4. Click on the "Apply Coupon" button.  
5. Proceed through the checkout process until reaching the confirmation page.  

**Expected Results:**  
1. The promotion details should be displayed under the order summary section.  
2. The total amount should reflect the promotion discount applied by the coupon.  
3. The user should receive a success message indicating that the promotion has been applied successfully

## MODULE: Error Handling & Validation
---
# Detailed Manual Test Cases for Error Handling & Validation Module in OpenCart

## Introduction
This document outlines a set of low-level manual test cases for the Error Handling & Validation module in the OpenCart platform. The goal is to comprehensively validate the functionality of the module by covering all possible edge cases and ensuring that it behaves as expected under various conditions.

## Table of Contents
1. **Test Case 1: Validate Error Handling for Missing File**
2. **Test Case 2: Validate Error Handling for Syntax Errors**
3. **Test Case 3: Validate Error Handling for Division by Zero**
4. **Test Case 4: Validate Error Handling for Invalid Input Types**
5. **Test Case 5: Validate Error Handling for Null Values**
6. **Test Case 6: Validate Error Handling for Undefined Variables**
7. **Test Case 7: Validate Error Handling for Out-of-Bounds Array Access**
8. **Test Case 8: Validate Error Handling for Resource Exhaustion**
9. **Test Case 9: Validate Error Handling for External Service Failures**
10. **Test Case 10: Validate Error Handling for Database Connection Issues**

---

## Test Case 1: Validate Error Handling for Missing File
### Test ID: TC_001
### Description: This test case verifies that the system correctly handles missing files and logs appropriate error messages.
### Pre-Conditions:
- OpenCart environment is fully installed and configured.
- The server has sufficient permissions to read files.

### Step-by-Step Actions:
1. Navigate to the root directory of the OpenCart installation.
2. Rename a critical file such as `index.php` or `admin/index.php`.
3. Attempt to access the renamed file through a web browser.

### Expected Results:
- The system should display a custom error page indicating that the file is missing.
- The error message should include details about the missing file, such as the filename and path.
- An error log should be generated containing the details of the missing file and the timestamp of the error.

---

## Test Case 2: Validate Error Handling for Syntax Errors
### Test ID: TC_002
### Description: This test case ensures that the system catches syntax errors and logs them appropriately.
### Pre-Conditions:
- OpenCart environment is fully installed and configured.
- The server has sufficient permissions to execute PHP scripts.

### Step-by-Step Actions:
1. Navigate to the root directory of the OpenCart installation.
2. Introduce a syntax error in a PHP script, such as adding an extra closing brace (`}`).
3. Save the changes and refresh the affected page in a web browser.

### Expected Results:
- The system should display a custom error page indicating a syntax error.
- The error message should include details about the syntax error, such as the line number and the type of error.
- An error log should be generated containing the details of the syntax error and the timestamp of the error.

---

## Test Case 3: Validate Error Handling for Division by Zero
### Test ID: TC_003
### Description: This test case checks that the system handles division by zero errors and logs them appropriately.
### Pre-Conditions:
- OpenCart environment is fully installed and configured.
- The server has sufficient permissions to execute PHP scripts.

### Step-by-Step Actions:
1. Navigate to a controller or model file where division operations might occur.
2. Modify the code to intentionally divide by zero, e.g., `$result = 10 / 0;`
3. Save the changes and refresh the affected page in a web browser.

### Expected Results:
- The system should display a custom error page indicating a division by zero error.
- The error message should include details about the division by zero, such as the line number and the type of error.
- An error log should be generated containing the details of the division by zero error and the timestamp of the error.

---

## Test Case 4: Validate Error Handling for Invalid Input Types
### Test ID: TC_004
### Description: This test case verifies that the system handles invalid input types and logs them appropriately.
### Pre-Conditions:
- OpenCart environment is fully installed and configured.
- The server has sufficient permissions to execute PHP scripts.

### Step-by-Step Actions:
1. Navigate to a controller or model file where input validation occurs.
2. Modify the code to intentionally pass an invalid input type, e.g., passing a string instead of an integer.
3. Save the changes and refresh the affected page in a web browser.

### Expected Results:
- The system should display a custom error page indicating an invalid input type error.
- The error message should include details about the invalid input type, such as the expected type and the actual type.
- An error log should be generated containing the details of the invalid input type error and the timestamp of the error.

---

## Test Case 5: Validate Error Handling for Null Values
### Test ID: TC_005
### Description: This test case checks that the system handles null values and logs them appropriately.
### Pre-Conditions:
- OpenCart environment is fully installed and configured.
- The server has sufficient permissions to execute PHP scripts.

### Step-by-Step Actions:
1. Navigate to a controller or model file where null values might be used.
2. Modify the code to intentionally use a null value, e.g., `$result = null + 10;`
3. Save the changes and refresh the affected page in a web browser.

### Expected Results:
- The system should display a custom error page indicating a null value error.
- The error message should include details about the null value, such as the line number and the type of error.
- An error log should be generated containing the details of the null value error and the timestamp of the error.

---

## Test Case 6: Validate Error Handling for Undefined Variables
### Test ID: TC_006
### Description: This test case verifies that the system handles undefined variables and logs them appropriately.
### Pre-Conditions:
- OpenCart environment is fully installed and configured.
- The server has sufficient permissions to execute PHP scripts.

### Step-by-Step Actions:
1. Navigate to a controller or model file where variable usage occurs.
2. Modify the code to intentionally use an undefined variable, e.g., `$result = $undefinedVar + 10;`
3. Save the changes and refresh the affected page in a web browser.

### Expected Results:
- The system should display a custom error page indicating an undefined variable error.
- The error message should include details about the undefined variable, such as the line number and the name of the variable.
- An error log should be generated containing the details of the undefined variable error and the timestamp of the error.

---

## Test Case 7: Validate Error Handling for Out-of-Bounds Array Access
### Test ID: TC_007
### Description: This test case checks that the system handles out-of-bounds array access and logs them appropriately.
### Pre-Conditions:
- OpenCart environment is fully installed and configured.
- The server has sufficient permissions to execute PHP scripts.

### Step-by-Step Actions:
1. Navigate to a controller or model file where array access occurs.
2. Modify the code to intentionally access an out-of-bounds array element, e.g., `$element = $array[10];`
3. Save the changes and refresh the affected page in a web browser.

### Expected Results:
- The system should display a custom error page indicating an out-of-bounds array access error.
- The error message should include details about the out-of-bounds array access, such as the line number and the size of the array.
- An error log should be generated containing the details of the out-of-bounds array access error and the timestamp of the error.

---

## Test Case 8: Validate Error Handling for Resource Exhaustion
### Test ID: TC_008
### Description: This test case verifies that the system handles resource exhaustion and logs them appropriately.
### Pre-Conditions:
- OpenCart environment is fully installed and configured.
- The server has sufficient permissions to execute PHP scripts.

### Step-by-Step Actions:
1. Navigate to a controller or model file where resource usage occurs.
2. Modify the code to intentionally exhaust resources, e.g., creating a large number of database connections or opening many files simultaneously.
3. Save the changes and refresh the affected page in a web browser.

### Expected Results:
- The system should display a custom error page indicating a resource exhaustion error.
- The error message should include details about the resource exhaustion, such as the type of resource and the limit reached.
- An error log should be generated containing the details of the resource exhaustion error and the timestamp of the error.

---

## Test Case 9: Validate Error Handling for External Service Failures
### Test ID: TC_009
### Description: This test case checks that the system handles failures of external services and logs them appropriately.
### Pre-Conditions:
- OpenCart environment is fully installed and configured.
- The server has sufficient permissions to execute PHP scripts.
- There is an external service available for testing.

### Step-by-Step Actions:
1. Navigate to a controller or model file where interaction with an external service occurs.
2. Modify the code to intentionally fail the interaction with the external service, e.g., simulate a network timeout or HTTP error.
3. Save the changes and refresh the affected page in a web browser.

### Expected Results:
- The system should display a custom error page indicating a failure of the external service.
- The error message should include details about the external service failure, such as the URL and the error code received.
- An error log should be generated containing the details of the external service failure and the timestamp of the error.

---

## Test Case 10: Validate Error Handling for Database Connection Issues
### Test ID: TC_010
### Description: This test case verifies that the system handles issues with database connections and logs them appropriately.
### Pre-Conditions:
- OpenCart environment is fully installed and configured.
- The server has sufficient permissions to execute PHP scripts.
- There is a database available for testing.

### Step-by-Step Actions:
1. Navigate to a controller or model file where database interactions occur.
2. Modify the code to intentionally cause a database connection issue, e.g., change the database credentials or temporarily stop the database service.
3. Save the changes and refresh the affected page in a web browser.

### Expected Results:
- The system should display a custom error page indicating a database connection issue.
- The error message should include details about the database connection issue, such as the database host and the error code received.
- An error log should be generated containing the details of the database connection issue and the timestamp of the error.

---

## Conclusion
The above test cases provide a comprehensive coverage of the Error Handling & Validation module in the OpenCart platform. By executing these tests, you can ensure that the module handles various types of errors and exceptions gracefully, providing useful error messages and logs for troubleshooting and maintenance purposes.