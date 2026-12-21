<#
  Configura el servidor MCP de Yahoo Finance (yfinance) en un equipo Windows:
    1. Instala uv (incluye uvx) si no está.
    2. Añade "yfinance" a la configuración de Claude Desktop / Cowork
       (instalador clásico y versión Microsoft Store), con copia .bak.
    3. Si Claude Code CLI está instalado, lo registra también a nivel de usuario.

  Uso (desde la raíz del repo, en PowerShell):
    powershell -ExecutionPolicy Bypass -File .\scripts\setup-yfinance-mcp.ps1

  Se puede ejecutar varias veces sin problema.
#>
$ErrorActionPreference = 'Stop'

function Find-Uvx {
    $cmd = Get-Command uvx -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    $candidates = @(
        (Join-Path $env:USERPROFILE '.local\bin\uvx.exe'),
        (Join-Path $env:USERPROFILE '.cargo\bin\uvx.exe')
    )
    foreach ($c in $candidates) { if (Test-Path $c) { return $c } }
    return $null
}

# Las llamadas a programas externos no deben abortar el script por escribir en stderr.
function Invoke-Native([scriptblock]$Block) {
    $prev = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try { & $Block } finally { $ErrorActionPreference = $prev }
}

# 1. uv / uvx
$uvx = Find-Uvx
if (-not $uvx) {
    Write-Host 'Instalando uv (incluye uvx)...'
    Invoke-Native { powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex" }
    $uvx = Find-Uvx
    if (-not $uvx) {
        throw 'No se encontro uvx tras instalar uv. Cierra y abre PowerShell y vuelve a ejecutar el script.'
    }
}
Write-Host "uvx encontrado en: $uvx"

# Descarga previa del paquete para que el primer arranque en Claude sea rapido.
Write-Host 'Descargando mcp-yahoo-finance...'
Invoke-Native { & $uvx --from mcp-yahoo-finance python -c "print('mcp-yahoo-finance listo')" }

# 2. Claude Desktop / Cowork
$configPaths = @(Join-Path $env:APPDATA 'Claude\claude_desktop_config.json')
$storePkgs = Get-ChildItem (Join-Path $env:LOCALAPPDATA 'Packages') -Directory -Filter 'Claude_*' -ErrorAction SilentlyContinue
foreach ($p in $storePkgs) {
    $configPaths += (Join-Path $p.FullName 'LocalCache\Roaming\Claude\claude_desktop_config.json')
}

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
foreach ($path in $configPaths) {
    $dir = Split-Path $path -Parent
    if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }

    $config = $null
    if (Test-Path $path) {
        $raw = [System.IO.File]::ReadAllText($path)
        if ($raw.Trim()) {
            Copy-Item $path "$path.bak" -Force
            try { $config = $raw | ConvertFrom-Json }
            catch { throw "El archivo $path no es JSON valido. Corrigelo (hay copia en $path.bak) y vuelve a ejecutar." }
        }
    }
    if (-not $config) { $config = [pscustomobject]@{} }

    if (-not ($config.PSObject.Properties.Name -contains 'mcpServers')) {
        $config | Add-Member -NotePropertyName mcpServers -NotePropertyValue ([pscustomobject]@{})
    }
    $server = [pscustomobject]@{ command = $uvx; args = @('mcp-yahoo-finance') }
    if ($config.mcpServers.PSObject.Properties.Name -contains 'yfinance') {
        $config.mcpServers.yfinance = $server
    } else {
        $config.mcpServers | Add-Member -NotePropertyName yfinance -NotePropertyValue $server
    }

    [System.IO.File]::WriteAllText($path, ($config | ConvertTo-Json -Depth 20), $utf8NoBom)
    Write-Host "Configurado: $path"
}

# 3. Claude Code CLI (opcional)
if (Get-Command claude -ErrorAction SilentlyContinue) {
    Write-Host 'Registrando yfinance en Claude Code CLI (scope user)...'
    Invoke-Native {
        claude mcp remove yfinance -s user 2>$null | Out-Null
        claude mcp add -s user yfinance -- $uvx mcp-yahoo-finance
    }
} else {
    Write-Host 'Claude Code CLI no encontrado; se omite ese paso.'
}

Write-Host ''
Write-Host 'Listo. Cierra Claude por completo (icono de la bandeja > Quit) y vuelve a abrirlo.'
Write-Host 'Prueba pidiendo: "dame el precio actual de AAPL".'
