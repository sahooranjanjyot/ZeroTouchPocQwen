import os
import datetime
from langchain_community.embeddings import HuggingFaceEmbeddings
from langchain_community.vectorstores import Chroma
from langchain_openai import ChatOpenAI
from langchain.chains import RetrievalQA
from langchain.prompts import PromptTemplate

# Configuration
RUNPOD_BASE_URL = "https://c8t4x3sqcd80j5-8000.proxy.runpod.net/v1"
RUNPOD_API_KEY = "dummy_key" # Usually not required if no auth is set on the Pod
LLM_MODEL = "Qwen/Qwen2.5-Coder-32B-Instruct-AWQ" # Using the compressed AWQ model specifically loaded on the RunPod
DB_DIR = "./chroma_db_opencart"
APP_NAME = "OpenCart"
ROOT_DOCS_DIR = "./qwen_generated_docs"

# Dictionary mapping Document Type to its specific Prompt and Subfolder
DOC_TASKS = {
    "Low Level Test Cases": {
        "folder": "Low_Level_Test_Cases",
        "system_role": "Senior Quality Assurance Engineer",
        "iterative": True,
        "query": "Generate exhaustive, highly detailed Low-Level manual test cases for the '{module}' module. You MUST crawl through EACH TYPE of code and EACH LINE of code provided in the context to construct precisely detailed scenarios. Include Test ID, Description, Pre-conditions, Step-by-Step actions, and Expected Results. Do NOT summarize. Provide explicit edge cases based on exact code paths."
    }
}

MODULES_TO_SCAN = [
    "Checkout Process (Cart, Shipping, Payment)",
    "User Account Management (Login, Profile, Orders)",
    "Product Catalog (Categories, Search, Compare)",
    "Admin Dashboard (Settings, Analytics)",
    "Inventory Management",
    "API & Headless Modules",
    "Coupon and Discount System",
    "Error Handling & Validation"
]

def generate_timestamp():
    """Generates a formatted timestamp string."""
    return datetime.datetime.now().strftime("%Y%m%d_%H%M%S")

def run_document_generation_pipeline():
    print("🚀 Initializing Comprehensive Documentation Pipeline...")
    
    # 1. Initialize Embeddings & Vector DB
    print(f"-> Connecting to Chroma Vector Database at {DB_DIR}...")
    try:
        embeddings = HuggingFaceEmbeddings(model_name="all-MiniLM-L6-v2")
        db = Chroma(persist_directory=DB_DIR, embedding_function=embeddings)
        retriever = db.as_retriever(search_kwargs={"k": 5}) # Aggressively limit input context
    except Exception as e:
        print(f"❌ Error connecting to Vector DB: {e}")
        return

    # 2. Initialize LLM via RunPod Endpoint
    print(f"-> Connecting to remote RunPod instance at {RUNPOD_BASE_URL}...")
    llm = ChatOpenAI(
        model=LLM_MODEL, 
        openai_api_base=RUNPOD_BASE_URL, 
        openai_api_key=RUNPOD_API_KEY,
        max_tokens=8192
    )
    timestamp = generate_timestamp()

    # 3. Iterate through each task and generate the document
    for doc_type, task_info in DOC_TASKS.items():
        print(f"\n⏳ Generating: {doc_type}...")
        
        target_dir = os.path.join(ROOT_DOCS_DIR, APP_NAME, task_info["folder"])
        os.makedirs(target_dir, exist_ok=True)
        safe_doc_type = doc_type.replace(" ", "_")
        filepath = os.path.join(target_dir, f"{safe_doc_type}_{timestamp}.md")
        
        with open(filepath, "w", encoding="utf-8") as f:
            f.write(f"# {doc_type} - {APP_NAME}\n")
            f.write(f"*Generated on: {datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')}*\n\n")

        # Create QA Chain parameters
        template = f"""You are a {task_info['system_role']}.
Use the following pieces of retrieved codebase context to answer the question. 
If you don't know the answer based on the context, state that clearly, but try to extrapolate logical conclusions based on standard application architectures if necessary.

Codebase Context:
{{context}}

Question: {{question}}

Detailed Document:"""
        prompt = PromptTemplate(template=template, input_variables=["context", "question"])
        qa_chain = RetrievalQA.from_chain_type(
            llm=llm,
            chain_type="stuff",
            retriever=retriever,
            chain_type_kwargs={"prompt": prompt}
        )

        if task_info["iterative"]:
            # Massive Iterative Generation for Tests/Gherkin
            for module in MODULES_TO_SCAN:
                print(f"   -> Deep Scanning Module: {module}")
                formatted_query = task_info["query"].replace("{module}", module)
                search_query = f"Analyze logic and code for {module} in OpenCart."
                
                # We overwrite the retriever temporarily to search specifically for this module
                module_retriever = db.as_retriever(search_kwargs={"k": 5})
                module_qa_chain = RetrievalQA.from_chain_type(
                    llm=llm, chain_type="stuff", retriever=module_retriever, chain_type_kwargs={"prompt": prompt}
                )
                
                try:
                    response = module_qa_chain.invoke({"query": formatted_query + " " + search_query})
                    content = response["result"]
                    with open(filepath, "a", encoding="utf-8") as f:
                        f.write(f"\n\n## MODULE: {module}\n")
                        f.write(f"---\n")
                        f.write(content)
                except Exception as e:
                    print(f"   ❌ Failed on {module}: {e}")
            print(f"✅ Saved massive iterative file to: {filepath}")
            
        else:
            # Single Shot Generation for Overviews
            try:
                response = qa_chain.invoke({"query": task_info["query"]})
                content = response["result"]
                with open(filepath, "a", encoding="utf-8") as f:
                    f.write(content)
                print(f"✅ Saved to: {filepath}")
            except Exception as e:
                print(f"❌ Failed to generate {doc_type}: {e}")

if __name__ == "__main__":
    run_document_generation_pipeline()
