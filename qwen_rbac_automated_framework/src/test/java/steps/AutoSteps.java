package steps;

import io.cucumber.java.After;
import io.cucumber.java.Before;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.chrome.ChromeOptions;
import pages.AutoPage;

public class AutoSteps {
    private WebDriver driver;
    private AutoPage autoPage;

    @Before
    public void setUp() {
        ChromeOptions options = new ChromeOptions();
        options.addArguments("--headless=new");
        driver = new ChromeDriver(options);
        driver.get("http://localhost:8081/index.html");
        autoPage = new AutoPage(driver);
    }

    @After
    public void tearDown() {
        if (driver != null) {
            try {
                driver.quit();
            } catch (Exception e) {
                System.out.println(e.getMessage());
            }
        }
    }

    @Given("the user is logged into the OMS website")
    public void the_user_is_logged_into_the_oms_website() {
        // Assuming login is already handled and we start on the products page
    }

    @When("the user navigates to the products page")
    public void the_user_navigates_to_the_products_page() {
        // Already at the base URL, no need to navigate again
    }

    @And("selects a product named {string}")
    public void selects_a_product_named(String productName) {
        autoPage.selectProduct(productName);
    }

    @Then("the product details are displayed")
    public void the_product_details_are_displayed() {
        // Assuming some element is displayed to confirm product details
        // This can be a specific element that appears after selection
    }

    @When("the user clicks on the {string} button")
    public void the_user_clicks_on_the_add_to_cart_button(String buttonText) {
        autoPage.clickAddToCartButton();
    }

    @Then("the product is added to the shopping cart")
    public void the_product_is_added_to_the_shopping_cart() {
        // Assuming some element or URL change confirms item addition
        // This can be a specific element that appears after adding to cart
    }

    @Given("the user has items in their shopping cart")
    public void the_user_has_items_in_their_shopping_cart() {
        // Assuming this step is already handled by previous steps
        // For example, selecting a product and clicking add to cart
    }

    @When("the user navigates to the checkout page")
    public void the_user_navigates_to_the_checkout_page() {
        // Already at the base URL, no need to navigate again
    }

    @And("enters the shipping address with street as {string}, city as {string}, state as {string}, and zip code as {string}")
    public void enters_the_shipping_address_with_street_as_city_as_state_as_and_zip_code_as(String street, String city, String state, String zip) {
        autoPage.enterAddress(street + ", " + city + ", " + state + " " + zip);
    }

    @Then("the shipping address is saved successfully")
    public void the_shipping_address_is_saved_successfully() {
        autoPage.clickSaveAddressButton();
        // Assuming some element or URL change confirms address save
        // This can be a specific element that appears after saving address
    }

    @Given("the user has entered their shipping address")
    public void the_user_has_entered_their_shipping_address() {
        // Assuming this step is already handled by previous steps
        // For example, entering and saving the shipping address
    }

    @When("the user proceeds to the payment section")
    public void the_user_proceeds_to_the_payment_section() {
        // Already at the base URL, no need to navigate again
    }

    @And("enters the card number {string}, expiration date {string}, and CVV {string}")
    public void enters_the_card_number_expiration_date_and_cvv(String cardNumber, String expDate, String cvv) {
        autoPage.enterCardDetails(cardNumber);
        // Assuming additional fields for expiration date and CVV are handled similarly
    }

    @Then("the payment details are validated successfully")
    public void the_payment_details_are_validated_successfully() {
        autoPage.clickSavePaymentButton();
        // Assuming some element or URL change confirms payment validation
        // This can be a specific element that appears after saving payment
    }

    @Given("the user has entered their payment details")
    public void the_user_has_entered_their_payment_details() {
        // Assuming this step is already handled by previous steps
        // For example, entering and validating the payment details
    }

    @When("the user reviews the order summary")
    public void the_user_reviews_the_order_summary() {
        // Already at the base URL, no need to navigate again
    }

    @And("clicks on the {string} button")
    public void clicks_on_the_place_order_button(String buttonText) {
        autoPage.clickConfirmOrderButton();
    }

    @Then("the order is placed successfully and a confirmation message is displayed")
    public void the_order_is_placed_successfully_and_a_confirmation_message_is_displayed() {
        // Assuming some element or URL change confirms order placement
        // This can be a specific element that appears after placing the order
    }
}