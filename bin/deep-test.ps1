#Requires -Version 5.1
<#
.SYNOPSIS
    Deep validation for the bucket: static manifest rules, cross-manifest
    consistency, URL liveness, autoupdate expansion and version resolution.

.DESCRIPTION
    Layer 1 runs offline and encodes the mistakes that used to reach main: an
    architecture without an autoupdate counterpart, a version literal in a path
    the weekly job cannot rewrite, a checkver that silently truncates a tag, and
    the contributing-guideline style rules (field order, single-item string
    arrays, sentence punctuation).

.PARAMETER SkipOnline
    Keep the layer 1 and 2 checks, skip the URL liveness probes.

.PARAMETER LintOnly
    Run only the offline layers (1 and 2), fast enough for a pre-commit check.

.NOTES
    Exit code = number of hard failures. Warnings do not fail the run.
    Set GH_TOKEN env var to authenticate GitHub API calls (rate limits).
#>
[CmdletBinding()]
param([switch]$SkipOnline, [switch]$LintOnly)

$ErrorActionPreference = 'Continue'
$bucketRoot = Split-Path $PSScriptRoot -Parent
$bucketDir = Join-Path $bucketRoot 'bucket'
$UA = 'Scoop/1.0 (+https://github.com/gandli/scoop-proxy)'
$script:Failed = 0
$script:Warned = 0

function Write-Result([bool]$ok, [string]$name, [string]$detail, [switch]$IsWarn) {
    if ($ok) { Write-Host "  [PASS] $name" }
    elseif ($IsWarn) { $script:Warned++; Write-Host "  [WARN] $name : $detail" }
    else { $script:Failed++; Write-Host "  [FAIL] $name : $detail" }
}

function Test-Url([string]$url, [string]$name) {
    if ([string]::IsNullOrWhiteSpace($url)) { Write-Result $false $name 'empty url'; return }
    $target = ($url -split '#')[0]
    for ($i = 0; $i -lt 2; $i++) {
        try {
            $resp = Invoke-WebRequest -Uri $target -Method Head -UserAgent $UA -UseBasicParsing -MaximumRedirection 5 -TimeoutSec 30 -ErrorAction Stop
            if ($resp.StatusCode -ge 200 -and $resp.StatusCode -lt 300) { Write-Result $true $name; return }
        } catch {
            $code = $null
            if ($_.Exception.Response) { $code = [int]$_.Exception.Response.StatusCode }
            if ($code -in 429, 403, 503) { Write-Result $false $name "HTTP $code (rate limited / transient)" -IsWarn; return }
            if ($i -eq 0) { Start-Sleep 2; continue }
            Write-Result $false $name "HTTP $code / $($_.Exception.Message)"
            return
        }
    }
}

# a field that carries the current version is only safe when autoupdate rewrites
# it; anything else stays frozen at the old version after the weekly bump
function Test-VersionLiteral([string]$value, [string]$version) {
    if ([string]::IsNullOrEmpty($value) -or [string]::IsNullOrEmpty($version)) { return $false }
    return $value.Contains($version)
}

function Test-Rewritable($autoupdateValue) {
    if ($null -eq $autoupdateValue) { return $false }
    return ((@($autoupdateValue) -join '') -match '\$version')
}

# 'bin' accepts a string, an array of strings, and [target, name] pairs
function Get-BinTargets($bin) {
    $targets = @()
    foreach ($entry in @($bin)) {
        if ($null -eq $entry) { continue }
        if ($entry -is [string]) { $targets += $entry }
        else { $targets += [string]$entry[0] }
    }
    return $targets
}

# checkver: use $env:SCOOP_HOME if set (CI), else the local scoop install
$checkver = if ($env:SCOOP_HOME) { Join-Path $env:SCOOP_HOME 'bin\checkver.ps1' }
            else { "$env:USERPROFILE\scoop\apps\scoop\current\bin\checkver.ps1" }

$manifests = Get-ChildItem $bucketDir -Filter *.json

Write-Host "`n=== Layer 1: static manifest rules ==="
$archEntries = 0
foreach ($f in $manifests) {
    $m = Get-Content $f.FullName -Raw | ConvertFrom-Json
    $name = $f.BaseName
    $version = [string]$m.version
    $au = $m.autoupdate
    $archNames = @()
    if ($m.architecture) { $archNames = @($m.architecture.PSObject.Properties.Name) }
    $auArchNames = @()
    if ($au -and $au.architecture) { $auArchNames = @($au.architecture.PSObject.Properties.Name) }
    $auExtractTop = $null
    $auBinTop = $null
    if ($au -and $au.PSObject.Properties['extract_dir']) { $auExtractTop = $au.extract_dir }
    if ($au -and $au.PSObject.Properties['bin']) { $auBinTop = $au.bin }

    # an architecture the weekly job does not know about keeps its old url and
    # hash forever, so the install breaks on the next release
    foreach ($arch in $archNames) {
        $archEntries++
        if ($auArchNames -notcontains $arch) {
            Write-Result $false "$name autoupdate covers $arch" 'architecture entry has no autoupdate.architecture counterpart'
        }
    }

    if (Test-VersionLiteral ([string]$m.extract_dir) $version) {
        Write-Result (Test-Rewritable $auExtractTop) "$name extract_dir is rewritable" 'extract_dir pins the version, autoupdate.extract_dir carries no $version'
    }
    foreach ($target in Get-BinTargets $m.bin) {
        if (Test-VersionLiteral $target $version) {
            Write-Result (Test-Rewritable $auBinTop) "$name bin is rewritable" 'bin pins the version, autoupdate.bin carries no $version'
        }
    }

    foreach ($arch in $archNames) {
        $a = $m.architecture.$arch
        $aa = $null
        if ($auArchNames -contains $arch) { $aa = $au.architecture.$arch }
        $auExtract = $auExtractTop
        $auBin = $auBinTop
        if ($aa -and $aa.PSObject.Properties['extract_dir']) { $auExtract = $aa.extract_dir }
        if ($aa -and $aa.PSObject.Properties['bin']) { $auBin = $aa.bin }

        if (Test-VersionLiteral ([string]$a.extract_dir) $version) {
            Write-Result (Test-Rewritable $auExtract) "$name/$arch extract_dir is rewritable" 'extract_dir pins the version, no autoupdate counterpart carries $version'
        }
        foreach ($target in Get-BinTargets $a.bin) {
            if (Test-VersionLiteral $target $version) {
                Write-Result (Test-Rewritable $auBin) "$name/$arch bin is rewritable" 'bin pins the version, no autoupdate counterpart carries $version'
            }
        }
    }

    # shortcuts and hook scripts are never rewritten by autoupdate
    foreach ($shortcut in @($m.shortcuts)) {
        if ($null -eq $shortcut) { continue }
        $target = [string](@($shortcut)[0])
        if (Test-VersionLiteral $target $version) {
            Write-Result $false "$name shortcut target" 'shortcuts are not rewritten by autoupdate, drop the version literal'
        }
    }
    foreach ($hook in 'pre_install', 'post_install') {
        foreach ($line in @($m.$hook)) {
            if ($null -eq $line) { continue }
            if (Test-VersionLiteral ([string]$line) $version) {
                Write-Result $false "$name $hook" 'hook scripts are not rewritten by autoupdate, drop the version literal'
            }
        }
    }

    # the default github checkver regex is (?:v|V)?([\d.-]+): a tag such as
    # v1.19.8-chain.29 resolves to '1.19.8-' and v0.6.31+105 to '0.6.31', which
    # then points the weekly job at an asset that does not exist
    $defaultGithubRegex = $false
    if ($m.checkver -eq 'github') {
        $defaultGithubRegex = $true
    } elseif ($m.checkver -and $m.checkver.github) {
        if (-not $m.checkver.regex -and -not $m.checkver.re) { $defaultGithubRegex = $true }
    }
    if ($defaultGithubRegex -and $version -notmatch '^(?:v|V)?[\d.-]+$') {
        Write-Result $false "$name checkver resolves the whole tag" 'the default github regex truncates this version, give checkver an explicit regex'
    }

    # contributing-guideline style: fields in the documented order, single-item
    # arrays written as strings, descriptions and notes as complete sentences
    $fieldOrder = @(
        'version', 'description', 'homepage', 'license', 'notes', 'depends', 'suggest',
        'architecture', 'extract_dir', 'extract_to', 'pre_install', 'installer', 'post_install',
        'env_add_path', 'env_set', 'bin', 'shortcuts', 'persist', 'pre_uninstall', 'uninstaller',
        'post_uninstall', 'checkver', 'autoupdate'
    )
    $present = @($m.PSObject.Properties.Name | Where-Object { $fieldOrder -contains $_ })
    for ($i = 1; $i -lt $present.Count; $i++) {
        $prev = $fieldOrder.IndexOf($present[$i - 1])
        $cur = $fieldOrder.IndexOf($present[$i])
        if ($cur -lt $prev) {
            Write-Result $false "$name field order" "'$($present[$i])' appears after '$($present[$i - 1])'; follow the guideline field order"
            break
        }
    }

    foreach ($field in 'notes', 'pre_install', 'post_install', 'persist') {
        $value = $m.$field
        if ($value -is [array] -and $value.Count -eq 1 -and $value[0] -is [string]) {
            Write-Result $false "$name $field is a string" 'single-item arrays are written as strings'
        }
    }
    foreach ($arch in $archNames) {
        foreach ($field in 'pre_install', 'post_install') {
            $value = $m.architecture.$arch.$field
            if ($value -is [array] -and $value.Count -eq 1 -and $value[0] -is [string]) {
                Write-Result $false "$name/$arch $field is a string" 'single-item arrays are written as strings'
            }
        }
    }

    $notesList = @()
    if ($m.notes) { $notesList = @($m.notes) }
    foreach ($note in $notesList) {
        if ($note -and $note -notmatch '[.!?）)"]$') {
            $excerpt = if ($note.Length -gt 40) { $note.Substring($note.Length - 40) } else { $note }
            Write-Result $false "$name notes end with punctuation" "notes are sentences; this one ends with '$excerpt'"
        }
    }
    if ($m.description -and $m.description -notmatch '[.!?]$') {
        Write-Result $false "$name description ends with a sentence" 'descriptions are sentences ending with a period'
    }
}
Write-Result $true "static rules ($($manifests.Count) manifests, $archEntries architecture entries)"

Write-Host "`n=== Layer 2: cross-manifest consistency ==="
$allBins = @{}
foreach ($f in $manifests) {
    $m = Get-Content $f.FullName -Raw | ConvertFrom-Json
    $name = $f.BaseName
    if (-not $m.bin) { continue }
    foreach ($b in @($m.bin)) {
        if ($null -eq $b) { continue }
        if ($b -is [string]) { $binName = $b }
        elseif ($b.Count -gt 1) { $binName = $b[1] }
        else { $binName = $b[0] }
        $binName = ($binName -replace '\.exe$', '').ToLower()
        if ($allBins.ContainsKey($binName) -and $allBins[$binName] -ne $name) {
            Write-Result $false "shim '$binName'" "collision between $name and $($allBins[$binName])"
        }
        $allBins[$binName] = $name
    }
}
Write-Result $true "shim uniqueness ($($allBins.Count) shims across $($manifests.Count) manifests)"

if ($LintOnly) {
    Write-Host "`n=== Summary: $($manifests.Count) manifests | FAIL $script:Failed | WARN $script:Warned (offline layers only) ==="
    exit $script:Failed
}


Write-Host "`n=== Layer 3: URL liveness ==="
foreach ($f in $manifests) {
    $m = Get-Content $f.FullName -Raw | ConvertFrom-Json
    $name = $f.BaseName
    Test-Url $m.homepage "$name homepage"
    $licenseUrl = $m.license.url
    if ($licenseUrl -and $licenseUrl -match '^https?://') { Test-Url $licenseUrl "$name license.url" }
    if ($SkipOnline) { continue }
    foreach ($prop in $m.architecture.PSObject.Properties) {
        foreach ($u in @($prop.Value.url)) { Test-Url $u "$name/$($prop.Name) install url" }
    }
}

Write-Host "`n=== Layer 4: autoupdate expansion + version resolution ==="
$temp = Join-Path $env:TEMP 'deep-test'
if (Test-Path $temp) { Remove-Item $temp -Recurse -Force }
New-Item -ItemType Directory $temp | Out-Null
# manifests whose hashes are backfilled by the auto-update workflow (no upstream hash source)
$backfillList = @('uu-remote')

foreach ($f in $manifests) {
    $name = $f.BaseName
    $real = Get-Content $f.FullName -Raw | ConvertFrom-Json

    # expand autoupdate on a fake-version copy: the resolved version and
    # expanded urls/hashes both come out of the updated manifest
    $copy = Get-Content $f.FullName -Raw | ConvertFrom-Json
    $copy.version = '0.0.0-audit'
    $copyPath = Join-Path $temp "$name.json"
    [IO.File]::WriteAllText($copyPath, ($copy | ConvertTo-Json -Depth 32), [System.Text.UTF8Encoding]::new($false))
    $null = & $checkver $name -Dir $temp -Update 2>&1
    $updated = Get-Content $copyPath -Raw | ConvertFrom-Json
    $resolved = $updated.version

    if ($resolved -match '^\d[\w.\-+]*$') {
        if ($resolved -ne $real.version) {
            Write-Host "  [INFO] $name manifest=$($real.version) upstream=$resolved"
        }
        Write-Result $true "$name version resolution"
    } else {
        Write-Result $false "$name version resolution" "unresolvable: $resolved"
        continue
    }

    $archCount = 0; $expandOk = $true; $hashOk = $true; $detail = @()
    $urlGroups = @()
    if ($updated.url) { $urlGroups += @($updated.url) }
    if ($updated.architecture) {
        foreach ($prop in $updated.architecture.PSObject.Properties) {
            $archCount++
            $urlGroups += @($prop.Value.url)
            $hashConf = $prop.Value.hash
            $isGithub = ((@($prop.Value.url)[0]) -split '#')[0] -match 'github\.com/[^/]+/[^/]+/releases/download/'
            if (-not $hashConf -and -not $isGithub -and $name -notin $backfillList) {
                $hashOk = $false; $detail += "no hash source for $($prop.Name)"
            }
            if ($hashConf -and $hashConf.url -match '^https?://') {
                $hUrl = ($hashConf.url -split '#')[0]
                try {
                    $h = (Invoke-WebRequest -Uri $hUrl -UserAgent $UA -UseBasicParsing -TimeoutSec 30).Content
                    if ($h -notmatch '[a-fA-F0-9]{64}') { $hashOk = $false; $detail += "hash url returned no sha256: $hUrl" }
                } catch { $hashOk = $false; $detail += "hash url unreachable: $hUrl" }
            }
        }
    }
    foreach ($u in $urlGroups) {
        if ($u -match '\$version|0\.0\.0-audit|\$basename|\$match') { $expandOk = $false; $detail += "unexpanded url: $u" }
    }
    Write-Result ($expandOk -and $hashOk) "$name autoupdate ($archCount arch)" ($detail -join '; ')
}

Write-Host "`n=== Summary: $($manifests.Count) manifests | FAIL $script:Failed | WARN $script:Warned ==="
exit $script:Failed
