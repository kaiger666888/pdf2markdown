# Coding Conventions

**Analysis Date:** 2026-04-14

## Project Overview

This is a **pipeline/automation toolchain** (not a library or web app). The codebase converts PDF documents to Markdown with PlantUML diagrams, adds watermarks, and packages output for publication. It consists of **Python utility scripts** orchestrated by **PowerShell batch scripts**. There is no formal application framework.

## Languages

**Primary:**
- **PowerShell** (~1900 lines across 17 `.ps1` files) - Pipeline orchestration, file system operations, batch processing
- **Python 3.10.5** (~450 lines across 4 `.py` files) - Image processing, diagram detection, PlantUML optimization

**Secondary:**
- **Batch (.bat)** - Simple folder creation and file copy helpers
- **PlantUML** - Diagram source files in `build/puml/` and `output/puml/`
- **YAML** - Configuration via `config.yaml`

## Naming Patterns

**Python Files:**
- Use `snake_case` for file names: `add_watermark.py`, `batch_detector.py`, `diagram_detector.py`, `plantuml_repair.py`
- No `__init__.py` files; `scripts/` is a plain directory, not a Python package

**PowerShell Files:**
- Use `PascalCase` or `camelCase` inconsistently for file names:
  - PascalCase: `PlantUML2Image.ps1`, `PlantUML_Repair.md`
  - camelCase: `pdfFolder2Markdown.ps1`, `batch_marker_process.ps1`, `zip_image_water.ps1`, `imgAddCopyRight.ps1`
  - snake_case: `copy_markdown_to_parent.ps1`, `copy_pdf_files.ps1`, `rename_output_files.ps1`, `git_maintenance_oneclick.ps1`

**Python Functions:**
- Use `snake_case`: `is_diagram()`, `create_rotated_watermark()`, `add_watermark()`, `scan_directory()`, `optimize_plantuml_content()`, `process_puml_files()`
- Entry point always named `main()` or the script's core function (e.g., `process_puml_files()`)

**PowerShell Functions:**
- Use `PascalCase` with verb-noun convention (consistent with PowerShell best practices):
  - `Find-PdfFolders`, `Convert-PdfFolder`, `Get-RelativePath`
  - `Find-PDFFolders` (slight inconsistency - PDF vs Pdf)
  - `Invoke-Git`, `Capture-Out`

**Python Variables:**
- Use `snake_case`: `matched_images`, `total_images`, `dark_ratio`, `pixels_sample`
- Constants are module-level variables: `image_extensions = ('.png', '.jpg', '.jpeg')`

**PowerShell Variables:**
- Use `PascalCase` or `camelCase` inconsistently:
  - PascalCase: `$InputDir`, `$OutputDir`, `$Workers`, `$SkipExisting`, `$ErrorActionPreference`
  - camelCase: `$pdfFiles`, `$copiedCount`, `$notFoundCount`, `$sourceMDPath`

## Code Style

**Formatting (Python):**
- No linter or formatter configuration detected (no `.flake8`, `pyproject.toml`, `setup.cfg`, `black` config, etc.)
- Indentation: 4 spaces
- Line length: not enforced, lines generally under 100 characters
- String quotes: single quotes rarely used; double quotes preferred for PowerShell strings
- Trailing whitespace: present in some files

**Formatting (PowerShell):**
- No linter configuration (no PSScriptAnalyzer settings)
- Indentation: 4 spaces
- Encoding: UTF-8 explicitly set at script start via `[Console]::OutputEncoding`
- `Write-Host` used for all output with `-ForegroundColor` for colored console output

**Documentation Comments (Python):**
- Docstrings use `"""` triple-quote style
- Written in Chinese
- Include parameter descriptions and return value descriptions using Chinese labels:
  ```python
  def is_diagram(image_path, max_size=800, sample_ratio=0.1, n_clusters=3):
      """
      检测图像是否符合以下特征：
      - 黑色/深色背景
      - 包含绿色和/或红色文本/元素
      ...
      符合特征返回True，否则返回False
      """
  ```

**Documentation Comments (PowerShell):**
- Some scripts use comment-based help with `.SYNOPSIS`, `.DESCRIPTION`, `.PARAMETER`, `.EXAMPLE` blocks:
  - `copy_markdown_to_parent.ps1` - full help block
  - `git_maintenance_oneclick.ps1` - full help block
- Other scripts have only inline `# comments` at the top describing function

## Import Organization

**Python Imports:**
- No strict ordering; typically: stdlib first, then third-party
- No `__init__.py` or package structure
- Example from `batch_detector.py`:
  ```python
  import os
  import sys
  from scripts.diagram_detector import is_diagram
  import argparse
  import json
  ```
- Cross-module imports use direct path references: `from scripts.diagram_detector import is_diagram`

**PowerShell Imports:**
- No module system; scripts are self-contained
- Scripts reference each other by relative path using `$PSScriptRoot` or `$MyInvocation.MyCommand.Path`
- External tools invoked via `Invoke-Expression` or `&` operator

## Error Handling

**Python Error Handling:**
- `try/except` blocks used around file I/O and image processing
- Bare `except:` clauses used in some places (e.g., `add_watermark.py` lines 30, 64-68) - catches all exceptions without logging the type
- Error messages printed to stdout via `print()`, not to stderr
- Functions return `False` or `None` on failure rather than raising exceptions:
  ```python
  img = cv2.imread(image_path)
  if img is None:
      return False
  ```

**PowerShell Error Handling:**
- `$ErrorActionPreference = "Stop"` used in well-structured scripts: `copy_markdown_to_parent.ps1`, `git_maintenance_oneclick.ps1`, `AsToFix_copy_sourceMD_files.ps1`
- `try/catch` blocks used around critical operations
- `Write-Error` for fatal issues, `Write-Warning` for non-fatal issues
- `Invoke-Expression` used for external command execution (security concern - passes unsanitized strings)
- Exit codes: `exit 1` for errors, `exit 0` for success/warnings
- `$LASTEXITCODE` checked after external commands like `marker` and `git`

**Convention for new code:**
- PowerShell: Set `$ErrorActionPreference = "Stop"` at script start, use `try/catch`, write errors with `Write-Error`
- Python: Use specific exception types (not bare `except`), log errors with `print(f"error: {e}")` to stderr

## Logging

**Framework:** No logging framework. Both Python and PowerShell use direct console output.

**Python Logging Patterns:**
- `print()` for status messages: `print(f"已处理: {os.path.basename(image_path)}")`
- `print(f"处理失败: ... - {str(e)}")` for errors
- Chinese language messages throughout

**PowerShell Logging Patterns:**
- `Write-Host` with `-ForegroundColor` for colored status output
- Color conventions:
  - Green: success messages
  - Yellow: warnings and progress
  - Red: errors
  - Cyan: section headers and info
  - Gray: debug/verbose detail
  - Magenta: special states
- `git_maintenance_oneclick.ps1` implements custom log helpers:
  ```powershell
  function Write-Info($msg) { Write-Host "[INFO]  $msg" }
  function Write-Warn($msg) { Write-Host "[WARN]  $msg" -ForegroundColor Yellow }
  function Write-Err ($msg) { Write-Host "[ERROR] $msg" -ForegroundColor Red }
  ```
- This is the only script that writes to log files (via `Tee-Object -FilePath $log -Append`)

## Script Entry Points

**Python scripts** all use the `if __name__ == "__main__":` guard:
```python
if __name__ == "__main__":
    main()
```
or
```python
if __name__ == '__main__':
    process_puml_files()
```

**PowerShell scripts** use `param()` blocks at the top for parameters:
```powershell
param(
    [string]$InputDir = "./input",
    [string]$OutputDir = "./output",
    [int]$Workers = 4,
    [switch]$SkipExisting = $false
)
```

## Function Design

**Python:**
- Functions are small and focused (10-30 lines typical)
- Default parameter values used for configurability: `is_diagram(image_path, max_size=800, sample_ratio=0.1, n_clusters=3)`
- Return types: bool for predicates, void for procedures, data structures for queries
- No type hints used anywhere

**PowerShell:**
- Functions use `[CmdletBinding()]` attribute in better-structured scripts
- Parameters use validation: `[ValidateScript({...})]`, `[Parameter(Mandatory=$true)]`
- Advanced scripts use proper PowerShell verb-noun naming
- Simpler scripts use inline functions without `[CmdletBinding()]`

## Encoding Convention

All file operations explicitly specify UTF-8 encoding:
- Python: `open(file, 'r', encoding='utf-8')`, `open(file, 'w', encoding='utf-8')`
- PowerShell: `[Console]::OutputEncoding = [System.Text.Encoding]::UTF8`, `$PSDefaultParameterValues['Out-File:Encoding'] = 'utf8'`
- PlantUML: `!pragma encoding utf8` in `.puml` files, `-charset UTF-8` in Java command

## Path Handling Convention

**Python:**
- Uses `pathlib.Path` in newer code: `plantuml_repair.py`
- Uses `os.path` in older code: `add_watermark.py`, `batch_detector.py`
- Relative paths from project root assumed

**PowerShell:**
- Mix of relative paths (`"./output"`) and resolved paths via `Resolve-Path`, `Join-Path`
- Script directory resolution: `$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path`
- Project root resolution in nested scripts: `$ProjectRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)`

## Comments Language

All inline comments and user-facing messages are written in **Chinese (Simplified)**. File-level documentation headers are in Chinese. Variable names and function names use English. This bilingual convention should be maintained for consistency.

## External Tool Invocation

The project invokes external tools via command-line:
- `marker` (marker-pdf) for PDF-to-Markdown conversion
- `java -jar plantuml.jar` for PlantUML diagram rendering
- `pyenv` for Python version management
- `python` for running Python scripts from PowerShell
- `git` for repository maintenance

These are invoked via `Invoke-Expression` (PowerShell) or `subprocess`-equivalent patterns. The `marker` CLI is the primary conversion tool.

## Configuration

- `config.yaml` at project root for YAML-based settings (venv path, directories, conversion parameters)
- PowerShell scripts embed configuration as hashtables at the top of the script:
  ```powershell
  $config = @{
      venv = @{ path = ".venv" }
      directories = @{ input = "input"; output = "output" }
  }
  ```
- PlantUML rendering parameters are inline variables in `PlantUML2Image.ps1`:
  ```powershell
  $imageScale = 1.0
  $dpi = 300
  $imageFormat = "png"
  ```

## Cursor Rules

The `.cursor/rules/terminalrule.mdc` file contains one rule:
> "创建目标文件时先假设路径存在,不需要考虑创建路径,本项目所需路径已经通过脚本提前创建完毕."

Translation: When creating target files, assume paths already exist. Do not create directories - they are pre-created by setup scripts.

---

*Convention analysis: 2026-04-14*
