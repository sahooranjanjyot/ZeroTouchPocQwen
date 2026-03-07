import time
import requests
import json

url = "http://localhost:9090/v1/chat/completions"

def test_query(query):
    payload = {
        "model": "opencart-architecture-assistant",
        "messages": [
            {"role": "user", "content": query}
        ]
    }
    headers = {
        "Content-Type": "application/json"
    }
    print(f"\n=====================================")
    print(f"QUERY: {query}")
    print(f"=====================================")
    try:
        response = requests.post(url, json=payload, headers=headers)
        if response.status_code == 200:
            print("RESPONSE:\n" + response.json()["choices"][0]["message"]["content"])
        else:
            print(f"Error {response.status_code}: {response.text}")
    except Exception as e:
        print(f"Request failed: {e}")

if __name__ == "__main__":
    queries = [
        # OPENCART query
        "Explain how the Product Catalog module works in OpenCart.",
        
        # GENERAL query about Gherkin/testing not related to OpenCart
        "How to test an MES application and who should be involved in defining the Gherkin language?"
    ]
    for q in queries:
        test_query(q)
        print("\n")
