# Low Level Test Cases - OpenCart
*Generated on: 2026-03-01 16:53:13*

Sure! Below are five detailed low-level manual test cases for OpenCart based on the provided codebase context:

### Test Case 1: Verify Debug Event Controller Initialization

**Test ID:** TC001

**Description:** Ensure that the `Debug` event controller initializes correctly within the OpenCart framework.

**Pre-Conditions:**
- OpenCart is installed and running on a local or remote server.
- The database is properly configured and populated with sample data.
- The debug mode is enabled in the configuration settings.

**Step-by-Step Actions:**
1. Access the OpenCart admin panel (e.g., `http://localhost/opencart/admin/`).
2. Log in using an administrator account.
3. Navigate to System > Settings and ensure that the debug mode is enabled.
4. Refresh the page where the `Debug` event controller is expected to be triggered (e.g., any product page).

**Expected Results:**
- The `Debug` event controller should successfully initialize.
- There should be no errors or exceptions in the server logs related to the `Debug` controller.
- The debug information should be displayed as configured in the settings.

### Test Case 2: Validate Product Comparison Functionality

**Test ID:** TC002

**Description:** Check if the `Compare` controller functions correctly for adding products to the comparison list.

**Pre-Conditions:**
- OpenCart is installed and running on a local or remote server.
- Sample products are available in the store.
- A user account is created and logged in.

**Step-by-Step Actions:**
1. Log out from the admin panel if it's currently open.
2. As a regular user, navigate to a product detail page.
3. Click on the "Add to Compare" button next to the product.
4. Repeat steps 2 and 3 for another product.
5. Navigate to the "Product Comparison" page (e.g., `http://localhost/opencart/index.php?route=product/compare`).

**Expected Results:**
- Both selected products should appear in the comparison table on the "Product Comparison" page.
- Each product's details (e.g., price, rating) should be accurately displayed.
- The "Remove" button next to each product should allow the user to remove the product from the comparison list.

### Test Case 3: Test Debug Output During Error Handling

**Test ID:** TC003

**Description:** Verify that the `Debug` controller outputs error messages when an exception occurs during execution.

**Pre-Conditions:**
- OpenCart is installed and running on a local or remote server.
- The debug mode is enabled in the configuration settings.
- Sample products are available in the store.

**Step-by-Step Actions:**
1. Log out from the admin panel if it's currently open.
2. Intentionally trigger an error by accessing a non-existent product URL (e.g., `http://localhost/opencart/index.php?route=product/product&product_id=99999`).
3. Observe the output on the page.

**Expected Results:**
- An error message should be displayed indicating that the product was not found.
- The error message should include details such as the file name and line number where the error occurred.
- The debug trace should provide a stack trace showing the sequence of function calls leading up to the error.

### Test Case 4: Check for Memory Leaks in Debug Mode

**Test ID:** TC004

**Description:** Assess whether there are memory leaks in the `Debug` controller when debug mode is enabled.

**Pre-Conditions:**
- OpenCart is installed and running on a local or remote server.
- The debug mode is enabled in the configuration settings.
- Sample products are available in the store.

**Step-by-Step Actions:**
1. Log out from the admin panel if it's currently open.
2. Monitor the memory usage of the PHP process serving the OpenCart application using tools like `top`, `htop`, or Xdebug.
3. Perform several actions on the site, such as browsing through different product pages and adding/removing items from the cart.
4. Note the memory usage before and after performing these actions.

**Expected Results:**
- Memory usage should remain stable or slightly increase without significant spikes over time.
- There should be no signs of memory leaks, such as increasing memory consumption with repeated operations.
- The memory usage should be consistent with the expected behavior of the application under load.

### Test Case 5: Validate Debug Information Accuracy

**Test ID:** TC005

**Description:** Ensure that the debug information displayed by the `Debug` controller is accurate and relevant.

**Pre-Conditions:**
- OpenCart is installed and running on a local or remote server.
- The debug mode is enabled in the configuration settings.
- Sample products are available in the store.

**Step-by-Step Actions:**
1. Log out from the admin panel if it's currently open.
2. Access a product detail page and observe the debug information displayed at the bottom of the page.
3. Verify the accuracy of the following debug information:
   - Current date and time
   - Execution time
   - Memory usage
   - Number of queries executed
   - List of executed queries

**Expected Results:**
- The current date and time should reflect the actual current time.
- The execution time should be reasonable for the page being loaded.
- The memory usage should match the actual memory consumed by the page.
- The number of queries executed should correspond to the number of database queries run to display the product details.
- The list of executed queries should show all SQL statements executed to fetch the product data, including joins and filters applied.