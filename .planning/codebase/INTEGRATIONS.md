# External Integrations

**Analysis Date:** 2026-04-14

## APIs & External Services

**Google Gemini (optional, via marker-pdf):**
- Used for enhanced PDF layout detection, equation processing, table processing, image description, and handwriting recognition
- SDK/Client: Built into `marker-pdf==1.6.0` (`marker.services.gemini.GoogleGeminiService`)
- Auth: `--google_api_key` CLI flag or `GOOGLE_API_KEY` env var
- Default model: `gemini-2.0-flash`
- Referenced in: `marker_help.md` (marker-pdf CLI options)

**Anthropic Claude (optional, via marker-pdf):**
- Alternative LLM service for enhanced PDF processing
- SDK/Client: Built into `marker-pdf==1.6.0` (`marker.services.claude.ClaudeService`)
- Auth: `--claude_api_key` CLI flag
- Default model: `claude-3-7-sonnet-20250219`

**Ollama (optional, via marker-pdf):**
- Local LLM inference for enhanced PDF processing
- SDK/Client: Built into `marker-pdf==1.6.0` (`marker.services.ollama.OllamaService`)
- Default endpoint: `http://localhost:11434`
- Default model: `llama3.2-vision`

**Google Vertex AI (optional, via marker-pdf):**
- Cloud-based Gemini via Vertex AI endpoint
- SDK/Client: Built into `marker-pdf==1.6.0` (`marker.services.vertex.GoogleVertexService`)
- Auth: `--vertex_project_id` + `--vertex_location` (default: `us-central1`)

## Data Storage

**Databases:**
- None. The project is file-system based with no database.

**File Storage:**
- Local filesystem only. All data flows through directories:
  - `input/` - Source PDF files
  - `output/` - Intermediate processing results (markdown, puml, images, watermarked images, zip)
  - `GenOutputs/` - Final processed output folders, each containing markdown + images + PlantUML
  - `sourceMarkdownFull/` - Source markdown files awaiting processing (consumed by pipeline)
  - `markdownLibFull/` - Full library of reference AUTOSAR markdown documents
  - `AUTOSAR_MarkdownLib/` - AUTOSAR specification markdown library organized by AP/CP/FO
  - `pdfLib/` - Source PDF library
  - `preMarkdown/` - Pre-publication markdown (truncated with blog link)
  - `build/` - Build artifacts and intermediate content

**Caching:**
- None. No Redis, Memcached, or similar caching layer.

## Authentication & Identity

**Auth Provider:**
- None. No authentication system in the project. All tools run locally.
- API keys for optional LLM services are passed via CLI flags (not stored in project files).

## Monitoring & Observability

**Error Tracking:**
- None. No Sentry, DataDog, or similar error tracking service.
- JVM crash logs written as `hs_err_pid*.log` (Java/PlantUML errors)

**Logs:**
- Console output via PowerShell `Write-Host` with color-coded severity
- Log files generated ad-hoc:
  - `pdf2md.log` - PDF to Markdown conversion log
  - `pymupdf2md.log` - PyMuPDF conversion log
  - `optimize_md.log` - Markdown optimization log
  - `plantuml_validation.log` - PlantUML validation log
  - `_git_maintenance_logs/` - Timestamped git maintenance logs
- Log files are listed in `.gitignore` (*.log pattern)

## CI/CD & Deployment

**Hosting:**
- Local Windows desktop only. No cloud or server deployment.
- Final output is zipped and published manually to CSDN blog (kaiger666.blog.csdn.net)

**CI Pipeline:**
- None. No GitHub Actions, Jenkins, or other CI/CD configured.

## Environment Configuration

**Required env vars:**
- No mandatory environment variables for basic operation
- Optional (for LLM-enhanced marker-pdf):
  - `GOOGLE_API_KEY` - Google Gemini API access
  - `CLAUDE_API_KEY` - Anthropic Claude API access
  - `OLLAMA_BASE_URL` - Local Ollama endpoint (default: `http://localhost:11434`)

**Secrets location:**
- No secrets stored in project. API keys passed via CLI flags at runtime.
- `.env` file is listed in `.gitignore` but no `.env` file is tracked.

## Webhooks & Callbacks

**Incoming:**
- None.

**Outgoing:**
- None directly from scripts.
- Final content published to CSDN blog (kaiger666.blog.csdn.net) via manual upload.
- `process_markdown.ps1` appends blog links to truncated markdown files pointing to CSDN.

## External Tools Invoked

**marker-pdf CLI:**
- Command: `marker` (installed via `marker-pdf` pip package)
- Used by: `pdfFolder2Markdown.ps1`, `batch_marker_process.ps1`
- Options: `--workers`, `--output_dir`, `--output_format`, `--skip_existing`, `--languages`
- Downloads: Automatically fetches deep learning models on first run

**PlantUML JAR:**
- File: `plantuml.jar` or `plantuml202501.jar` (project root)
- Download: Automatically downloaded from `https://github.com/plantuml/plantuml/releases/download/v1.202310/plantuml-1.2023.10.jar` if missing (see `PlantUML2Image.ps1`)
- Invoked via: `java -jar plantuml.jar -verbose -charset UTF-8 -t png ...`
- Config: Creates `%APPDATA%\plantuml\config.txt` with DPI/scale/max dimensions
- Used by: `PlantUML2Image.ps1`

**pyenv-win:**
- Python version manager for Windows
- Mirror configured: `https://registry.npmmirror.com/-/binary/python`
- Settings file: `$env:PYENV_ROOT\settings.ini`
- Used by: `setup.ps1` to install and pin Python 3.10.5

**pip:**
- Configured in `setup.ps1` to use `--extra-index-url https://download.pytorch.org/whl/cu118` for CUDA PyTorch builds
- Supports offline installation from `F:\PythonWheel` directory

## Data Flow Integrations

**AUTOSAR Markdown Library:**
- `AUTOSAR_MarkdownLib/` contains pre-existing AUTOSAR specification markdown files organized into `AP/` (Classic Platform), `CP/` (Adaptive Platform), `FO/` (Foundation) subdirectories
- These serve as source material for the content generation pipeline
- Each release directory (e.g., `R24-11/`) contains markdown files used as input to `GenPipeline.md` orchestration

**CSDN Blog Publishing:**
- `process_markdown.ps1` truncates final markdown to 2/3 length and appends link to `https://kaiger666.blog.csdn.net/`
- Watermark script (`add_watermark.py`) embeds "CSDN@KaiGer666" copyright into images
- EXIF metadata includes copyright, author ("张凯"), and software ("WatermarkPro")

---

*Integration audit: 2026-04-14*
