# Architecture

**Analysis Date:** 2026-04-14

## Pattern Overview

**Overall:** Pipeline-driven document conversion toolkit with AI-assisted content generation

**Key Characteristics:**
- Orchestration via Markdown instruction files consumed by Claude/AI agents (Gen*.md files act as pipeline stages)
- PowerShell scripts for file I/O, batch processing, and system operations
- Python modules for image analysis and watermarking (computer vision)
- PlantUML as the diagram generation engine (Java-based, invoked via JAR)
- No web server or API layer -- this is a local CLI/desktop toolchain
- Pipeline state is represented as directory structures (folders = processing status)

## Layers

**Pipeline Orchestration Layer:**
- Purpose: Defines the multi-step document generation workflow as Markdown instructions consumed by an AI agent
- Location: `GenPipeline.md`, `GenPrepare.md`, `GenCreatePlantUML.md`, `GenCreateMarkdown.md`, `GenReviewMarkdown.md`, `GenEndProcess.md`, `GenReviewPlantUML.md`, `RepairPlantUML.md`, `GenScript.md`
- Contains: Step-by-step instructions in natural language (Chinese) that direct an AI agent (Claude/Cursor) to read source documents, generate PlantUML diagrams, create markdown articles, review formatting, and package output
- Depends on: All other layers
- Used by: Human operator invokes the pipeline via an AI coding assistant

**PDF Conversion Layer:**
- Purpose: Converts AUTOSAR PDF documents to Markdown using the `marker` tool
- Location: `pdfFolder2Markdown.ps1`, `batch_marker_process.ps1`, `setup.ps1`, `config.yaml`
- Contains: PowerShell scripts that invoke the `marker` CLI tool for batch PDF-to-Markdown conversion
- Depends on: `marker-pdf` Python package, Python virtual environment (`.venv/`)
- Used by: Pipeline orchestration layer (pre-processing step)

**Diagram Generation Layer:**
- Purpose: Renders PlantUML `.puml` files into PNG images
- Location: `PlantUML2Image.ps1`, `plantuml.jar`, `plantuml202501.jar`
- Contains: PowerShell script that invokes `java -jar plantuml.jar` to convert `.puml` files to PNG images at 300 DPI
- Depends on: Java runtime, PlantUML JAR file
- Used by: Pipeline orchestration layer (after PlantUML creation step)

**Image Processing Layer:**
- Purpose: Adds copyright watermarks to generated diagram images and detects error diagrams
- Location: `add_watermark.py`, `batch_detector.py`, `scripts/diagram_detector.py`, `scripts/plantuml_repair.py`, `imgAddCopyRight.ps1`
- Contains:
  - `add_watermark.py`: PIL-based tiled watermark overlay with copyright metadata (EXIF)
  - `scripts/diagram_detector.py`: OpenCV + scikit-learn KMeans image classifier detecting dark-background/green-red-text diagrams (identifies rendering errors)
  - `batch_detector.py`: Batch directory scanner using `diagram_detector`
  - `scripts/plantuml_repair.py`: Automated PlantUML syntax optimizer (adds skinparam settings, optimizes relationship lines)
- Depends on: Pillow, piexif, OpenCV, scikit-learn, numpy, torch
- Used by: Pipeline orchestration layer (post-diagram-generation quality check)

**File Management Layer:**
- Purpose: Moves, renames, copies, and packages files between pipeline stages
- Location: `rename_output_files.ps1`, `copy_pdf_files.ps1`, `copy_markdown_source.ps1`, `copy_markdown_to_parent.ps1`, `zip_image_water.ps1`, `zip_image_water_md.ps1`, `process_markdown.ps1`, `AsToFix_copy_sourceMD_files.ps1`, `create_folders.bat`, `scripts/find_error_diagrams.ps1`, `scripts/forRepair/check_output_images.ps1`, `scripts/forRepair/move_first_folder.ps1`
- Contains: PowerShell scripts for file system operations between pipeline stages
- Depends on: File system only (no external packages)
- Used by: Pipeline orchestration layer (between each pipeline stage)

**Quality Assurance Layer:**
- Purpose: Validates output quality and routes defective outputs for rework
- Location: `scripts/find_error_diagrams.ps1`, `scripts/forRepair/check_output_images.ps1`, `scripts/forRepair/move_first_folder.ps1`
- Contains: Scripts that scan generated images using `diagram_detector.py` and move failing folders to `GenOutputs/AsToFix/` for re-processing
- Depends on: Image processing layer (`diagram_detector.py`)
- Used by: Human operator or CI step after batch generation

**Reference/Template Layer:**
- Purpose: Provides style guides, templates, and syntax references for content generation
- Location: `PlantUML_Template_Guide.md`, `AUTOSAR_PlantUML_Explanation_Guide.md`, `Article_Format_Guide.md`, `PlantUMLLanguageReferenceGuidezh/`, `PlantUML错误识别与修正指南.md`
- Contains: Markdown documents that define formatting standards for PlantUML diagrams and final articles
- Depends on: None
- Used by: AI agent during content generation (referenced by Gen*.md pipeline instructions)

**Data/Library Layer:**
- Purpose: Stores source PDFs, pre-converted Markdown, and reference materials
- Location: `pdfLib/`, `markdownLib/`, `markdownLibFull/`, `sourceMarkdown/`, `sourceMarkdownFull/`, `input/`, `AUTOSAR_MarkdownLib/`, `markdown_R24_11/`
- Contains: Raw AUTOSAR specification PDFs and their Markdown conversions
- Depends on: None
- Used by: PDF conversion layer (input), pipeline orchestration layer (source material)

## Data Flow

**Main Pipeline (PDF Source):**

1. PDF documents placed in `input/` directory
2. `setup.ps1` initializes Python virtual environment and installs dependencies
3. `pdfFolder2Markdown.ps1` or `batch_marker_process.ps1` converts PDFs to Markdown using `marker` tool
4. AI agent reads `GenPipeline.md` which chains: `GenPrepare` -> `GenCreatePlantUML` -> `GenCreateMarkdown` -> `GenReviewMarkdown` -> `GenEndProcess`
5. Each Gen*.md file instructs the AI agent to read source Markdown, generate PlantUML diagrams, create explanatory articles, review formatting
6. `PlantUML2Image.ps1` renders `.puml` files to PNG images in `output/images/`
7. `imgAddCopyRight.ps1` invokes `add_watermark.py` to add watermarks, outputs to `output/image_water/`
8. `process_markdown.ps1` truncates articles to 2/3 length with blog redirect link
9. `copy_pdf_files.ps1` copies source PDF to `output/image_water/`
10. `zip_image_water.ps1` packages everything into a ZIP file
11. `rename_output_files.ps1` renames `output/` to the document name and moves it to `GenOutputs/`

**Main Pipeline (Markdown Source):**

1. Source Markdown files placed in `sourceMarkdownFull/`
2. AI agent follows same `GenPipeline.md` chain but source is pre-existing Markdown
3. `copy_markdown_source.ps1` copies Markdown instead of PDF in the packaging step
4. `zip_image_water_md.ps1` packages using Markdown filename for the ZIP

**Quality Control Flow:**

1. `scripts/find_error_diagrams.ps1` scans each folder in `GenOutputs/`
2. For each folder, runs `diagram_detector.py` on PNG images in `image_water/` subfolder
3. If error diagrams detected (dark background + green/red text), folder moved to `GenOutputs/AsToFix/`
4. Also checks `finalMarkdownModified/` for valid markdown (>3KB)
5. `scripts/forRepair/move_first_folder.ps1` moves AsToFix folders back to `output/` for re-processing
6. AI agent can manually fix `.puml` files using `RepairPlantUML.md` instructions

**State Management:**
- Pipeline state is directory-based: folders in `GenOutputs/` = completed, `GenOutputs/AsToFix/` = needs rework, `GenOutputs/ToUpload/` = ready for upload
- The `output/` directory is ephemeral -- created, filled, renamed, and moved per document
- Source material tracking: files are deleted from `sourceMarkdownFull/` after successful processing

## Key Abstractions

**Pipeline Instruction Files (Gen*.md):**
- Purpose: Represent each pipeline stage as a Markdown document with natural language instructions
- Examples: `GenPipeline.md`, `GenCreatePlantUML.md`, `GenCreateMarkdown.md`, `GenReviewMarkdown.md`, `GenEndProcess.md`
- Pattern: Each file uses bracketed placeholders like `[源Markdown]`, `[PlantUML输出文件夹]`, `[目标markdown]` that are resolved by the AI agent based on context. Files cross-reference each other forming a linked chain.

**Diagram Error Detector:**
- Purpose: Identifies PlantUML rendering errors by analyzing output images
- Examples: `scripts/diagram_detector.py`
- Pattern: Computer vision classifier using KMeans color clustering. Detects dark background with green/red text elements, which indicates PlantUML error output (syntax errors produce dark diagrams with colored error messages).

**Watermark Engine:**
- Purpose: Applies tiled, rotated copyright watermarks to images with EXIF metadata
- Examples: `add_watermark.py`
- Pattern: PIL-based RGBA compositing with configurable angle (15 degrees), opacity (0.25), and tiling. Adds EXIF copyright metadata via piexif.

## Entry Points

**Environment Setup:**
- Location: `setup.ps1`
- Triggers: Manual execution before first run or after environment reset
- Responsibilities: Creates Python 3.10.5 virtual environment via pyenv, installs dependencies from `requirements.txt`, creates `input/` and `output/` directories, verifies `marker` tool availability

**PDF Batch Conversion:**
- Location: `pdfFolder2Markdown.ps1`, `batch_marker_process.ps1`
- Triggers: Manual execution with PDF files in `input/`
- Responsibilities: Recursively finds PDF-containing folders, invokes `marker` CLI tool for each, manages parallel workers

**AI Pipeline Execution:**
- Location: `GenPipeline.md`
- Triggers: Human operator prompts AI agent (Claude/Cursor) with the pipeline instructions
- Responsibilities: Chains all Gen*.md stages into a single execution flow for one document at a time

**Quality Scan:**
- Location: `scripts/find_error_diagrams.ps1`
- Triggers: Manual execution after batch processing
- Responsibilities: Validates all generated outputs in `GenOutputs/`, routes defective ones to `AsToFix/`

**Git Maintenance:**
- Location: `git_maintenance_oneclick.ps1`
- Triggers: Manual execution for repo cleanup
- Responsibilities: Reflog expire, repack, aggressive GC with optional backup

## Error Handling

**Strategy:** Multi-layer with human-in-the-loop

**Patterns:**
- PowerShell scripts use `$ErrorActionPreference = "Stop"` and try/catch blocks with descriptive error messages
- Python scripts use try/catch with fallback behaviors (e.g., `add_watermark.py` tries multiple font paths)
- Pipeline has a built-in rework loop: failed outputs go to `AsToFix/`, can be moved back to `output/` for re-processing
- PlantUML rendering errors are detected automatically via image classification (`diagram_detector.py`) rather than parsing PlantUML error output
- `scripts/forRepair/check_output_images.ps1` copies failing `.puml` and image pairs to separate `toFixPuml/` and `toFixImages/` directories for targeted manual repair

## Cross-Cutting Concerns

**Logging:** PowerShell `Write-Host` with colored output (ForegroundColor). Python `print()` statements. No structured logging framework. Git maintenance script writes timestamped logs to `_git_maintenance_logs/`.

**Validation:** Post-generation quality checks via image classification. Markdown file size validation (>3KB threshold). PlantUML syntax validation via rendering success/failure.

**Authentication:** None required (local desktop toolchain). Watermark contains author attribution (`CSDN@KaiGer666`).

**Encoding:** UTF-8 enforced throughout. PowerShell scripts set `[Console]::OutputEncoding = [System.Text.Encoding]::UTF8`. PlantUML invoked with `-charset UTF-8`.

**Platform:** Windows-only (PowerShell scripts, pyenv-win, Windows path separators). Python components are cross-platform in principle but the orchestration is Windows-specific.

---

*Architecture analysis: 2026-04-14*
