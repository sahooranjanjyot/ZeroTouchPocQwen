package pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

public class AutoPage {
    private WebDriver driver;
    private WebDriverWait wait;

    public AutoPage(WebDriver driver) {
        this.driver = driver;
        this.wait = new WebDriverWait(driver, java.time.Duration.ofSeconds(10));
    }

    // Locators
    private By productDropdown = By.cssSelector("#product-dropdown");
    private By addToCartButton = By.cssSelector("#btn-add-cart");
    private By addressInput = By.cssSelector("#input-address");
    private By saveAddressButton = By.cssSelector("#btn-save-address");
    private By cardInput = By.cssSelector("#input-card");
    private By savePaymentButton = By.cssSelector("#btn-pay");
    private By confirmOrderButton = By.cssSelector("#btn-confirm-order");

    // Methods
    public void selectProduct(String productName) {
        wait.until(ExpectedConditions.presenceOfElementLocated(productDropdown));
        if (driver.findElements(productDropdown).size() == 0) throw new RuntimeException("Element not in DOM!");
        driver.findElement(productDropdown).sendKeys(productName);
    }

    public void clickAddToCartButton() {
        wait.until(ExpectedConditions.presenceOfElementLocated(addToCartButton));
        if (driver.findElements(addToCartButton).size() == 0) throw new RuntimeException("Element not in DOM!");
        driver.findElement(addToCartButton).click();
    }

    public void enterAddress(String address) {
        wait.until(ExpectedConditions.presenceOfElementLocated(addressInput));
        if (driver.findElements(addressInput).size() == 0) throw new RuntimeException("Element not in DOM!");
        driver.findElement(addressInput).sendKeys(address);
    }

    public void clickSaveAddressButton() {
        wait.until(ExpectedConditions.presenceOfElementLocated(saveAddressButton));
        if (driver.findElements(saveAddressButton).size() == 0) throw new RuntimeException("Element not in DOM!");
        driver.findElement(saveAddressButton).click();
    }

    public void enterCardDetails(String cardNumber) {
        wait.until(ExpectedConditions.presenceOfElementLocated(cardInput));
        if (driver.findElements(cardInput).size() == 0) throw new RuntimeException("Element not in DOM!");
        driver.findElement(cardInput).sendKeys(cardNumber);
    }

    public void clickSavePaymentButton() {
        wait.until(ExpectedConditions.presenceOfElementLocated(savePaymentButton));
        if (driver.findElements(savePaymentButton).size() == 0) throw new RuntimeException("Element not in DOM!");
        driver.findElement(savePaymentButton).click();
    }

    public void clickConfirmOrderButton() {
        wait.until(ExpectedConditions.presenceOfElementLocated(confirmOrderButton));
        if (driver.findElements(confirmOrderButton).size() == 0) throw new RuntimeException("Element not in DOM!");
        driver.findElement(confirmOrderButton).click();
    }
}