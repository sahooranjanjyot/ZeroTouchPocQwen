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

# Replace with the actual local or live URL of your OpenCart instance
OPENCART_LOGIN_URL = "https://demo.opencart.com/en-gb?route=account/login"
MAVEN_PROJECT_DIR = "./qwen_rbac_automated_framework"
# ==================================================

def capture_live_dom(url):
    """Tool 1: Browser / DOM Inspector. Captures the fully rendered HTML state."""
    print(f"🌍 Launching Headless Chrome to inspect DOM at: {url}")
    options = ChromeOptions()
    options.add_argument("--headless=new")
    driver = webdriver.Chrome(service=ChromeService(ChromeDriverManager().install()), options=options)
    
    driver.get(url)
    sleep(2) # Wait for JS rendering
    
    # Extract the clean body HTML to feed to Qwen
    # We strip out massive inline SVGs and scripts to save LLM context window
    script_remover = "document.querySelectorAll('script, style, svg, noscript').forEach(e => e.remove());"
    driver.execute_script(script_remover)
    live_html = driver.execute_script("return document.body.outerHTML;")
    
    return driver, live_html

def validate_locator(driver, strategy, value):
    """Tool 2: Locator Validation Engine. Checks uniqueness and stability."""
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
    """Governs the LLM to generate strict locators, then visually verifies them through a healing loop."""
    print("🧠 Asking Qwen 32B to map locators based on hierarchy...")
    
    base_prompt = f"""You are a Master Test Architect. Extract the primary interaction elements from this DOM.
Target: User Login Page (email field, password field, login button, forgotten password link).

CRITICAL HIERARCHY RULE:
1. data-testid / data-qa
2. id / name
3. accessible label or visible text
4. CSS selectors (Highly Preferred)
5. XPath (last option)

Output ONLY a raw JSON array of objects representing these 4 elements. 
The 'strategy' field MUST be mathematically exactly one of: "id", "name", "css", or "xpath". Never use "css selectors".
Format: [ {{"element": "emailInput", "strategy": "id", "value": "input-email"}}, ... ]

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
            
        # If we failed, construct feedback for the next loop
        error_feedback = "\n\nCRITICAL FAILURES on your last attempt. DO NOT suggest these locators again. Instead, try using strictly 'css' or 'id'.\nErrors:\n" + "\n".join(failed_msgs)
        
    print("❌ Exhausted all locator healing retries.")
    return []

def main():
    print("🚀 Initializing Robust DOM-Governed Pipeline...\n")
    llm = ChatOpenAI(model=LLM_MODEL, openai_api_base=LOCAL_LLM_URL, openai_api_key="local", temperature=0.1)
    
    # 1. Capture exact reality
    driver, live_html = capture_live_dom(OPENCART_LOGIN_URL)
    
    # 2. Extract and physically Verify Locators
    verified_locators = generate_and_validate_locators(llm, live_html, driver)
    
    driver.quit()
    
    if not verified_locators:
        print("\n❌ Pipeline halted: No stable locators could be verified.")
        return
        
    print("\n✅ Toolchain complete. We now have mathematically verified ground-truth locators to feed into Java Code Generation.")

if __name__ == "__main__":
    main()
