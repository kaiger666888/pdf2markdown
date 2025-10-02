<#
.SYNOPSIS
  One-click Git repo maintenance (reflog cleanup -> repack -> gc) with optional backup and logging.

.DESCRIPTION
  - Shows before/after `git count-objects -vH`
  - Cleans expired/unreachable reflogs, repacks all objects, then runs aggressive GC
  - Optional .git backup to a local folder (recommended)
  - Writes a timestamped log file under ./_git_maintenance_logs

.PARAMETER ExpireDays
  Days to keep in reflog before expiring (default: 30).

.PARAMETER BackupDir
  Directory to store .git tar.gz backup (default: none; set to enable backup).

.PARAMETER SkipBackup
  Skip the .git backup step even if BackupDir is provided.

.EXAMPLE
  .\git_maintenance_oneclick.ps1 -BackupDir "D:\Backups\git" -ExpireDays 30
#>

[CmdletBinding()]
param(
  [int]$ExpireDays = 30,
  [string]$BackupDir,
  [switch]$SkipBackup
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Write-Info($msg) { Write-Host "[INFO]  $msg" }
function Write-Warn($msg) { Write-Host "[WARN]  $msg" -ForegroundColor Yellow }
function Write-Err ($msg) { Write-Host "[ERROR] $msg" -ForegroundColor Red }

# --- Pre-flight checks ---
# Check git
try {
  $gitVersion = (& git --version) 2>$null
} catch {
  Write-Err "Git not found in PATH. Please install Git or open 'Git Bash/Developer PowerShell'."
  exit 1
}
Write-Info "Using $gitVersion"

# Ensure we're inside a Git repo
try {
  $repoRoot = (& git rev-parse --show-toplevel).Trim()
} catch {
  Write-Err "Current directory is not inside a Git repository."
  exit 2
}
Set-Location $repoRoot
Write-Info "Repo root: $repoRoot"

# Detect OneDrive path (can cause heavy I/O on .git)
if ($repoRoot -match '(?i)OneDrive') {
  Write-Warn "Repository is under OneDrive. Consider excluding '.git' from sync or moving repo to a non-synced path."
}

# Prepare log directory
$logDir = Join-Path $repoRoot "_git_maintenance_logs"
New-Item -ItemType Directory -Force -Path $logDir | Out-Null
$stamp = Get-Date -Format "yyyyMMdd_HHmmss"
$log = Join-Path $logDir "git_maintenance_$stamp.log"

function Invoke-Git {
  param(
    [Parameter(Mandatory)][string[]]$Args
  )
  $cmd = "git " + ($Args -join ' ')
  Write-Info $cmd
  "`n>>> $cmd`n" | Out-File -FilePath $log -Append -Encoding UTF8
  & git @Args 2>&1 | Tee-Object -FilePath $log -Append
  $code = $LASTEXITCODE
  if ($code -ne 0) {
    Write-Err "Command failed with exit code ${code}: $cmd"
    throw "Git command failed: $cmd"
  }
}

# Helper: capture output of a command into both console and log
function Capture-Out {
  param(
    [Parameter(Mandatory)][string[]]$Args,
    [switch]$IgnoreExitCode
  )
  $cmd = "git " + ($Args -join ' ')
  Write-Info $cmd
  "`n>>> $cmd`n" | Out-File -FilePath $log -Append -Encoding UTF8
  & git @Args 2>&1 | Tee-Object -FilePath $log -Append
  if (-not $IgnoreExitCode) {
    if ($LASTEXITCODE -ne 0) {
      Write-Err "Command failed with exit code ${LASTEXITCODE}: $cmd"
      throw "Git command failed: $cmd"
    }
  }
}

Write-Info "Logging to: $log"

# --- Optional backup ---
$didBackup = $false
if ($BackupDir -and -not $SkipBackup) {
  try {
    $repoName = Split-Path -Leaf $repoRoot
    $dstDir   = Join-Path $BackupDir $repoName
    New-Item -ItemType Directory -Force -Path $dstDir | Out-Null
    $backupName = "${repoName}_git_backup_${stamp}.tar.gz"
    $backupPath = Join-Path $dstDir $backupName
    Write-Info "Backing up .git to: $backupPath"
    # Use built-in tar on Windows 10+
    & tar -czf $backupPath .git 2>&1 | Tee-Object -FilePath $log -Append
    if ($LASTEXITCODE -ne 0) {
      Write-Warn "tar returned code ${LASTEXITCODE}; backup may have failed."
    } else {
      $didBackup = $true
      Write-Info "Backup done."
    }
  } catch {
    Write-Warn "Backup step failed: $($_.Exception.Message)"
  }
} else {
  Write-Warn "Skipping backup. (Set -BackupDir to enable, or omit -SkipBackup)"
}

# --- Before stats ---
Write-Info "Before - count-objects:"
Capture-Out @('count-objects','-vH')

# Optional quick fsck (non-fatal)
try {
  Write-Info "Quick integrity check (fsck) ..."
  Capture-Out @('fsck','--full') -IgnoreExitCode
} catch {
  Write-Warn "fsck reported issues: $($_.Exception.Message)"
}

# --- Maintenance steps ---
# 1) Reflog expire (expire unreachable now; keep $ExpireDays of reachable reflog)
Invoke-Git -Args @('reflog','expire',"--expire=$($ExpireDays).days",'--expire-unreachable=now','--all')

# 2) Repack all objects, delete old packs
Invoke-Git -Args @('repack','-Ad')

# 3) Aggressive garbage collection with immediate prune
Invoke-Git -Args @('gc','--prune=now','--aggressive')

# --- After stats ---
Write-Info "After  - count-objects:"
Capture-Out @('count-objects','-vH')

Write-Info "Done."
if ($didBackup) {
  Write-Info "Backup file: $backupPath"
}
Write-Info "Log file: $log"
