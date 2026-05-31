import os
from pathlib import Path
from dotenv import load_dotenv
from langchain_google_genai import ChatGoogleGenerativeAI


def get_llm():
    """Return a configured LangChain LLM instance using Google Gemini.

    Expects GOOGLE_API_KEY in `.env` file or environment variables.
    """
    # Load .env from current directory
    env_path = Path.cwd() / ".env"
    if env_path.exists():
        load_dotenv(env_path)
    else:
        load_dotenv()

    google_api_key = os.getenv("GOOGLE_API_KEY")

    if google_api_key:
        os.environ["GOOGLE_API_KEY"] = google_api_key
        llm = ChatGoogleGenerativeAI(
            model=os.getenv("GOOGLE_MODEL", "gemini-2.5-flash"),
            temperature=float(os.getenv("GOOGLE_TEMPERATURE", "0")),
        )
        return llm

    raise RuntimeError(
        "No Google API configuration found. Set GOOGLE_API_KEY in your environment or .env file."
    )
