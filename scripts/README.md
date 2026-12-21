# Servidor MCP de Yahoo Finance (yfinance)

El servidor `yfinance` (`uvx mcp-yahoo-finance`) da a Claude precios, históricos,
estados financieros, dividendos y noticias de Yahoo Finance.

## Sesiones de Claude Code sobre este repo

El archivo `.mcp.json` de la raíz lo registra automáticamente. La primera vez,
Claude Code puede pedir que apruebes el servidor del proyecto.

En Claude Code en la web, el entorno debe permitir estos hosts:
`query1.finance.yahoo.com`, `query2.finance.yahoo.com`, `fc.yahoo.com`.

## Otro equipo Windows (Cowork / Claude Desktop / Claude Code CLI)

1. Clona o actualiza el repo en ese equipo.
2. En PowerShell, desde la raíz del repo:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\setup-yfinance-mcp.ps1
   ```

3. Cierra Claude por completo (icono de la bandeja > Quit) y vuelve a abrirlo.

El script instala `uv` si falta, añade `yfinance` a `claude_desktop_config.json`
(guardando antes una copia `.bak`) y, si tienes Claude Code CLI, lo registra
también para tu usuario. Se puede ejecutar más de una vez sin problema.
