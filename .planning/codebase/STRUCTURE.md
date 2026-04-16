# Codebase Structure

**Analysis Date:** 2026-04-14

## Directory Layout

```
pdf2markdown/
├── .cursor/                         # Cursor IDE configuration
│   ├── finalMarkdownModified/       # (empty) Cursor output staging
│   └── rules/
│       └── terminalrule.mdc         # Cursor rule: assume paths exist
├── .planning/                       # GSD planning documents
│   └── codebase/                    # Codebase analysis docs (this file)
├── .venv/                           # Python 3.10.5 virtual environment
├── AUTOSAR_MarkdownLib/             # Pre-converted AUTOSAR Markdown library
│   ├── AP/                          # Adaptive Platform docs
│   ├── CP/                          # Classic Platform docs
│   └── FO/                          # Foundation docs
├── GenOutputs/                      # Pipeline output artifacts
│   ├── AsToFix/                     # Failed outputs awaiting rework
│   └── ToUpload/                    # Validated outputs ready for upload
├── PlantUMLLanguageReferenceGuidezh/# Chinese PlantUML language reference
├── build/                           # Example build output (AUTOSAR OS)
│   ├── puml/                        # Generated PlantUML files
│   ├── images/                      # Rendered PNG images
│   ├── image_water/                 # Watermarked images
│   ├── preMarkdown/                 # Pre-processed Markdown chapters
│   └── AUTOSAR_OS_解析/             # Example output subfolder
├── input/                           # Source PDF files for conversion
├── markdown_R24_11/                 # AUTOSAR R24-11 Markdown library
├── markdownLib/                     # Markdown library (gitignored)
├── markdownLibFull/                 # Full Markdown library (gitignored)
├── pdfLib/                          # Source PDF library (gitignored)
├── pipelines/                       # Additional pipeline instructions
│   └── PlantUML_Repair.md           # Batch PlantUML repair instructions
├── preMarkdown/                     # Pre-processed Markdown (gitignored)
├── scripts/                         # Python and PowerShell utility scripts
│   ├── diagram_detector.py          # Image classifier for error detection
│   ├── plantuml_repair.py           # Automated PlantUML syntax optimizer
│   ├── find_error_diagrams.ps1      # Batch quality scanner for GenOutputs
│   └── forRepair/                   # Repair workflow scripts
│       ├── check_output_images.ps1  # Single-folder image checker
│       └── move_first_folder.ps1    # Move AsToFix folder back to output
├── sourceMarkdown/                  # Source Markdown files (committed samples)
├── sourceMarkdownFull/              # Full source Markdown (gitignored)
├── 2025年终总结/                     # Year-end summary content
│   ├── PlantUML2Image.ps1           # Copy of PlantUML2Image for summary
│   ├── convert_puml.ps1             # PUML converter for summary article
│   ├── Article.md                   # Summary article draft
│   └── puml/                        # Summary PlantUML files
├── _git_maintenance_logs/           # Git maintenance log output
```

## Directory Purposes

**`scripts/`:**
- Purpose: Reusable Python modules and PowerShell utilities for image processing, error detection, and PlantUML repair
- Contains: `.py` and `.ps1` files
- Key files:
  - `scripts/diagram_detector.py` -- Core image classifier (imported by `batch_detector.py` and `find_error_diagrams.ps1`)
  - `scripts/plantuml_repair.py` -- Batch PlantUML optimizer for GenOutputs
  - `scripts/find_error_diagrams.ps1` -- Quality gate script for GenOutputs
  - `scripts/forRepair/check_output_images.ps1` -- Single-output-folder image checker
  - `scripts/forRepair/move_first_folder.ps1` -- Repair workflow: moves AsToFix folder back to `output/`

**`GenOutputs/`:**
- Purpose: Final resting place for all pipeline outputs, organized by document name
- Contains: One subfolder per processed AUTOSAR document, each with the structure: `puml/`, `images/`, `image_water/`, `finalMarkdown/`, `finalMarkdownModified/`, `sourceMD/`, `preMarkdown/`
- Key subdirectories:
  - `GenOutputs/AsToFix/` -- Documents that failed quality checks
  - `GenOutputs/ToUpload/` -- Documents that passed all checks

**`build/`:**
- Purpose: Example of a completed pipeline run (AUTOSAR OS article)
- Contains: PlantUML files, rendered images, watermarked images, pre-chapter Markdown, and final article
- Key files: `build/AUTOSAR_OS_最终.md` (final merged article)

**`sourceMarkdown/`:**
- Purpose: Committed sample of AUTOSAR specification Markdown files used as pipeline input
- Contains: ~80+ `.md` files with names like `AUTOSAR_SWS_*.md`, `AUTOSAR_EXP_*.md`, `AUTOSAR_RS_*.md`, `AUTOSAR_TPS_*.md`
- Key pattern: Files follow AUTOSAR naming convention: `{Standard}_{Type}_{Module}.md` where Type = SWS (Software Specification), EXP (Explanation), RS (Requirements Specification), TPS (Template)

**`pipelines/`:**
- Purpose: Additional pipeline instruction documents
- Contains: `PlantUML_Repair.md` (batch repair instructions for AI agent)

**`.cursor/rules/`:**
- Purpose: Cursor IDE rule configuration
- Contains: `terminalrule.mdc` -- Tells the AI agent to assume all output paths already exist (no need to create directories)

## Key File Locations

**Entry Points:**
- `setup.ps1`: Environment initialization (Python venv, dependencies, directories)
- `pdfFolder2Markdown.ps1`: PDF-to-Markdown batch conversion
- `batch_marker_process.ps1`: Alternative PDF batch processor
- `GenPipeline.md`: Main AI pipeline instruction chain

**Pipeline Instructions (Gen*.md):**
- `GenPipeline.md`: Top-level pipeline orchestrator
- `GenPrepare.md`: Pre-processing (copy source Markdown to output)
- `GenCreatePlantUML.md`: PlantUML diagram generation instructions
- `GenCreateMarkdown.md`: Article content generation instructions
- `GenReviewMarkdown.md`: Article format review and fix
- `GenReviewPlantUML.md`: PlantUML review and optimization
- `GenEndProcess.md`: Post-processing (truncate, package, zip)
- `GenScript.md`: Quality check script generation instructions

**Configuration:**
- `config.yaml`: Conversion parameters (batch size, workers, language, output format)
- `requirements.txt`: Python dependencies (torch, marker-pdf, opencv, scikit-learn, numpy)
- `.python-version`: Python version pin (3.10.5)

**Core Logic:**
- `add_watermark.py`: Copyright watermark engine
- `batch_detector.py`: Batch image error detector
- `scripts/diagram_detector.py`: Single image error classifier (KMeans)
- `scripts/plantuml_repair.py`: PlantUML syntax optimizer

**File Operations:**
- `PlantUML2Image.ps1`: PlantUML to PNG renderer
- `imgAddCopyRight.ps1`: Watermark wrapper (invokes `add_watermark.py`)
- `process_markdown.ps1`: Markdown truncation for preview
- `rename_output_files.ps1`: Output directory renaming and moving
- `copy_pdf_files.ps1`: PDF source file copier
- `copy_markdown_source.ps1`: Markdown source file copier
- `copy_markdown_to_parent.ps1`: Recursive Markdown file promotion
- `zip_image_water.ps1`: ZIP packaging (PDF-based naming)
- `zip_image_water_md.ps1`: ZIP packaging (Markdown-based naming)
- `AsToFix_copy_sourceMD_files.ps1`: Source MD recovery from AsToFix folders

**Reference Documents:**
- `PlantUML_Template_Guide.md`: PlantUML style guide (33KB)
- `AUTOSAR_PlantUML_Explanation_Guide.md`: PlantUML explanation format guide
- `Article_Format_Guide.md`: Final article formatting guide
- `PlantUMLLanguageReferenceGuidezh/PlantUMLLanguageReferenceGuidezh.md`: Chinese PlantUML reference
- `PlantUML错误识别与修正指南.md`: PlantUML error identification guide
- `marker_help.md`: Marker tool help output (86KB)
- `pdfFolder2Markdown使用说明.md`: Usage documentation for PDF conversion script

**Repair Workflow:**
- `RepairPlantUML.md`: Manual PlantUML repair instructions for AI agent
- `RepairPlantUML_creator.md`: Instructions to create repair scripts
- `scripts/forRepair/check_output_images.ps1`: Image quality checker
- `scripts/forRepair/move_first_folder.ps1`: AsToFix-to-output mover

**Infrastructure:**
- `git_maintenance_oneclick.ps1`: Git repo maintenance (reflog, repack, GC)
- `create_folders.bat`: Creates standard output directory structure
- `plantuml.jar`: PlantUML rendering engine (v1.2023.10)
- `plantuml202501.jar`: Alternative PlantUML version

## Naming Conventions

**Files:**
- PowerShell scripts: `snake_case.ps1` or `PascalCase.ps1` (mixed convention)
  - snake_case examples: `copy_pdf_files.ps1`, `zip_image_water.ps1`, `batch_marker_process.ps1`
  - PascalCase examples: `PlantUML2Image.ps1`, `AsToFix_copy_sourceMD_files.ps1`
- Python scripts: `snake_case.py` (consistent)
  - Examples: `add_watermark.py`, `batch_detector.py`, `diagram_detector.py`
- Pipeline instructions: `Gen{StageName}.md` pattern
  - Examples: `GenPipeline.md`, `GenCreatePlantUML.md`, `GenEndProcess.md`
- Guide documents: `PascalCase_指南.md` or `PascalCase_Guide.md` (mixed Chinese/English)
  - Examples: `Article_Format_Guide.md`, `PlantUML_Template_Guide.md`
- Batch files: `snake_case.bat`
  - Example: `create_folders.bat`

**Directories:**
- `PascalCase/` for tooling and library directories: `GenOutputs/`, `AUTOSAR_MarkdownLib/`
- `snake_case/` for data and processing directories: `sourceMarkdown/`, `pdfLib/`, `markdownLib/`
- `camelCase/` for special directories: `image_water/`, `finalMarkdown/`

**Output Directory Structure (per document):**
- Each processed document creates a folder under `GenOutputs/` with this internal structure:
  ```
  {DocumentName}/
  ├── puml/                    # PlantUML source files
  ├── images/                  # Rendered PNG images
  ├── image_water/             # Watermarked PNG images
  ├── sourceMD/                # Source Markdown used for generation
  ├── finalMarkdown/           # Generated article with PlantUML references
  ├── finalMarkdownModified/   # Reviewed and corrected article
  └── preMarkdown/             # Truncated preview version
  ```

## Where to Add New Code

**New Pipeline Stage:**
- Primary instruction: Create a new `Gen{StageName}.md` file in the project root
- Integration: Add the new stage to the step sequence in `GenPipeline.md`
- Example: A new "GenAddTableOfContents.md" stage would be added between existing steps

**New Python Image Processing Module:**
- Implementation: `scripts/{module_name}.py`
- Import pattern: Import from `scripts.diagram_detector` uses relative path resolution
- Invocation: Create a corresponding `.ps1` wrapper script in project root or `scripts/`

**New PowerShell Utility Script:**
- For pipeline operations: Project root (e.g., `new_file_operation.ps1`)
- For repair/maintenance: `scripts/forRepair/{script_name}.ps1`

**New Quality Check Script:**
- Implementation: `scripts/{check_name}.ps1`
- Pattern: Follow `find_error_diagrams.ps1` -- activate venv, call Python detector, move folders

**New Reference Document:**
- Style guides: Project root as `{Name}_Guide.md`
- Pipeline instructions: `pipelines/{PipelineName}.md`

**New Data Source:**
- PDF files: Place in `input/` directory
- Markdown source: Place in `sourceMarkdownFull/` (gitignored) or `sourceMarkdown/` (committed)
- Reference PlantUML: Place in `PlantUMLLanguageReferenceGuidezh/`

## Special Directories

**`.venv/`:**
- Purpose: Python 3.10.5 virtual environment with all dependencies
- Generated: Yes (by `setup.ps1`)
- Committed: No (gitignored)

**`output/`:**
- Purpose: Ephemeral working directory for current pipeline run
- Generated: Yes (by `create_folders.bat` or pipeline scripts)
- Committed: No (gitignored)
- Note: Gets renamed and moved to `GenOutputs/` at end of each pipeline run

**`GenOutputs/`:**
- Purpose: Persistent storage of all completed pipeline outputs
- Generated: Yes (by `rename_output_files.ps1`)
- Committed: No (gitignored)
- Subdirectories: `AsToFix/` (failed), `ToUpload/` (passed), plus document-named folders

**`sourceMarkdownFull/`:**
- Purpose: Complete set of source Markdown files for pipeline consumption
- Generated: Partially (populated by `AsToFix_copy_sourceMD_files.ps1` recovery)
- Committed: No (gitignored)
- Note: Files are deleted after successful processing to track progress

**`pdfLib/`, `markdownLib/`, `markdownLibFull/`:**
- Purpose: Source material libraries (PDFs and pre-existing Markdown)
- Generated: No (manually populated)
- Committed: No (gitignored)

**`build/`:**
- Purpose: Example of a completed pipeline run (AUTOSAR OS article)
- Generated: Yes (pipeline output)
- Committed: Yes (serves as reference example)

**`_git_maintenance_logs/`:**
- Purpose: Timestamped logs from `git_maintenance_oneclick.ps1`
- Generated: Yes
- Committed: Yes

**`.cursor/`:**
- Purpose: Cursor IDE configuration including rules for AI agent behavior
- Generated: Partially
- Committed: Yes

**`2025年终总结/`:**
- Purpose: Year-end summary article content (standalone, not part of main pipeline)
- Generated: No (hand-crafted content)
- Committed: Yes

---

*Structure analysis: 2026-04-14*
