#Requires -Version 7.6

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true

$deployRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$repoRoot = (Resolve-Path (Join-Path $deployRoot '../..')).Path
$serverProject = Join-Path $repoRoot 'src/MyWorkID.Server/MyWorkID.Server.csproj'
$clientRoot = Join-Path $repoRoot 'src/MyWorkID.Client'
$distRoot = Join-Path $deployRoot '.azd/dist'
$publishRoot = Join-Path $deployRoot ".azd/publish-$([guid]::NewGuid())"

if (Test-Path -LiteralPath $distRoot) {
    Remove-Item -LiteralPath $distRoot -Recurse -Force
}

Get-Command npm, dotnet -ErrorAction Stop | Out-Null

try {
    Push-Location $clientRoot
    try {
        npm ci
        npm run build
    }
    finally {
        Pop-Location
    }

    dotnet publish $serverProject -c Release -p:RestoreLockedMode=true -o $publishRoot

    $runtimeConfig = Get-Content -LiteralPath (Join-Path $publishRoot 'MyWorkID.Server.runtimeconfig.json') -Raw | ConvertFrom-Json
    if ($runtimeConfig.runtimeOptions.tfm -cne 'net11.0') {
        throw 'MyWorkID must target .NET 11 to match the App Service runtime.'
    }

    $wwwroot = Join-Path $publishRoot 'wwwroot'
    New-Item -ItemType Directory -Path $wwwroot -Force | Out-Null
    Copy-Item -Path (Join-Path $clientRoot 'dist/*') -Destination $wwwroot -Recurse -Force
    if (-not (Test-Path -LiteralPath (Join-Path $wwwroot 'index.html') -PathType Leaf)) {
        throw 'The MyWorkID client build did not produce wwwroot/index.html.'
    }

    Move-Item -LiteralPath $publishRoot -Destination $distRoot
}
finally {
    if (Test-Path -LiteralPath $publishRoot) {
        Remove-Item -LiteralPath $publishRoot -Recurse -Force
    }
}
