import os
import re
import json
import subprocess
from time import sleep
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.service import Service as ChromeService
from selenium.webdriver.chrome.options import Options as ChromeOptions
from webdriver_manager.chrome import ChromeDriverManager
from langchain_openai import ChatOpenAI

# ================= Configuration =================
LOCAL_LLM_URL = "http://localhost:11434/v1"
LLM_MODEL = "qwen2.5-coder:32b"

# Pointing to the new OMS tracking app on port 8081
LOCAL_APP_URL = "http://localhost:8081/index.html"
MAVEN_PROJECT_DIR = "./qwen_rbac_automated_framework"
# ==================================================

def capture_live_dom(url):
    print(f"🌍 Launching Headless Chrome to inspect DOM at: {url}")
    options = ChromeOptions()
    options.add_argument("--headless=new")
    driver = webdriver.Chrome(service=ChromeService(ChromeDriverManager().install()), options=options)
    
    driver.get(url)
    sleep(2)
    
    script_remover = "document.querySelectorAll('script, style, svg, noscript').forEach(e => e.remove());"
    driver.execute_script(script_remover)
    live_html = driver.execute_script("return document.body.outerHTML;")
    
    return driver, live_html

def validate_locator(driver, strategy, value):
    s = strategy.lower().strip()
    try:
        if s == "id":
            elements = driver.find_elements(By.ID, value)
        elif s == "name":
            elements = driver.find_elements(By.NAME, value)
        elif "css" in s:
            elements = driver.find_elements(By.CSS_SELECTOR, value)
        elif "xpath" in s:
            elements = driver.find_elements(By.XPATH, value)
        else:
            return False, f"Unknown strategy type: {strategy}"
        
        count = len(elements)
        if count == 1:
            return True, "Unique and Valid"
        elif count > 1:
            return False, f"Not Unique (Found {count} elements)"
        else:
            return False, "Element Not Found"
    except Exception as e:
        return False, str(e)

def generate_and_validate_locators(llm, live_html, driver):
    print("🧠 Asking Qwen 32B to map locators based on hierarchy...")
    
    base_prompt = f"""You are a Master Test Architect. Extract exactly 8 critical interaction elements from this DOM.
Target: Order Checkout Flow (product dropdown, add to cart button, address inputs, save address btn, card input, save payment btn, confirm order btn).

CRITICAL HIERARCHY RULE:
1. data-testid / data-qa
2. id / name
3. accessible label or visible text
4. CSS selectors (Highly Preferred)
5. XPath (last option)

Output ONLY a raw JSON array of 8 objects representing these elements. 
The 'strategy' field MUST be mathematically exactly one of: "id", "name", "css", or "xpath". Never use "css selectors".
Format: [ {{"element": "productDropdown", "strategy": "id", "value": "product-dropdown"}}, ... ]

Live DOM Snippet:
{live_html[:15000]}
"""

    max_retries = 3
    error_feedback = ""

    for attempt in range(max_retries):
        if error_feedback:
            print(f"\n🔄 Locator Repair Loop (Attempt {attempt+1}/{max_retries}). Forcing AI to use CSS/ID...")
            
        current_prompt = base_prompt + error_feedback
        response = llm.invoke(current_prompt).content
        
        json_match = re.search(r"\[.*\]", response, re.DOTALL)
        if not json_match:
            print("❌ AI failed to output valid JSON locators.")
            error_feedback = "\nPREVIOUS ERROR: You did not output a valid JSON array. Try again."
            continue
            
        locators = json.loads(json_match.group(0))
        valid_locators = []
        failed_msgs = []
        
        print(f"🔎 Validating {len(locators)} locators natively in the Chrome DOM...")
        for loc in locators:
            is_valid, reason = validate_locator(driver, loc['strategy'], loc['value'])
            if is_valid:
                print(f"  ✅ Verified [{loc['element']}]: {loc['strategy']}='{loc['value']}'")
                valid_locators.append(loc)
            else:
                print(f"  ❌ Rejected [{loc['element']}]: {loc['strategy']}='{loc['value']}' ({reason})")
                failed_msgs.append(f"Element '{loc['element']}' with strategy '{loc['strategy']}' and value '{loc['value']}' FAILED: {reason}.")
                
        if len(valid_locators) == len(locators) and len(locators) > 0:
            return valid_locators
            
        error_feedback = "\n\nCRITICAL FAILURES on your last attempt. DO NOT suggest these locators again. Instead, try using strictly 'css' or 'id'.\nErrors:\n" + "\n".join(failed_msgs)
        
    print("❌ Exhausted all locator healing retries.")
    return []

def extract_code_block(text, language="java"):
    pattern = rf"```{language}\n(.*?)\n```"
    match = re.search(pattern, text, re.DOTALL)
    if match:
        return match.group(1).strip()
    return None

def run_maven_test():
    print(f"🏃‍♂️ Auto-Executing Maven Tests in '{MAVEN_PROJECT_DIR}'...")
    result = subprocess.run(
        ["mvn", "clean", "test", "-Dcucumber.plugin=pretty"],
        cwd=MAVEN_PROJECT_DIR,
        capture_output=True,
        text=True
    )
    if result.returncode == 0:
        print("✅ BUILD SUCCESS! ZERO-TOUCH EXECUTION COMPLETED.")
        return True, result.stdout
    else:
        print("\n❌ BUILD FAILURE! Terminal Hook caught crash:\n" + "-"*40)
        print(result.stdout[-2500:]) 
        print("-" * 40 + "\n🛠️ Intercepting errors for Self-Healing Loop...")
        return False, result.stdout

def main():
    print("🚀 Initializing 100% Local Proof-of-Concept Pipeline...\n")
    llm = ChatOpenAI(model=LLM_MODEL, openai_api_base=LOCAL_LLM_URL, openai_api_key="local", temperature=0.1)
    
    driver, live_html = capture_live_dom(LOCAL_APP_URL)
    verified_locators = generate_and_validate_locators(llm, live_html, driver)
    driver.quit()
    
    if not verified_locators:
        print("\n❌ Pipeline halted: No stable locators could be verified.")
        return
        
    print("\n✅ Toolchain complete. We have mathematically verified ground-truth locators!")

    locators_str = json.dumps(verified_locators, indent=2)
    
    print("\n🧠 Phase 1: Generating Gherkin Scenarios for OMS Checkout Flow...")
    scenario_prompt = f"""You are a QA Automation Architect. Generate exactly 1 cohesive Feature file containing EXACTLY 4 Scenarios representing a complete order checkout flow on the OMS website.
1. Scenario: Select a product and add to cart
2. Scenario: Enter shipping address
3. Scenario: Enter payment details
4. Scenario: Confirm and place order

Wrap the Gherkin output strictly in a ```gherkin code block.
CRITICAL GHERKIN SYNTAX RULE: Your output MUST start with exactly:
Feature: Order Management Checkout

And each scenario must logically follow the previous one. Ensure Background or Given steps establish the user is on the app.
"""
    scenario_response = llm.invoke(scenario_prompt).content
    feature_content = extract_code_block(scenario_response, "gherkin") or scenario_response
    
    features_dir = os.path.join(MAVEN_PROJECT_DIR, "src/test/resources/features")
    os.makedirs(features_dir, exist_ok=True)
    for f in os.listdir(features_dir):
        if f.endswith(".feature"):
            os.remove(os.path.join(features_dir, f))
            
    with open(os.path.join(features_dir, "AutoGenerated.feature"), "w") as f:
         f.write(feature_content)
    print("✅ Created AutoGenerated.feature with 4 scenarios.")

    print("💻 Phase 2: Generating Java Selenium Code (Page Objects and Step Defs)...")
    code_prompt = f"""You are a Senior SDET writing Java Selenium 4.15.0 automation. 
Based on the Feature file and perfectly verified locators, output TWO separated Java files. 

VERIFIED LOCATORS (Use ONLY these exact locators, nothing else!):
{locators_str}

CRITICAL RULES:
1. A Page Object Model class named `AutoPage.java` (package pages;) using the exact verified locators for the variables.
2. A Cucumber Step Definition class named `AutoSteps.java` (package steps;) that instantiates AutoPage.
3. In `AutoSteps.java`, you MUST include `import pages.AutoPage;` at the top. Since they are in different packages, it will not compile without this import.
4. WebDriver Setup MUST use default parameters. Initialize it using Cucumber `@Before` and `@After` hooks.
   In @Before: `org.openqa.selenium.chrome.ChromeOptions options = new org.openqa.selenium.chrome.ChromeOptions(); options.addArguments("--headless=new"); driver = new org.openqa.selenium.chrome.ChromeDriver(options);`
   In @After: `if (driver != null) {{ try {{ driver.quit(); }} catch (Exception e) {{ System.out.println(e.getMessage()); }} }}`
   YOU MUST NOT INITIALIZE DRIVER IN THE CONSTRUCTOR ANYMORE! ONLY USE HOOKS!
5. In AutoSteps, implement all steps from the Gherkin below. Use `driver.get("{LOCAL_APP_URL}");` to navigate to the app.
6. Provide assertions checking if actions occurred correctly (e.g., verifying element display, or URL).
7. Use ONLY Selenium 4 syntax for timeouts and waits (e.g. `java.time.Duration.ofSeconds(10)`). NEVER use TimeUnit or integers.
8. Use ONLY standard `driver.findElement(By.cssSelector(...))` or `driver.findElement(By.id(...))`. NEVER use deprecated methods like `findElementByCssSelector` or `findElementById`. Always import `org.openqa.selenium.By;` and `io.cucumber.java.Before;` and `io.cucumber.java.After;`.
9. CRITICAL CONTEXT: The target application is a Single Page Application (SPA). DO NOT navigate to any other URL except the base local URL. Do NOT use `driver.get()` anywhere except the very first initialization step. All 4 scenarios take place on the exact same page.
10. Instead of directly waiting for visibility, first verify physical DOM presence before interacting. Example: `if (driver.findElements(By.cssSelector("#input-address")).size() == 0) throw new RuntimeException("Element not in DOM!");`

Feature File:
{feature_content}

Please provide the output strictly with two separate markdown code blocks:
```java
package pages;
public class AutoPage {{...}}
```
and
```java
package steps;
public class AutoSteps {{...}}
```
"""
    code_response = llm.invoke(code_prompt).content
    java_blocks = re.findall(r"```java\n(.*?)\n```", code_response, re.DOTALL)
    
    if len(java_blocks) >= 2:
        page_code = java_blocks[0]
        steps_code = java_blocks[1]
        
        print("🛡️ Applying strict Template Governance on generated Java Code...")
        bad_get_pattern = r'driver\.get\("(?![^"]*index\.html)[^"]+"\);'
        if re.search(bad_get_pattern, steps_code):
            print("  [Governance] Intercepted hallucinated SPA page navigations. Automatically stripping them from AutoSteps.java...")
            steps_code = re.sub(bad_get_pattern, '// [GOVERNANCE] Removed unauthorized SPA driver.get() navigation', steps_code)
            
        if ".size() == 0" not in steps_code and ".size() == 0" not in page_code:
            print("  [Governance] Notice: The AI did not strictly enforce the .size() check. Monitor runtime state.")
    else:
        print("❌ AI failed to format the two Java classes correctly. Aborting pipeline.")
        return
        
    os.makedirs(f"{MAVEN_PROJECT_DIR}/src/main/java/pages", exist_ok=True)
    os.makedirs(f"{MAVEN_PROJECT_DIR}/src/test/java/steps", exist_ok=True)
    
    page_file_path = f"{MAVEN_PROJECT_DIR}/src/main/java/pages/AutoPage.java"
    steps_file_path = f"{MAVEN_PROJECT_DIR}/src/test/java/steps/AutoSteps.java"
    
    for f in os.listdir(f"{MAVEN_PROJECT_DIR}/src/test/java/steps"):
        if f.endswith(".java") and f != "AutoSteps.java":
            os.remove(os.path.join(f"{MAVEN_PROJECT_DIR}/src/test/java/steps", f))
            
    with open(page_file_path, "w") as f: f.write(page_code)
    with open(steps_file_path, "w") as f: f.write(steps_code)
    print("✅ Authored AutoPage.java and AutoSteps.java")

    # =========================================================================
    # PHASE 3: Autonomous Test Execution & Healing Loop
    # =========================================================================
    max_retries = 3
    for attempt in range(max_retries):
        print(f"\n🔄 Trial Execution {attempt + 1}/{max_retries}")
        success, output = run_maven_test()
        
        if success:
            print("\n🎉🎉 PIPELINE 100% SUCCESSFUL: All 4 Scenarios Compiled, Ran, and Asserted cleanly! 🎉🎉")
            break
            
        if attempt < max_retries - 1:
            print("🛠️ Phase 4: Error caught! Funneling Maven stack trace back to the 32B model for Self-Healing...")
            error_tail = output[-3500:] 
            
            heal_prompt = f"""You wrote a Selenium Page Object and Step Definition, but the Maven execution failed.
            
Maven Stack Trace & Errors:
{error_tail}

Original Page Object Code:
{page_code}

Original Step Definitions Code:
{steps_code}

Analyze the error (e.g., incorrect syntax, duplicate steps, null pointers, crashes). Rewrite the class(es) to fix the error. 
CRITICAL FIX RULES:
1. If the error is 'cannot find symbol: method findElementByCssSelector', you MUST change it to `driver.findElement(By.cssSelector("..."))` and ensure `import org.openqa.selenium.By;` is present.
2. If the error is with `Duration`, use `java.time.Duration.ofSeconds(10)`.
3. If the error is 'cannot find symbol: class AutoPage' inside AutoSteps, you MUST ensure `import pages.AutoPage;` is written at the top of AutoSteps.java.
4. If the error is a NullPointerException during driver use, ensure your cucumber `@Before` hook correctly instantiates the `driver` variable properly and securely.
5. If the error is a TimeoutException or Element Not Found, the DOM might not have the element physically present yet. Ensure you use `if (driver.findElements(By.cssSelector("...")).size() == 0)` to verify physical presence first.
6. NEVER use `driver.get()` to go to `checkout.html` or `payment.html`. The app is a Single Page Application. It will crash the test.

If the error is in the Page Object, output the corrected `AutoPage.java` in a ```java block.  
If the error is in the Step Definitions, output the corrected `AutoSteps.java` in a ```java block.
You can output both if needed.
"""
            heal_response = llm.invoke(heal_prompt).content
            fixed_blocks = re.findall(r"```java\n(.*?)\n```", heal_response, re.DOTALL)
            
            if fixed_blocks:
                for block in fixed_blocks:
                    if "class AutoPage" in block:
                        page_code = block
                        with open(page_file_path, "w") as f: f.write(page_code)
                    elif "class AutoSteps" in block:
                        steps_code = block
                        with open(steps_file_path, "w") as f: f.write(steps_code)
                print("💉 Code dynamically healed by 32B. Re-compiling and re-running...")
            else:
                print("❌ Failed to parse a valid Java fix from the AI.")
                break
    else:
        print("❌ Autonomous Pipeline exhausted all 3 healing retries and failed to stabilize.")

if __name__ == "__main__":
    main()
