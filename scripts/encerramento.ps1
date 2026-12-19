# Garante leitura e saída em UTF-8 no Windows PowerShell
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

# Carrega o arquivo de configuração (que fica fora do Git)
$configPath = Join-Path $PSScriptRoot "..\config.json"

if (-not (Test-Path $configPath)) {
    Write-Host "Erro: arquivo config.json não encontrado na raiz do projeto." -ForegroundColor Red
    Write-Host "Copie o config.example.json para config.json e preencha com seus dados." -ForegroundColor Yellow
    exit 1
}

$config = Get-Content -Path $configPath -Raw -Encoding UTF8 | ConvertFrom-Json
$encerramento = $config.encerramento

# Copia a mensagem de status do Teams para a área de transferência (Ctrl+V)
Set-Clipboard -Value $encerramento.statusTeams
Write-Host "Status de encerramento copiado para a área de transferência!" -ForegroundColor Cyan

# Dispara para cada fluxo de encerramento configurado
$total = $encerramento.fluxos.Count
$atual = 0

foreach ($fluxo in $encerramento.fluxos) {
    $atual++
    $body = @{
        destinatarios = $fluxo.destinatarios
        mensagem      = $encerramento.mensagem
        statusTeams   = $encerramento.statusTeams
    } | ConvertTo-Json -Depth 3

    try {
        Invoke-RestMethod -Uri $fluxo.flowUrl -Method Post -Body $body -ContentType "application/json; charset=utf-8" | Out-Null
        Write-Host "[$atual/$total] $($fluxo.nome): aviso de encerramento disparado com sucesso!" -ForegroundColor Green
    }
    catch {
        Write-Host "[$atual/$total] $($fluxo.nome): erro ao disparar -> $($_.Exception.Message)" -ForegroundColor Red
    }
}