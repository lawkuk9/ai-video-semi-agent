[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$root = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$skillsRoot = Join-Path $root 'codex-agent\skills'
$excludedRoots = @(
    ([System.IO.Path]::GetFullPath((Join-Path $root '.build')) + [System.IO.Path]::DirectorySeparatorChar),
    ([System.IO.Path]::GetFullPath((Join-Path $root '.test-output')) + [System.IO.Path]::DirectorySeparatorChar)
)
function Test-PublicPath([string]$Path) {
    $fullPath = [System.IO.Path]::GetFullPath($Path)
    foreach ($excludedRoot in $excludedRoots) {
        if ($fullPath.StartsWith($excludedRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
            return $false
        }
    }
    return $true
}
$expectedSkills = @(
    'ai-video-workflow',
    'ai-video-creative',
    'ai-video-script',
    'ai-video-shot-plan',
    'ai-video-asset-plan',
    'ai-video-asset-prompt',
    'ai-video-storyboard-prompt',
    'ai-video-video-prompt',
    'ai-video-publish',
    'ai-video-learning-capture',
    'ai-video-master-governance'
)
$failures = [System.Collections.Generic.List[string]]::new()
function Assert-Public([bool]$Condition, [string]$Message) {
    if (-not $Condition) { $script:failures.Add($Message) }
}

Assert-Public (Test-Path -LiteralPath (Join-Path $root 'README.md') -PathType Leaf) 'Missing README.md.'
Assert-Public (Test-Path -LiteralPath (Join-Path $root 'LICENSE') -PathType Leaf) 'Missing LICENSE.'
Assert-Public (@(Get-ChildItem -LiteralPath $skillsRoot -Directory).Count -eq 11) 'Public snapshot must contain exactly 11 Skill directories.'
foreach ($name in $expectedSkills) {
    $skillRoot = Join-Path $skillsRoot $name
    $skillFile = Join-Path $skillRoot 'SKILL.md'
    Assert-Public (Test-Path -LiteralPath $skillFile -PathType Leaf) "Missing SKILL.md: $name"
    Assert-Public (Test-Path -LiteralPath (Join-Path $skillRoot 'agents\openai.yaml') -PathType Leaf) "Missing UI metadata: $name"
    Assert-Public (Test-Path -LiteralPath (Join-Path $skillRoot 'references\shared-runtime-protocol.md') -PathType Leaf) "Missing shared protocol: $name"
}

$allowedTemplateAgents = [System.IO.Path]::GetFullPath((Join-Path $skillsRoot 'ai-video-workflow\assets\project-template\AGENTS.md'))
$agentFiles = @(Get-ChildItem -LiteralPath $root -Recurse -Force -File -Filter 'AGENTS.md' -ErrorAction SilentlyContinue | Where-Object { Test-PublicPath -Path $_.FullName })
Assert-Public (($agentFiles.Count -eq 1) -and ([System.IO.Path]::GetFullPath($agentFiles[0].FullName) -eq $allowedTemplateAgents)) 'Only the generic project-template AGENTS.md may be public.'

$forbidden = @('MAINTENANCE_HANDOFF.md', 'releases', 'docs', 'protocols', '.git', 'user-sharing.md')
foreach ($name in $forbidden) {
    $hits = @(Get-ChildItem -LiteralPath $root -Recurse -Force -ErrorAction SilentlyContinue | Where-Object { $_.Name -eq $name })
    Assert-Public ($hits.Count -eq 0) "Forbidden public item present: $name"
}

$textFiles = Get-ChildItem -LiteralPath $root -Recurse -File | Where-Object {
    $_.Extension -in '.md', '.json', '.yaml', '.ps1' -and
    (Test-PublicPath -Path $_.FullName) -and
    $_.FullName -ne $PSCommandPath
}
$patterns = @('(?i)(api[_-]?key|secret|token|password|cookie|BEGIN (RSA |OPENSSH |EC )?PRIVATE KEY|aws_access_key_id|client_secret)', '[A-Za-z]:\\Users\\', '/Users/', '/home/', 'kalven_job', 'lawkuk9')
$hits = @($textFiles | Select-String -Pattern $patterns -Encoding utf8 -ErrorAction SilentlyContinue)
Assert-Public ($hits.Count -eq 0) 'Potential credential or local-path indicator found in public text files.'

if ($failures.Count -gt 0) {
    $failures | ForEach-Object { Write-Error $_ }
    exit 1
}
Write-Host "PASSED: public snapshot structure, boundary, and sensitive-text checks ($($expectedSkills.Count) Skills)."
