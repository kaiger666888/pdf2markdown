# PDF转Markdown自动化脚本
# 适用于RTX 3060Ti GPU

# 设置错误处理
$ErrorActionPreference = "Stop"

# 定义颜色函数
function Write-ColorOutput($ForegroundColor) {
    $fc = $host.UI.RawUI.ForegroundColor
    $host.UI.RawUI.ForegroundColor = $ForegroundColor
    if ($args) {
        Write-Output $args
    }
    else {
        $input | Write-Output
    }
    $host.UI.RawUI.ForegroundColor = $fc
}

# 显示欢迎信息
Write-ColorOutput Green "===== PDF转Markdown工具环境设置 ====="
Write-ColorOutput Green "适用于RTX 3060Ti GPU优化版本"
Write-ColorOutput Green "=============================="

# 获取当前脚本所在目录
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptDir

# 设置默认配置
$config = @{
    venv = @{
        path = ".venv"
    }
    directories = @{
        input = "input"
        output = "output"
    }
}

# 从默认配置中获取基本参数
$venvPath = Join-Path $scriptDir $config.venv.path
$venvActivate = Join-Path $venvPath "Scripts\Activate.ps1"
$inputDir = Join-Path $scriptDir $config.directories.input
$outputDir = Join-Path $scriptDir $config.directories.output

# 检查虚拟环境是否存在
if (-not (Test-Path $venvPath)) {
    Write-ColorOutput Yellow "虚拟环境不存在，正在创建..."
    try {
        # 设置pyenv镜像源
        Write-ColorOutput Yellow "配置pyenv镜像源..."
        $pyenvRoot = $env:PYENV_ROOT
        if (-not $pyenvRoot) {
            $pyenvRoot = "$env:USERPROFILE\.pyenv\pyenv-win"
        }
        
        # 创建或更新settings.ini文件
        $settingsPath = Join-Path $pyenvRoot "settings.ini"
        @"
[settings]
mirror=https://registry.npmmirror.com/-/binary/python
"@ | Out-File -FilePath $settingsPath -Encoding utf8 -Force
        
        # 确保pyenv已安装正确的Python版本
        $pythonVersion = "3.10.5"
        Write-ColorOutput Yellow "检查Python ${pythonVersion}是否已安装..."
        $installedVersions = pyenv versions
        if ($installedVersions -notmatch $pythonVersion) {
            Write-ColorOutput Yellow "正在从镜像源安装Python ${pythonVersion}..."
            pyenv install $pythonVersion
            if ($LASTEXITCODE -ne 0) {
                throw "Python ${pythonVersion}安装失败"
            }
            
            # 刷新pyenv shims
            Write-ColorOutput Yellow "更新pyenv shims..."
            pyenv rehash
        }

        # 设置本地Python版本并确保环境变量更新
        Write-ColorOutput Yellow "设置本地Python版本为${pythonVersion}..."
        pyenv local $pythonVersion
        if ($LASTEXITCODE -ne 0) {
            throw "设置Python版本失败"
        }

        # 刷新环境变量
        Write-ColorOutput Yellow "刷新环境变量..."
        $env:PATH = "$pyenvRoot\versions\$pythonVersion;$pyenvRoot\shims;$env:PATH"
        
        # 等待环境变量生效
        Start-Sleep -Seconds 2

        # 验证Python版本
        $currentVersion = & "$pyenvRoot\versions\$pythonVersion\python.exe" --version
        if (-not ($currentVersion -match $pythonVersion)) {
            throw "Python版本设置失败，当前版本: $currentVersion，期望版本: $pythonVersion"
        }
        Write-ColorOutput Green "Python版本设置成功：$currentVersion"

        # 使用完整路径创建虚拟环境
        Write-ColorOutput Yellow "使用Python ${pythonVersion}创建虚拟环境..."
        & "$pyenvRoot\versions\$pythonVersion\python.exe" -m venv $config.venv.path
        Write-ColorOutput Green "虚拟环境创建成功！"
    }
    catch {
        Write-ColorOutput Red "创建虚拟环境失败: $_"
        exit 1
    }
}
else {
    Write-ColorOutput Yellow "检查现有虚拟环境的Python版本..."
    try {
        $venvPython = Join-Path $venvPath "Scripts\python.exe"
        $venvVersion = & $venvPython --version
        if ($venvVersion -notmatch "3\.10\.5") {
            Write-ColorOutput Yellow "现有虚拟环境的Python版本不是3.10.5，重新创建..."
            Remove-Item -Recurse -Force $venvPath
            
            # 设置Python版本并刷新环境变量
            pyenv local 3.10.5
            $env:PATH = "$pyenvRoot\versions\3.10.5;$pyenvRoot\shims;$env:PATH"
            Start-Sleep -Seconds 2
            
            # 验证Python版本
            $currentVersion = & "$pyenvRoot\versions\3.10.5\python.exe" --version
            if (-not ($currentVersion -match "3\.10\.5")) {
                throw "Python版本设置失败，当前版本: $currentVersion"
            }
            Write-ColorOutput Green "Python版本设置成功：$currentVersion"
            
            # 使用完整路径创建虚拟环境
            & "$pyenvRoot\versions\3.10.5\python.exe" -m venv $config.venv.path
            Write-ColorOutput Green "虚拟环境已更新到Python 3.10.5！"
        } else {
            Write-ColorOutput Yellow "使用已存在的虚拟环境..."
        }
    }
    catch {
        Write-ColorOutput Red "检查虚拟环境失败: $_"
        exit 1
    }
}

# 激活虚拟环境
try {
    Write-ColorOutput Yellow "正在激活虚拟环境..."
    & $venvActivate
    Write-ColorOutput Green "虚拟环境激活成功！"
}
catch {
    Write-ColorOutput Red "激活虚拟环境失败: $_"
    exit 1
}

# 安装依赖
Write-ColorOutput Yellow "正在安装依赖..."
try {
    # 检查Python版本
    $pythonVersion = python -c "import sys; print(f'{sys.version_info.major}.{sys.version_info.minor}')"
    Write-ColorOutput Yellow "当前Python版本: $pythonVersion"
    
    # 检查本地wheel目录
    $wheelDir = "F:\PythonWheel"
    $localWheels = @{}
    
    if (Test-Path $wheelDir) {
        Write-ColorOutput Yellow "检查本地wheel文件..."
        Get-ChildItem -Path $wheelDir -Filter "*.whl" | ForEach-Object {
            # 提取包名和Python版本信息
            $wheelName = $_.Name
            if ($wheelName -match "cp(\d+)") {
                $wheelPyVersion = $matches[1] -replace "^(\d{2}).*$", '$1'
                # 改进包名提取逻辑
                $packageName = $wheelName -replace '^([^-]+).*$', '$1'
                # 只有当wheel的Python版本与当前版本匹配时才添加
                if ($wheelPyVersion -eq $pythonVersion.Replace(".", "")) {
                    Write-ColorOutput Yellow "找到匹配的wheel包: $wheelName (Python $wheelPyVersion)"
                    $localWheels[$packageName.ToLower()] = $_.FullName
                }
            }
        }
    }

    # 首先处理额外的pip选项
    Get-Content requirements.txt | ForEach-Object {
        $line = $_.Trim()
        if ($line.StartsWith("--")) {
            Write-ColorOutput Yellow "配置pip源: $line"
            pip config set global.extra-index-url "$($line.Replace('--extra-index-url ', ''))"
        }
    }

    # 然后安装其他依赖
    Get-Content requirements.txt | ForEach-Object {
        $line = $_.Trim()
        if ($line -and -not $line.StartsWith("#") -and -not $line.StartsWith("--")) {
            # 提取包名和版本
            $package = $line -replace '([^=<>!~]+).*', '$1'
            $packageLower = $package.ToLower()
            
            if ($localWheels.ContainsKey($packageLower)) {
                Write-ColorOutput Green "使用本地wheel安装 ${package}: $($localWheels[$packageLower])"
                pip install "$($localWheels[$packageLower])" --no-deps
                if ($LASTEXITCODE -ne 0) {
                    Write-ColorOutput Yellow "本地wheel安装失败，尝试从PyPI安装..."
                    pip install "$line" --no-input
                    if ($LASTEXITCODE -ne 0) {
                        throw "安装包失败: ${package}"
                    }
                }
            } else {
                Write-ColorOutput Yellow "从PyPI安装 ${package}"
                pip install "$line" --no-input
                if ($LASTEXITCODE -ne 0) {
                    throw "从PyPI安装包失败: ${package}"
                }
            }
        }
    }
    Write-ColorOutput Green "依赖安装成功！"
}
catch {
    Write-ColorOutput Red "安装依赖失败: $_"
    exit 1
}

# 创建必要的目录
Write-ColorOutput Yellow "创建必要的目录..."
if (-not (Test-Path $inputDir)) {
    New-Item -ItemType Directory -Path $inputDir | Out-Null
    Write-ColorOutput Green "创建input目录: $inputDir"
}

if (-not (Test-Path $outputDir)) {
    New-Item -ItemType Directory -Path $outputDir | Out-Null
    Write-ColorOutput Green "创建output目录: $outputDir"
}

# 检查marker命令是否可用
Write-ColorOutput Yellow "检查marker命令..."
try {
    $markerHelp = marker --help 2>&1
    if ($markerHelp -match "Usage:") {
        Write-ColorOutput Green "marker命令可用！"
    } else {
        Write-ColorOutput Yellow "marker命令检查结果: $markerHelp"
    }
} catch {
    Write-ColorOutput Red "无法获取marker信息: $_"
    Write-ColorOutput Yellow "请确保marker-pdf已正确安装"
}

Write-ColorOutput Green "环境设置完成！"
Write-ColorOutput Yellow "使用说明："
Write-ColorOutput Yellow "1. 将PDF文件放入 input 目录"
Write-ColorOutput Yellow "2. 运行 multiPdf2markdown.ps1 进行批量转换"
Write-ColorOutput Yellow "3. 转换后的文件将保存在 output 目录中" 