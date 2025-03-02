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
Write-ColorOutput Green "===== PDF转Markdown工具 ====="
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
    conversion = @{
        batch_size = 4
        workers = 4
        languages = "eng"
        output_format = "markdown"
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

    # 读取YAML配置文件
    Write-ColorOutput Yellow "正在读取配置文件..."
    $configFile = Join-Path $scriptDir "config.yaml"
    if (Test-Path $configFile) {
        try {
            # 创建临时Python脚本来读取YAML
            $tempPyScript = Join-Path $scriptDir "temp_yaml_reader.py"
            @"
import yaml
import json
import sys

try:
    with open('$configFile', 'r', encoding='utf-8') as f:
        config = yaml.safe_load(f)
    
    # 确保转换配置存在并有正确的结构
    if 'conversion' not in config:
        config['conversion'] = {}
    
    # 确保所有必要的参数都存在
    if 'batch_size' not in config['conversion']:
        config['conversion']['batch_size'] = 2
    if 'workers' not in config['conversion']:
        config['conversion']['workers'] = 4
    if 'languages' not in config['conversion']:
        config['conversion']['languages'] = "eng"
    if 'output_format' not in config['conversion']:
        config['conversion']['output_format'] = "markdown"
    if 'force_ocr' not in config['conversion']:
        config['conversion']['force_ocr'] = False
    if 'strip_existing_ocr' not in config['conversion']:
        config['conversion']['strip_existing_ocr'] = False
    
    print(json.dumps(config))
except Exception as e:
    print(f"ERROR: {str(e)}")
    sys.exit(1)
"@ | Out-File -FilePath $tempPyScript -Encoding utf8

            # 执行Python脚本读取YAML
            $yamlJson = python $tempPyScript

            # 如果成功读取，则转换为PowerShell对象
            if ($yamlJson -and -not $yamlJson.StartsWith("ERROR:")) {
                $yamlConfig = $yamlJson | ConvertFrom-Json
                
                # 更新配置，保留默认值
                if ($yamlConfig.conversion) {
                    if ($null -ne $yamlConfig.conversion.batch_size) {
                        $config.conversion.batch_size = $yamlConfig.conversion.batch_size
                    }
                    if ($null -ne $yamlConfig.conversion.workers) {
                        $config.conversion.workers = $yamlConfig.conversion.workers
                    }
                    if ($null -ne $yamlConfig.conversion.languages -and $yamlConfig.conversion.languages -ne "") {
                        $config.conversion.languages = $yamlConfig.conversion.languages
                    }
                    if ($null -ne $yamlConfig.conversion.output_format -and $yamlConfig.conversion.output_format -ne "") {
                        $config.conversion.output_format = $yamlConfig.conversion.output_format
                    }
                    if ($null -ne $yamlConfig.conversion.force_ocr) {
                        $config.conversion.force_ocr = $yamlConfig.conversion.force_ocr
                    }
                    if ($null -ne $yamlConfig.conversion.strip_existing_ocr) {
                        $config.conversion.strip_existing_ocr = $yamlConfig.conversion.strip_existing_ocr
                    }
                }
                
                Write-ColorOutput Green "配置文件加载成功！"
            } else {
                $errorMsg = $yamlJson -replace "ERROR: ", ""
                Write-ColorOutput Red "读取配置文件失败: $errorMsg"
                Write-ColorOutput Yellow "使用默认配置继续..."
            }

            # 删除临时Python脚本
            Remove-Item -Path $tempPyScript -Force -ErrorAction SilentlyContinue
        }
        catch {
            Write-ColorOutput Red "读取配置文件失败: $_"
            Write-ColorOutput Yellow "使用默认配置继续..."
        }
    } else {
        Write-ColorOutput Yellow "配置文件不存在，使用默认配置继续..."
    }

    # 更新配置参数
    $batchSize = $config.conversion.batch_size
    $workers = $config.conversion.workers
    $languages = $config.conversion.languages
    $outputFormat = $config.conversion.output_format
    $forceOCR = $config.conversion.force_ocr
    $stripExistingOCR = $config.conversion.strip_existing_ocr
}
catch {
    Write-ColorOutput Red "安装依赖失败: $_"
    exit 1
}

# 检查input目录是否有PDF文件
$pdfFiles = Get-ChildItem -Path $inputDir -Filter "*.pdf" -Recurse

if ($pdfFiles.Count -eq 0) {
    Write-ColorOutput Red "input目录中没有找到PDF文件！"
    exit 1
}
else {
    Write-ColorOutput Green "找到 $($pdfFiles.Count) 个PDF文件，准备转换..."
}

# 检查marker_single命令是否可用
Write-ColorOutput Yellow "检查marker_single命令..."
try {
    $markerVersion = marker_single --version 2>&1
    Write-ColorOutput Green "marker_single版本: $markerVersion"
    
    # 获取marker_single帮助信息
    Write-ColorOutput Yellow "获取marker_single帮助信息..."
    $markerHelp = marker_single --help 2>&1
    Write-ColorOutput Yellow "可用的marker_single参数:"
    $markerHelp | ForEach-Object {
        if ($_ -match "--") {
            Write-ColorOutput Yellow "  $_"
        }
    }
} catch {
    Write-ColorOutput Red "无法获取marker_single信息: $_"
    Write-ColorOutput Yellow "继续执行，但可能会遇到问题..."
}

# 创建output目录（如果不存在）
if (-not (Test-Path $outputDir)) {
    New-Item -ItemType Directory -Path $outputDir | Out-Null
}

# 定义转换函数，包含重试逻辑
function Convert-PDFToMarkdown {
    param (
        [string]$inputDir,
        [string]$outputDir,
        [int]$batchSize,
        [int]$workers,
        [string]$languages,
        [string]$outputFormat = "markdown",
        [bool]$forceOCR = $false,
        [bool]$stripExistingOCR = $false,
        [int]$maxRetries = 5,
        [int]$currentRetry = 1
    )
    
    Write-ColorOutput Yellow "开始转换PDF到Markdown... (尝试 $currentRetry/$maxRetries)"
    
    try {
        # 获取所有PDF文件
        $pdfFiles = Get-ChildItem -Path $inputDir -Filter "*.pdf" -Recurse
        $totalFiles = $pdfFiles.Count
        $successful = 0
        $failed = 0
        
        Write-ColorOutput Yellow "找到 $totalFiles 个PDF文件，开始批量转换..."
        $startTime = Get-Date
        
        # 创建一个任务数组来存储后台作业
        $jobs = @()
        
        foreach ($pdfFile in $pdfFiles) {
            $pdfName = [System.IO.Path]::GetFileNameWithoutExtension($pdfFile.Name)
            $pdfOutputDir = Join-Path $outputDir $pdfName
            
            # 创建输出目录
            if (-not (Test-Path $pdfOutputDir)) {
                New-Item -ItemType Directory -Path $pdfOutputDir | Out-Null
                Write-ColorOutput Yellow "创建输出目录: $pdfOutputDir"
            }
            
            # 构建marker_single命令 - 简化参数，只保留必要的参数
            $markerCmd = "marker_single `"$($pdfFile.FullName)`" --output_dir `"$pdfOutputDir`""
            
            # 如果workers大于1，则使用并行处理
            if ($workers -gt 1 -and $totalFiles -gt 1) {
                Write-ColorOutput Yellow "开始处理: $($pdfFile.Name) (后台作业)"
                Write-ColorOutput Yellow "执行命令: $markerCmd"
                
                $job = Start-Job -ScriptBlock {
                    param($cmd, $pdfName, $outputDir)
                    try {
                        $output = Invoke-Expression $cmd 2>&1
                        $exitCode = $LASTEXITCODE
                        $success = ($exitCode -eq 0)
                        
                        # 检查是否生成了Markdown文件
                        $mdFiles = Get-ChildItem -Path $outputDir -Filter "*.md" -Recurse
                        $hasMarkdownFiles = ($mdFiles.Count -gt 0)
                        
                        return @{
                            PdfName = $pdfName
                            Success = $success
                            Output = $output
                            ExitCode = $exitCode
                            HasMarkdownFiles = $hasMarkdownFiles
                            MarkdownFiles = $mdFiles | ForEach-Object { $_.FullName }
                            Error = $null
                        }
                    } catch {
                        return @{
                            PdfName = $pdfName
                            Success = $false
                            Output = $null
                            ExitCode = -1
                            HasMarkdownFiles = $false
                            MarkdownFiles = @()
                            Error = "执行异常: $($_.Exception.Message)`n堆栈: $($_.ScriptStackTrace)"
                        }
                    }
                } -ArgumentList $markerCmd, $pdfName, $pdfOutputDir
                
                $jobs += $job
                
                # 控制并行作业数量
                if ($jobs.Count -ge $workers) {
                    $completedJob = $jobs | Wait-Job -Any
                    $result = Receive-Job -Job $completedJob
                    Remove-Job -Job $completedJob
                    
                    if ($result.Success -and $result.HasMarkdownFiles) {
                        Write-ColorOutput Green "成功转换 $($result.PdfName)"
                        Write-ColorOutput Green "生成的Markdown文件: $($result.MarkdownFiles -join ', ')"
                        $successful++
                    } else {
                        if (-not $result.Success) {
                            Write-ColorOutput Red "转换 $($result.PdfName) 失败，命令执行出错"
                            if ($result.Error) {
                                Write-ColorOutput Red "错误信息: $($result.Error)"
                            } else {
                                Write-ColorOutput Red "错误输出: $($result.Output)"
                                Write-ColorOutput Red "退出代码: $($result.ExitCode)"
                            }
                        } else {
                            Write-ColorOutput Red "转换 $($result.PdfName) 失败，未生成Markdown文件"
                            Write-ColorOutput Yellow "命令输出: $($result.Output)"
                            # 检查输出目录内容
                            Write-ColorOutput Yellow "输出目录内容:"
                            Get-ChildItem -Path (Join-Path $outputDir $result.PdfName) -Recurse | ForEach-Object {
                                Write-ColorOutput Yellow "  $($_.FullName)"
                            }
                        }
                        $failed++
                    }
                    
                    $jobs = $jobs | Where-Object { $_.Id -ne $completedJob.Id }
                }
            } else {
                # 串行处理
                Write-ColorOutput Yellow "开始处理: $($pdfFile.Name)"
                Write-ColorOutput Yellow "执行命令: $markerCmd"
                
                try {
                    $output = Invoke-Expression $markerCmd 2>&1
                    $cmdSuccess = ($LASTEXITCODE -eq 0)
                    
                    # 检查是否生成了Markdown文件
                    $mdFiles = Get-ChildItem -Path $pdfOutputDir -Filter "*.md" -Recurse
                    $hasMarkdownFiles = ($mdFiles.Count -gt 0)
                    
                    if ($cmdSuccess -and $hasMarkdownFiles) {
                        Write-ColorOutput Green "成功转换 $($pdfFile.Name)"
                        Write-ColorOutput Green "生成的Markdown文件:"
                        $mdFiles | ForEach-Object {
                            Write-ColorOutput Green "  $($_.FullName)"
                        }
                        $successful++
                    } else {
                        if (-not $cmdSuccess) {
                            Write-ColorOutput Red "转换 $($pdfFile.Name) 失败，命令执行出错"
                            Write-ColorOutput Red "错误输出: $output"
                            Write-ColorOutput Red "退出代码: $LASTEXITCODE"
                        } else {
                            Write-ColorOutput Red "转换 $($pdfFile.Name) 失败，未生成Markdown文件"
                            Write-ColorOutput Yellow "命令输出: $output"
                            # 检查输出目录内容
                            Write-ColorOutput Yellow "输出目录内容:"
                            Get-ChildItem -Path $pdfOutputDir -Recurse | ForEach-Object {
                                Write-ColorOutput Yellow "  $($_.FullName)"
                            }
                        }
                        $failed++
                    }
                } catch {
                    Write-ColorOutput Red "执行命令时发生异常: $_"
                    Write-ColorOutput Red "异常详情: $($_.Exception.Message)"
                    Write-ColorOutput Red "堆栈跟踪: $($_.ScriptStackTrace)"
                    $failed++
                }
            }
        }
        
        # 等待所有剩余的作业完成
        if ($jobs.Count -gt 0) {
            Write-ColorOutput Yellow "等待剩余的 $($jobs.Count) 个转换作业完成..."
            foreach ($job in $jobs) {
                $result = Receive-Job -Job $job -Wait
                Remove-Job -Job $job
                
                if ($result.Success -and $result.HasMarkdownFiles) {
                    Write-ColorOutput Green "成功转换 $($result.PdfName)"
                    Write-ColorOutput Green "生成的Markdown文件: $($result.MarkdownFiles -join ', ')"
                    $successful++
                } else {
                    if (-not $result.Success) {
                        Write-ColorOutput Red "转换 $($result.PdfName) 失败，命令执行出错"
                        if ($result.Error) {
                            Write-ColorOutput Red "错误信息: $($result.Error)"
                        } else {
                            Write-ColorOutput Red "错误输出: $($result.Output)"
                            Write-ColorOutput Red "退出代码: $($result.ExitCode)"
                        }
                    } else {
                        Write-ColorOutput Red "转换 $($result.PdfName) 失败，未生成Markdown文件"
                        Write-ColorOutput Yellow "命令输出: $($result.Output)"
                        # 检查输出目录内容
                        Write-ColorOutput Yellow "输出目录内容:"
                        Get-ChildItem -Path (Join-Path $outputDir $result.PdfName) -Recurse | ForEach-Object {
                            Write-ColorOutput Yellow "  $($_.FullName)"
                        }
                    }
                    $failed++
                }
            }
        }
        
        $endTime = Get-Date
        $totalTime = ($endTime - $startTime).TotalSeconds
        
        Write-ColorOutput Yellow "批量转换完成！成功: $successful, 失败: $failed, 总耗时: $totalTime 秒"
        
        # 验证输出目录中是否有Markdown文件
        $allMdFiles = Get-ChildItem -Path $outputDir -Filter "*.md" -Recurse
        Write-ColorOutput Yellow "输出目录中共找到 $($allMdFiles.Count) 个Markdown文件"
        
        if ($allMdFiles.Count -gt 0) {
            Write-ColorOutput Green "转换确实成功，Markdown文件已生成！"
            $allMdFiles | ForEach-Object {
                Write-ColorOutput Green "  $($_.FullName)"
            }
            return $true
        } else {
            Write-ColorOutput Red "未在输出目录中找到任何Markdown文件，转换可能失败"
            return $false
        }
    }
    catch {
        Write-ColorOutput Red "运行转换脚本失败: $_"
        return $false
    }
}

# 尝试不同的参数组合进行转换
function Try-DifferentParameters {
    # 使用最简单的参数组合
    Write-ColorOutput Yellow "使用最简单的参数组合进行转换..."
    
    # 确保所有参数都有值
    $batchSize = 1
    $workers = 1
    $languages = "eng"
    $outputFormat = "markdown"
    $forceOCR = $false
    $stripExistingOCR = $false
    
    Write-ColorOutput Yellow "尝试参数组合: batch_size=$batchSize, workers=$workers"
    
    $success = Convert-PDFToMarkdown -inputDir $inputDir -outputDir $outputDir `
        -batchSize $batchSize -workers $workers -languages $languages -outputFormat $outputFormat `
        -forceOCR $forceOCR -stripExistingOCR $stripExistingOCR
    
    if ($success) { 
        Write-ColorOutput Green "转换成功！"
        return $true 
    }
    
    return $false
}

# 运行转换脚本，带有重试机制
$maxRetries = 3
$retryCount = 0
$success = $false

while (-not $success -and $retryCount -lt $maxRetries) {
    $retryCount++
    
    if ($retryCount -gt 1) {
        Write-ColorOutput Yellow "第 $retryCount 次尝试转换..."
        # 在重试前清理可能的临时文件
        Write-ColorOutput Yellow "清理临时文件..."
        Get-ChildItem -Path $outputDir -Recurse | Remove-Item -Force -Recurse -ErrorAction SilentlyContinue
    }
    
    $success = Try-DifferentParameters
    
    if (-not $success -and $retryCount -lt $maxRetries) {
        $waitTime = [math]::Pow(2, $retryCount)
        Write-ColorOutput Yellow "转换失败，将在 $waitTime 秒后重试..."
        Start-Sleep -Seconds $waitTime
    }
}

if ($success) {
    Write-ColorOutput Green "PDF转换成功完成！"
    
    # 显示转换后的文件位置
    $allMdFiles = Get-ChildItem -Path $outputDir -Filter "*.*" -Recurse | Where-Object { $_.Extension -match "\.(md|html|json)$" }
    Write-ColorOutput Green "转换后的文件位置:"
    $allMdFiles | ForEach-Object {
        Write-ColorOutput Green "  $($_.FullName)"
    }
}
else {
    Write-ColorOutput Red "在多次尝试后仍然无法完成转换。"
    
    # 检查marker-pdf版本
    Write-ColorOutput Yellow "检查marker-pdf版本信息:"
    pip show marker-pdf
    
    # 检查输出目录权限
    Write-ColorOutput Yellow "检查输出目录权限:"
    $acl = Get-Acl -Path $outputDir
    Write-ColorOutput Yellow "输出目录权限: $($acl.AccessToString)"
    
    # 检查输出目录内容
    Write-ColorOutput Yellow "检查输出目录内容:"
    Get-ChildItem -Path $outputDir -Recurse | ForEach-Object {
        Write-ColorOutput Yellow "  $($_.FullName)"
    }
    
    # 提供手动调试建议
    Write-ColorOutput Yellow "请尝试手动运行以下命令检查详细错误："
    Write-ColorOutput Yellow "marker_single `"<PDF文件路径>`" --output_dir `"<输出目录>`" --languages eng --layout_batch_size 1 --output_format markdown --force_ocr true"
    
    # 提供更多调试建议
    Write-ColorOutput Yellow "其他调试建议:"
    Write-ColorOutput Yellow "1. 确保PDF文件没有加密或损坏"
    Write-ColorOutput Yellow "2. 尝试更新marker-pdf到最新版本: pip install --upgrade marker-pdf"
    Write-ColorOutput Yellow "3. 检查GPU驱动是否正常工作"
    Write-ColorOutput Yellow "4. 尝试使用不同的PDF文件测试"
}

Write-ColorOutput Green "处理完成！" 