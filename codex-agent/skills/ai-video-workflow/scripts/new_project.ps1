[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$ProjectName,

    [string]$ProjectsRoot,

    [ValidateSet('standard', 'lightweight', 'client')]
    [string]$Profile = 'standard',

    [string]$ProjectId,

    [string]$WorkflowVersion = '0.1.0',

    [string]$TemplateRoot,

    [switch]$InitializeGit,

    [string]$GitExecutable,

    [switch]$Confirmed
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if (-not $Confirmed) {
    throw 'Project creation requires explicit user confirmation. Re-run with -Confirmed after showing the target path and configuration.'
}

$projectNameClean = $ProjectName.Trim()
if ($projectNameClean -match '[\r\n"]') {
    throw 'ProjectName cannot contain line breaks or double quotes because it is written to YAML project metadata.'
}
if ($WorkflowVersion -notmatch '^[0-9A-Za-z][0-9A-Za-z._-]*$') {
    throw 'WorkflowVersion must contain only letters, digits, dots, underscores, and hyphens.'
}

if ([string]::IsNullOrWhiteSpace($ProjectsRoot)) {
    $localConfigPath = Join-Path $env:USERPROFILE '.codex\ai-video-workflow.local.json'
    if (Test-Path -LiteralPath $localConfigPath -PathType Leaf) {
        try {
            $localConfig = Get-Content -LiteralPath $localConfigPath -Raw -Encoding UTF8 | ConvertFrom-Json
            if (-not [string]::IsNullOrWhiteSpace($localConfig.projectsRoot)) {
                $ProjectsRoot = $localConfig.projectsRoot
            }
        }
        catch {
            throw "Local AI-video workflow configuration is invalid: $localConfigPath"
        }
    }
}
if ([string]::IsNullOrWhiteSpace($ProjectsRoot)) {
    $documentsRoot = [Environment]::GetFolderPath([Environment+SpecialFolder]::MyDocuments)
    if ([string]::IsNullOrWhiteSpace($documentsRoot)) {
        $documentsRoot = Join-Path $env:USERPROFILE 'Documents'
    }
    $ProjectsRoot = Join-Path $documentsRoot 'AI视频项目'
}

if ([string]::IsNullOrWhiteSpace($TemplateRoot)) {
    $sourceTemplate = Join-Path $PSScriptRoot '..\skills\ai-video-workflow\assets\project-template'
    $installedTemplate = Join-Path $PSScriptRoot '..\assets\project-template'
    if (Test-Path -LiteralPath $sourceTemplate) {
        $TemplateRoot = $sourceTemplate
    }
    else {
        $TemplateRoot = $installedTemplate
    }
}

$TemplateRoot = [System.IO.Path]::GetFullPath($TemplateRoot)
if (-not (Test-Path -LiteralPath $TemplateRoot -PathType Container)) {
    throw "Project template not found: $TemplateRoot"
}

$invalidChars = [System.IO.Path]::GetInvalidFileNameChars()
$safeNameChars = foreach ($char in $projectNameClean.ToCharArray()) {
    if ($invalidChars -contains $char) { '_' } else { $char }
}
$folderName = (-join $safeNameChars).Trim().TrimEnd('.')
if ([string]::IsNullOrWhiteSpace($folderName)) {
    throw 'ProjectName does not contain a valid folder name.'
}
if ($folderName -match '^(?i:CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(\..*)?$') {
    throw "ProjectName resolves to a reserved Windows folder name: $folderName"
}

$rootFull = [System.IO.Path]::GetFullPath($ProjectsRoot).TrimEnd([char[]]@('\', '/'))
$projectFull = [System.IO.Path]::GetFullPath((Join-Path $rootFull $folderName))
$rootPrefix = $rootFull + [System.IO.Path]::DirectorySeparatorChar
if (-not $projectFull.StartsWith($rootPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
    throw "Resolved project path escapes the projects root: $projectFull"
}
if (Test-Path -LiteralPath $projectFull) {
    throw "Project folder already exists: $projectFull"
}

if ([string]::IsNullOrWhiteSpace($ProjectId)) {
    $ProjectId = 'P-' + (Get-Date -Format 'yyyyMMdd-HHmmss')
}
if ($ProjectId -notmatch '^[0-9A-Za-z][0-9A-Za-z._-]*$') {
    throw 'ProjectId must contain only letters, digits, dots, underscores, and hyphens.'
}

$resolvedGitExecutable = $null
if ($InitializeGit) {
    if ([string]::IsNullOrWhiteSpace($GitExecutable)) {
        $gitCommand = Get-Command git -ErrorAction SilentlyContinue
        if ($null -eq $gitCommand) {
            throw 'Git initialization was requested, but git was not found. Provide -GitExecutable.'
        }
        $GitExecutable = $gitCommand.Source
    }
    if (-not (Test-Path -LiteralPath $GitExecutable -PathType Leaf)) {
        throw "Git executable not found: $GitExecutable"
    }
    $resolvedGitExecutable = [System.IO.Path]::GetFullPath($GitExecutable)
}

$createdAt = [DateTimeOffset]::Now.ToString('yyyy-MM-ddTHH:mm:sszzz')
$directories = @(
    '01_创意',
    '02_剧本',
    '03_分镜头脚本',
    '04_资产规划',
    '05_视觉资产Prompt',
    '06_分镜图Prompt',
    '07_视频Prompt',
    '08_发布',
    '98_阶段复盘',
    '_handoffs\pending',
    '_handoffs\completed',
    '_archive'
)

New-Item -ItemType Directory -Path $projectFull -Force | Out-Null
foreach ($directory in $directories) {
    New-Item -ItemType Directory -Path (Join-Path $projectFull $directory) -Force | Out-Null
}

Get-ChildItem -LiteralPath $TemplateRoot -Recurse -File | ForEach-Object {
    $relative = $_.FullName.Substring($TemplateRoot.Length).TrimStart([char[]]@('\', '/'))
    if ($relative -eq '_handoffs\task-template.md') {
        $destination = Join-Path $projectFull '_handoffs\task-template.md'
    }
    else {
        $destination = Join-Path $projectFull $relative
    }
    $parent = Split-Path -Parent $destination
    if (-not (Test-Path -LiteralPath $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }

    $content = [System.IO.File]::ReadAllText($_.FullName)
    $replacements = [ordered]@{
        '{{PROJECT_NAME}}' = $projectNameClean
        '{{PROJECT_ID}}' = $ProjectId
        '{{PROJECT_PROFILE}}' = $Profile
        '{{WORKFLOW_VERSION}}' = $WorkflowVersion
        '{{CREATED_AT}}' = $createdAt
        '{{PROJECT_ROOT}}' = $projectFull
    }
    foreach ($entry in $replacements.GetEnumerator()) {
        $content = $content.Replace($entry.Key, $entry.Value)
    }
    [System.IO.File]::WriteAllText($destination, $content, [System.Text.UTF8Encoding]::new($false))
}

if ($InitializeGit) {
    & $resolvedGitExecutable init $projectFull | Out-Null
    if ($LASTEXITCODE -ne 0) {
        throw "Git initialization failed for: $projectFull"
    }
    & $resolvedGitExecutable -C $projectFull branch -m main
}

[pscustomobject]@{
    project_id = $ProjectId
    project_name = $projectNameClean
    project_path = $projectFull
    workflow_version = $WorkflowVersion
    profile = $Profile
    git_initialized = [bool]$InitializeGit
    created_at = $createdAt
} | ConvertTo-Json -Depth 3
