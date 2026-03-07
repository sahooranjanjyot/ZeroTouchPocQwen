import os
import hashlib
import json
import datetime
from langchain_community.document_loaders.generic import GenericLoader
#from langchain_community.document_loaders.parsers import LanguageParser
from langchain_text_splitters import RecursiveCharacterTextSplitter
from langchain_community.embeddings import HuggingFaceEmbeddings
from langchain_community.vectorstores import Chroma
from langchain_openai import ChatOpenAI
from langchain_core.prompts import PromptTemplate
from langchain_core.documents import Document
from langchain.chains import RetrievalQA

# You can change this to the path of whatever GitHub repository you want to scan
REPO_PATH = "./opencart/upload/catalog/controller" 
DB_DIR = "./chroma_db_opencart"
DOCS_DIR = "./qwen_generated_docs"
VERSION_FILE = f"{DOCS_DIR}/versions.json"
LLM_MODEL = "qwen32b-awq"
#LLM_MODEL = "Qwen/Qwen2.5-Coder-7B-Instruct" # Model on RunPod / Local
RUNPOD_OLLAMA_URL = "https://34dkapjm6jhnqw-8000.proxy.runpod.net/v1"
RUNPOD_API_KEY = "dummy_key"

# --- NEW DIRECTORY STRUCTURE ---
APP_NAME = "OpenCart"
TEST_BASE_DIR = "./Test cases"
UAT_DIR = f"{TEST_BASE_DIR}/{APP_NAME}/UAT"
ST_DIR = f"{TEST_BASE_DIR}/{APP_NAME}/ST"

# --- DYNAMIC LANGUAGE SUPPORT ---
# All file extensions the generic loader should scan
SUPPORTED_SUFFIXES = [
    ".php", ".py", ".java", ".go", ".js", ".jsx", ".ts", ".tsx",
    ".cpp", ".hpp", ".h", ".c", ".rb", ".sol", ".html", ".md", ".tex",
    ".cs", ".scala", ".swift", ".rs"
]

# Map file extensions to LangChain's internal Language enum for the Splitter
from langchain_text_splitters import Language

EXTENSION_TO_LANGUAGE_MAP = {
    ".php": Language.PHP,
    ".py": Language.PYTHON,
    ".java": Language.JAVA,
    ".go": Language.GO,
    ".js": Language.JS,
    ".jsx": Language.JS,
    ".ts": Language.TS,
    ".tsx": Language.TS,
    ".cpp": Language.CPP,
    ".hpp": Language.CPP,
    ".h": Language.CPP,
    ".c": Language.CPP,
    ".rb": Language.RUBY,
    # ".sol": Language.SOLIDITY, # Removed: Not supported in older langchain
    ".html": Language.HTML,
    ".md": Language.MARKDOWN,
    ".cs": Language.CSHARP,
    ".scala": Language.SCALA,
    ".swift": Language.SWIFT,
    ".rs": Language.RUST
}

def detect_changes(docs):
    os.makedirs(DOCS_DIR, exist_ok=True)
    versions = {}
    if os.path.exists(VERSION_FILE):
        try:
            with open(VERSION_FILE, 'r') as f:
                versions = json.load(f)
        except Exception:
            pass
            
    updated_versions = {}
    changed_docs = []
    
    for doc in docs:
        filepath = doc.metadata.get("source", "unknown")
        # Ensure consistent hashing
        doc_hash = hashlib.md5(doc.page_content.encode('utf-8')).hexdigest()
        updated_versions[filepath] = doc_hash
        
        if filepath not in versions or versions[filepath] != doc_hash:
            changed_docs.append(doc)
            
    with open(VERSION_FILE, 'w') as f:
        json.dump(updated_versions, f, indent=4)
        
    return changed_docs

def load_and_chunk_code(repo_path):
    print(f"Loading files from {repo_path}...")
    loader = GenericLoader.from_filesystem(
    repo_path,
    glob="**/*",
    suffixes=SUPPORTED_SUFFIXES,
    exclude=["**/vendor/**", "**/node_modules/**", "**/.git/**", "**/__pycache__/**"],
    parser=None
    )   
    docs = loader.load()
    print(f"Loaded {len(docs)} total documents.")
    
    changed_docs = detect_changes(docs)
    if changed_docs:
        print(f"Detected {len(changed_docs)} files added or modified since the last run.")
    else:
        print("No file changes detected since last run.")
    
    # We dynamically select the right chunk splitter for every single file
    texts = []
    print(f"Splitting files intelligently based on their programming language...")
    for doc in docs:
        filename = doc.metadata.get("source", "")
        # Get the file extension (e.g., '.php', '.js')
        ext = "." + filename.split('.')[-1].lower() if '.' in filename else ""
        
        # Use Python as a generic fallback if extension is unknown or it's HTML/text
        lang = EXTENSION_TO_LANGUAGE_MAP.get(ext, Language.PYTHON)
        
        splitter = RecursiveCharacterTextSplitter.from_language(
            language=lang,
            chunk_size=2000, 
            chunk_overlap=200
        )
        texts.extend(splitter.split_documents([doc]))
        
    print(f"Split into {len(texts)} code chunks.")
    return texts, changed_docs

def build_vector_db(texts):
    print("Building Vector Database...")
    embeddings = HuggingFaceEmbeddings(model_name="all-MiniLM-L6-v2")
    db = Chroma.from_documents(texts, embeddings, persist_directory=DB_DIR)
    db.persist()
    return db

def generate_spec(db):
    timestamp = datetime.datetime.now().strftime("%Y%m%d_%H%M%S")
    print(f"Initializing remote LLM ({LLM_MODEL} on A100 GPU RunPod)...")
    llm = ChatOpenAI(
        model=LLM_MODEL, 
        openai_api_base=RUNPOD_OLLAMA_URL,
        openai_api_key=RUNPOD_API_KEY,
        max_tokens=16384,
        request_timeout=36000 # 10 hour timeout
    )
    
    # Create the new nested directory structure for UAT
    os.makedirs(UAT_DIR, exist_ok=True)
    os.makedirs(DOCS_DIR, exist_ok=True)
    
    # --- FUNCTIONAL SUMMARY ---
    summary_prompt_template = """You are a senior product manager and software architect.
Given the following compiled code snippets from a repository, provide a high-level Functional Summary of what this system does, who it might be for, and its primary capabilities.

Code Context:
{context}

Question: {question}

Functional Summary:"""
    
    SUMMARY_PROMPT = PromptTemplate(
        template=summary_prompt_template, input_variables=["context", "question"]
    )
    
    qa_summary = RetrievalQA.from_chain_type(
        llm=llm,
        chain_type="stuff",
        retriever=db.as_retriever(search_kwargs={"k": 10}),
        chain_type_kwargs={"prompt": SUMMARY_PROMPT},
    )
    
    print("Generating Functional Summary...")
    result_summary = qa_summary.invoke({"query": "What are the functional capabilities of this application? What does it do for the end user?"})
    with open(f"{DOCS_DIR}/Functional_Summary_{timestamp}.md", "w") as f:
        f.write(result_summary.get("result", ""))
    print(f"Functional Summary saved to {DOCS_DIR}/Functional_Summary_{timestamp}.md!")

    # --- GHERKIN SCENARIOS LOOP ---
    gherkin_prompt_template = """You are a QA automation engineer writing tests for an e-commerce platform.
Based on the following extracted PHP code chunks related to the '{module_name}' module, write highly detailed BDD test scenarios in Gherkin syntax (Feature, Scenario, Given, When, Then).
CRITICAL: You MUST precede every single `Feature:` and `Scenario:` line with the tag @{module_tag}.

Code Context:
{context}

Question: {question}

Gherkin Features:"""

    GHERKIN_PROMPT = PromptTemplate(
        template=gherkin_prompt_template, input_variables=["context", "question", "module_name", "module_tag"]
    )
    
    modules_to_test = [
        "Checkout Process (Cart, Shipping, Payment, Extensions)",
        "User Account Management (Login, Register, Profile, Order History)",
        "Product Catalog (Categories, Product Details, Search, Compare)",
        "API Module (Headless Application Responses, Third-Party Connections)",
        "CMS Module (Standalone Text Pages, Blog Posts)",
        "Common Components (Headers, Footers, Universal Search Bars)",
        "Error Handling Module (404 Pages, Bad Requests, System Failures)",
        "Event System Module (System Hooks, Action Triggers)",
        "Information Module (Contact Us Forms, Sitemaps)",
        "Mail Module (Transaction Emails, Receipts, Password Resets)",
        "Startup Module (Dependency Injection, System Bootstrap)",
        "Tool Module (Internal Utility Scripts, Image Fetching, File Uploads)"
    ]

    # UAT (High-Level) File Path
    uat_file_path = f"{UAT_DIR}/UAT_Gherkin_Scenarios_{timestamp}.feature"

    print("\nGenerating Comprehensive UAT Gherkin Test Suite...")
    with open(uat_file_path, "w") as f:
        f.write("# OpenCart Comprehensive UAT (BDD) Test Suite\n\n")

    generated_gherkin_docs = []

    for module in modules_to_test:
        print(f"-> Analyzing '{module}' and writing test cases...")
        
        # We construct a clean camelCase or PascalCase tag from the module name
        tag_base = "".join(w for w in module.split("(")[0].split() if w.isalnum())
        module_tag = f"Module_{tag_base}"
        
        # We pass module_name and module_tag as partial variables to the prompt
        partial_prompt = GHERKIN_PROMPT.partial(module_name=module, module_tag=module_tag)
        
        qa_gherkin = RetrievalQA.from_chain_type(
            llm=llm,
            chain_type="stuff",
            # We dramatically increase `k` to 25 to grab as much code context as possible for each module
            retriever=db.as_retriever(search_kwargs={"k": 25}),
            chain_type_kwargs={"prompt": partial_prompt},
        )
        
        query = f"Analyze the code related to {module} and generate comprehensive Gherkin test scenarios covering the primary logic, inputs, valid states, and errors."
        result_gherkin = qa_gherkin.invoke({"query": query})
        
        with open(uat_file_path, "a") as f:
            f.write(f"\n# ==========================================\n")
            f.write(f"# MODULE: {module}\n")
            f.write(f"# ==========================================\n\n")
            f.write(result_gherkin.get("result", ""))
            f.write("\n\n")
            
        # Add generated scenario to Vector DB for traceability
        generated_gherkin_docs.append(
            Document(
                page_content=result_gherkin.get("result", ""),
                metadata={
                    "application": APP_NAME,
                    "module": module,
                    "type": "gherkin_scenario",
                    "source": uat_file_path
                }
            )
        )
            
    print(f"Full UAT Test Suite saved to {uat_file_path}!")
    
    print("Ingesting generated Gherkin Scenarios back into Vector DB for traceability...")
    db.add_documents(generated_gherkin_docs)
    db.persist()
    print("Gherkin Scenarios successfully injected into Vector DB!")

    # --- FUNCTIONAL DOCUMENT ---
    print("\nGenerating Functional Document from UAT Scenarios...")
    with open(uat_file_path, "r") as f:
        gherkin_content = f.read()

    functional_doc_prompt = f"""You are a senior product manager and software architect.
Based on the following Gherkin scenarios (BDD test cases) generated for an application, provide a high-level Functional Document of what this application does, its core capabilities, and the main features available to the end user. Focus on summarizing the features logically.

Gherkin Context:
{{gherkin_content[:50000]}}

Functional Document:"""

    response = llm.invoke(functional_doc_prompt)
    with open(f"{DOCS_DIR}/Functional_Document_{timestamp}.md", "w") as f:
        # ChatOpenAI returns an AIMessage, extract the content
        f.write(response.content if hasattr(response, 'content') else str(response))
    print(f"Functional Document saved to {DOCS_DIR}/Functional_Document_{timestamp}.md!")

def generate_change_specs(changed_docs):
    if not changed_docs:
        return
        
    print(f"\nAnalyzing {len(changed_docs)} Modified Files and Generating ST (System Test) Scenarios...")
    llm = ChatOpenAI(
        model=LLM_MODEL, 
        openai_api_base=RUNPOD_OLLAMA_URL,
        openai_api_key=RUNPOD_API_KEY,
        max_tokens=16384,
        request_timeout=36000 # 10 hour timeout
    )
    
    # Create the new nested directory structure for ST
    os.makedirs(ST_DIR, exist_ok=True)
    timestamp = datetime.datetime.now().strftime("%Y%m%d_%H%M%S")
    st_file_path = f"{ST_DIR}/ST_Delta_Scenarios_{timestamp}.feature"
    
    with open(st_file_path, "w") as f:
        f.write("# Granular System Test (ST) Scenarios based on recent code changes\n\n")

    for doc in changed_docs:
        filepath = doc.metadata.get("source", "unknown")
        print(f"-> Structuring automated tests for modified file: {filepath}")
        
        change_prompt = f"""You are a QA Architect. The code has recently been updated in this specific file: {filepath}.
Here is the updated logic of this file:
{doc.page_content[:15000]}

Identify the likely functionalities provided in this file and write extremely detailed Gherkin scenarios natively testing this updated explicit behavior. Focus ONLY on testing the capabilities of this file.
Format exactly inside a markdown block starting and ending with ```gherkin.
"""
        try:
            response = llm.invoke(change_prompt)
            with open(st_file_path, "a") as f:
                f.write(f"\n# ==========================================\n")
                f.write(f"# ST TARGET FILE: {filepath}\n")
                f.write(f"# ==========================================\n\n")
                # Handle AIMessage vs string
                f.write(response.content if hasattr(response, 'content') else str(response))
                f.write("\n\n")
        except Exception as e:
            print(f"Failed to generate ST scenarios for {filepath}: {e}")
            
    print(f"ST Test Suite saved to {st_file_path}!")

if __name__ == "__main__":
    texts, changed_docs = load_and_chunk_code(REPO_PATH)
    
    if not texts:
        print("No source code files found to process.")
    else:
        # Build Vector DB as usual (Full System Refresh)
        db = build_vector_db(texts)
        
        # If there are changes, generate the Delta Tests for modified files
        if changed_docs:
            print(f"Processing delta updates for {len(changed_docs)} files...")
            generate_change_specs(changed_docs)
            print("Delta updates complete. Now running full spec generation...")
            # Also run the full high-level spec generation to keep everything in sync
            generate_spec(db)
        else:
            print("No new file changes detected. Generating complete high-level specs...")
            generate_spec(db)
