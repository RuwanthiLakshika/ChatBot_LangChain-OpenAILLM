# ChatBot_LangChain-OpenAILLM

A small example chatbot using LangChain and Google's Generative AI (via the `langchain-google-genai` / `google-generativeai` integration). The project demonstrates how to wire environment secrets, launch a Jupyter notebook demo, and run a tiny FastAPI app for testing.

**Repository structure**

- `app/` — notebook and application code
	- `01_chatbot_langchain_openai.ipynb` — interactive demo notebook
	- `app.py`, `llm.py`, `entity.py`, `prompt.py`, `logger.py` — helper modules
	- `requirements.txt` — dependency list for the `app/`
- `setup_env.bat` — convenience script for CMD users (loads `.env`, installs deps, starts notebook)
- `setup_env.ps1` — convenience script for PowerShell users (same as above)

Requirements
- Python 3.8+
- `pip`, `jupyter` on PATH

Environment
- Create `app/.env` with your Google API key:

```
GOOGLE_API_KEY=your_api_key_here
```

- Do not commit `app/.env` to version control. Add it to `.gitignore`.

Quick setup

- Run the PowerShell helper (recommended on Windows PowerShell):

```powershell
powershell -ExecutionPolicy Bypass -File setup_env.ps1
```

- Or run the batch script in CMD:

```cmd
setup_env.bat
```

- Manual install (if you prefer):

```bash
pip install -r app/requirements.txt
cd app
jupyter notebook 01_chatbot_langchain_openai.ipynb
```

Notes about `.env` and Jupyter
- A plain `.env` file is not automatically visible inside a Jupyter kernel unless the notebook process inherits the environment. The provided `setup_env` scripts load `app/.env` into the shell and then start Jupyter so the kernel inherits `GOOGLE_API_KEY`.
- Alternatively, load variables from `.env` inside the notebook using `python-dotenv`. Example first cell:

```python
from dotenv import load_dotenv
import os

load_dotenv('.env')  # when run from the `app/` folder
print('GOOGLE_API_KEY set?', bool(os.getenv('GOOGLE_API_KEY')))
```

Running the demo API
- The repository includes a small FastAPI app (`app/app.py`). When dependencies are installed you can run it with:

```bash
uvicorn app:app --reload --port 8000
```

Contributing
- Open issues or PRs for fixes or improvements. Keep secrets out of commits.

License
- MIT (or specify your preferred license)
