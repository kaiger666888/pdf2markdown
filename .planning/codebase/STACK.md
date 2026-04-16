# Technology Stack

**Analysis Date:** 2026-04-14

## Languages

**Primary:**
- Python 3.10.5 - Image processing, diagram detection, PlantUML repair, watermarking. All Python source files are in project root and `scripts/`.
- PowerShell 5.x - Primary scripting language for orchestration. All `.ps1` files drive the pipeline stages (PDF conversion, file management, zip packaging, git maintenance).

**Secondary:**
- Batch (`.bat`) - Minimal usage for simple tasks (`copy_markdown_to_parent.bat`, `create_folders.bat`).
- PlantUML DSL - Domain-specific language for UML diagrams stored as `.puml` files.

## Runtime

**Environment:**
- Windows 11 Pro - Sole target platform
- Python 3.10.5 managed via pyenv-win (see `.python-version`)
- Java Runtime - Required for PlantUML JAR execution (`plantuml.jar`, `plantuml202501.jar`)
- CUDA 11.8 - Required for PyTorch GPU acceleration (marker-pdf uses deep learning models)

**Package Manager:**
- pip (via `requirements.txt`) - Python dependency management
- Lockfile: Not present (no `Pipfile.lock`, `uv.lock`, or `poetry.lock`)
- Local wheel support: `setup.ps1` checks `F:\PythonWheel` for offline `.whl` packages

## Frameworks

**Core:**
- marker-pdf 1.6.0 - PDF to Markdown conversion engine using deep learning models for layout detection, OCR, and structure extraction
- PyTorch 2.5.1 (CUDA 11.8) - Deep learning runtime powering marker-pdf's models
- TorchVision 0.20.1 - Computer vision utilities for PyTorch

**Image Processing:**
- OpenCV (opencv-python >= 4.6.0) - Image reading, resizing, color space conversion
- Pillow (PIL) - Image creation, watermark overlay, format conversion
- scikit-learn >= 1.0.0 - KMeans clustering for color analysis in diagram detection
- NumPy >= 1.22.0 - Array operations for pixel analysis

**Diagram Generation:**
- PlantUML (JAR-based, v1.2023.10) - UML diagram rendering to PNG/SVG. Invoked via `java -jar plantuml.jar`

## Key Dependencies

**Critical:**
- `marker-pdf==1.6.0` - Core PDF-to-Markdown conversion; depends on PyTorch models for layout detection and OCR
- `torch==2.5.1` - GPU-accelerated tensor operations for marker-pdf's neural models
- `torchvision==0.20.1` - Preprocessing pipelines for vision models
- `torchaudio==2.5.1` - Installed alongside torch/torchvision (CUDA 11.8 builds)

**Image Analysis:**
- `opencv-python>=4.6.0` - Used in `scripts/diagram_detector.py` for reading images and color conversion
- `scikit-learn>=1.0.0` - KMeans clustering for dominant color extraction in diagram detection
- `numpy>=1.22.0` - Pixel-level array operations

**Utility:**
- `tqdm>=4.64.0` - Progress bar display
- `piexif` - EXIF metadata manipulation for copyright embedding in watermarked images (installed on-demand by `imgAddCopyRight.ps1`)
- `Pillow` - Watermark overlay and image compositing in `add_watermark.py`

**Infrastructure:**
- `pyenv-win` - Python version manager for Windows; configured with mirror `https://registry.npmmirror.com/-/binary/python`

## Configuration

**Environment:**
- `config.yaml` - Main configuration file with directory paths, conversion parameters (batch_size, workers, languages, output_format), and advanced options (force_ocr, strip_existing_ocr)
- `.python-version` - Pins Python to 3.10.5 for pyenv-win
- Virtual environment at `.venv/` (activated per-script via `.venv\Scripts\Activate.ps1`)

**Build:**
- `requirements.txt` - Python package manifest with `--extra-index-url` for PyTorch CUDA 11.8 wheels
- `setup.ps1` - Full environment bootstrap script (installs Python via pyenv, creates venv, installs dependencies, creates directories)

**LLM Integration (optional, via marker-pdf):**
- marker-pdf supports optional LLM services for enhanced processing:
  - Google Gemini (`gemini-2.0-flash`) via `--google_api_key`
  - Anthropic Claude (`claude-3-7-sonnet-20250219`) via `--claude_api_key`
  - Ollama local (`llama3.2-vision`) via `--ollama_base_url`
  - Google Vertex AI via `--vertex_project_id` / `--vertex_location`
- These are optional; basic PDF conversion runs without LLM services

## Platform Requirements

**Development:**
- Windows 10/11 with PowerShell 5.1+
- NVIDIA GPU with CUDA 11.8 support (project targets RTX 3060 Ti per `setup.ps1` comments)
- Java 8+ runtime for PlantUML JAR execution
- pyenv-win for Python version management
- Git for version control
- Minimum 8GB RAM recommended (deep learning models + image processing)

**Production:**
- Local desktop usage only - no server deployment
- Input PDFs placed in `input/` directory
- Output Markdown + images generated in `output/` then moved to `GenOutputs/`
- Final packaged zip files created for CSDN blog publication

---

*Stack analysis: 2026-04-14*
