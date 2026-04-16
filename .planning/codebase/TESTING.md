# Testing Patterns

**Analysis Date:** 2026-04-14

## Test Framework

**Runner:** None configured
- No test runner detected (`pytest`, `unittest`, `nose2`)
- No test configuration files found (`pytest.ini`, `conftest.py`, `pyproject.toml` test section, `tox.ini`)
- No test discovery patterns configured

**Assertion Library:** Not applicable

**Test Dependencies:** Not listed in `requirements.txt`
- `requirements.txt` contains only runtime dependencies: `torch`, `torchvision`, `torchaudio`, `marker-pdf`, `tqdm`, `opencv-python`, `scikit-learn`, `numpy`

**Run Commands:**
```bash
# No test commands available
# No test task in any task runner
```

## Current Test Status

**Test files:** Zero. No test files exist anywhere in the project source.

- No `tests/` directory
- No `test_*.py` or `*_test.py` files
- No `*.test.ps1` or `*.Tests.ps1` files
- No `.spec.*` files

The `.gitignore` file references test-related artifacts (`.pytest_cache/`, `.tox/`, `htmlcov/`, `.coverage`) but these are from the Python default template, not from actual usage.

## Test File Organization

**Pattern:** Not applicable - no tests exist.

**Recommended structure** for adding tests:
```
tests/
├── python/
│   ├── test_diagram_detector.py    # Tests for scripts/diagram_detector.py
│   ├── test_add_watermark.py       # Tests for add_watermark.py
│   ├── test_batch_detector.py      # Tests for batch_detector.py
│   └── test_plantuml_repair.py     # Tests for scripts/plantuml_repair.py
├── powershell/
│   └── (PowerShell Pester tests)
└── fixtures/
    ├── images/                     # Test images for diagram detection
    └── puml/                       # Test PlantUML files
```

## What Should Be Tested

Based on the existing code, these are the testable units and their characteristics:

### Python Modules

**`scripts/diagram_detector.py` - `is_diagram()` function:**
- Pure function with clear input (image path) and output (bool)
- Test scenarios: dark background + green text (True), dark background + red text (True), light background (False), no green/red text (False), nonexistent file (False), various image sizes
- Depends on: OpenCV, NumPy, scikit-learn (heavy dependencies)
- Mocking strategy: Use small test fixture images, or mock `cv2.imread()` to return controlled pixel arrays

**`add_watermark.py` - Watermark functions:**
- `create_rotated_watermark()`: Pure function, testable with known inputs
- `add_copyright_metadata()`: Testable with fixture images
- `add_watermark()`: Integration-level test with real images
- Depends on: PIL/Pillow, piexif

**`batch_detector.py` - `scan_directory()` function:**
- File system dependent; needs temp directory fixtures
- Test scenarios: empty directory, directory with matches, directory with no matches, recursive vs non-recursive
- Mocking strategy: Use `tempfile.TemporaryDirectory` with pre-populated test images, or mock `is_diagram()` to avoid image processing overhead

**`scripts/plantuml_repair.py` - `optimize_plantuml_content()` function:**
- Pure string transformation function - easiest to test
- Test scenarios: input with no skinparam, input with existing skinparam, various arrow patterns, package/rectangle/component declarations
- No external dependencies for the transformation logic

### PowerShell Scripts

PowerShell scripts are harder to unit test due to heavy file system interaction and external tool invocation. Recommended approach:

- **Pester** framework for PowerShell testing
- Test wrapper functions (`Find-PdfFolders`, `Convert-PdfFolder`) by mocking `Get-ChildItem`, `Copy-Item`, `Move-Item`
- Test parameter validation and error handling paths

## Mocking

**Framework:** Not configured. When tests are added, use:

**Python:**
- `unittest.mock` from stdlib for mocking `cv2.imread`, `Image.open`, file I/O
- `tempfile.TemporaryDirectory` for file system fixtures
- `pytest` fixtures for reusable test setup (recommended)

**What to Mock:**
- `cv2.imread()` - return known pixel arrays instead of reading real images
- `Image.open()` - use small in-memory images
- External tool calls (`marker`, `java -jar plantuml.jar`) - mock subprocess calls
- File system operations in PowerShell - use Pester `Mock` command

**What NOT to Mock:**
- String transformation in `optimize_plantuml_content()` - test with real strings
- Color detection logic in `is_diagram()` - test with small real images (fixtures)
- Path manipulation logic - use real temp paths

## Fixtures and Factories

**Current State:** No test fixtures exist.

**Recommended Fixtures:**

**Test Images** for `diagram_detector.py`:
```python
# Small synthetic test images
# - Black background with green text (should match)
# - Black background with red text (should match)
# - White background with text (should not match)
# - Black background with blue text (should not match)
# - Mixed image (edge cases)
```

**Test PlantUML Content** for `plantuml_repair.py`:
```python
SAMPLE_PUML = """@startuml test_diagram
class Example {
    +method()
}
Example --> Target : uses
@enduml"""
```

**Test Directory Structure** for `batch_detector.py`:
```python
# Create via tempfile:
# tmpdir/
#   image1.png  (would match is_diagram)
#   image2.jpg  (would not match)
#   subdir/
#     image3.png
```

## Coverage

**Requirements:** None enforced. No coverage tool configured.

**View Coverage (when tests are added):**
```bash
pip install pytest pytest-cov
pytest --cov=scripts --cov=add_watermark --cov=batch_detector tests/
```

## Test Types

**Unit Tests:**
- Not present. Recommended for:
  - `is_diagram()` - color analysis logic
  - `optimize_plantuml_content()` - string transformation
  - `create_rotated_watermark()` - image generation
  - `scan_directory()` - directory traversal logic

**Integration Tests:**
- Not present. Recommended for:
  - Full PDF-to-Markdown pipeline (end-to-end with a sample PDF)
  - PlantUML diagram generation and image conversion
  - Watermark application pipeline
  - Batch processing with multiple input folders

**E2E Tests:**
- Not present. The entire pipeline (`GenPipeline.md` flow) could be tested end-to-end with a small sample PDF, but this would require:
  - GPU/CUDA setup (for marker-pdf with torch)
  - Java runtime (for PlantUML)
  - Large dependency chain

## Testing Challenges

**Heavy Dependencies:**
- `torch` (PyTorch) is required for `marker-pdf` - significant install size
- `opencv-python` and `scikit-learn` needed for `diagram_detector.py`
- Testing `diagram_detector.py` requires either real images or mocked OpenCV

**External Tools:**
- `marker` CLI must be installed and functional
- `java -jar plantuml.jar` requires JRE
- These make E2E tests environment-dependent

**File System Coupling:**
- PowerShell scripts operate directly on file system paths
- No dependency injection; paths are hardcoded or passed as parameters
- Testing requires either temp directories or mocking file system cmdlets

**Stateful Pipeline:**
- Scripts are designed to run in sequence (`GenPipeline.md` defines 5 steps)
- Each step depends on output of previous step
- Output directories are mutated in place (not immutable)
- `rename_output_files.ps1` deletes source data after processing

## Recommended Testing Strategy

If tests are to be introduced, the recommended priority order:

1. **Unit tests for `optimize_plantuml_content()`** - pure function, no dependencies, easy wins
2. **Unit tests for `is_diagram()`** with small fixture images - core detection logic
3. **Unit tests for `scan_directory()`** with temp directory fixtures
4. **Unit tests for `create_rotated_watermark()`** - image generation validation
5. **Integration tests for pipeline steps** - using pre-built output fixtures

---

*Testing analysis: 2026-04-14*
