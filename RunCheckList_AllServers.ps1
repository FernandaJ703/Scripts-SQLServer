#RunCheckList_AllServers.ps1
# Define uma lista de instâncias do SQL Server.
# Use "ServerName" para instância padrão ou "ServerName\InstanceName" para instâncias nomeadas.
$servers = @("mi-prd-br-04.96138b76ad37.database.windows.net",
"mi-prd-br-05.e1fdfbef41b8.database.windows.net",
"PWNBS-BHEGEM05",
"PWNBS-BHEGEM06",
"S530CVBHEDYCRM1",
"PWNBS-RDS01\RDSFARM_HA1",
"SA-CORP-CIMDB0",
"SA-CORP-CIMDB01\COL",
"SA-CORP-CIMDB02\MED",
"S530BHECFGEMDB3\OPR",
"SA-CORP-CIMDB13\PME",
"SA-CORP-MFRONT3",
"SA-CORP-SQL02\S",
"SA-CORP-SQL03\T",
"SA-CORP-SQL05\L",
"SA-CORP-SQL07\V",
"SA-CORP-SQL08\U",
"SQL11\SQL11",
"SQL12\SQL12")

# Define a consulta SQL para executar a stored procedure.
# Substitua 'NomeDaProcedure' e os parâmetros conforme necessário.
$sqlQuery = "exec  DBATIVIT..sp_Checklist;"

# Opcional: Define um arquivo de log para registrar os resultados.
$logFile = "C:\Temp\LogRunChecklist_AllServers.txt"

# Inicializa o arquivo de log.
Write-Output "Execução iniciada em $(Get-Date)" | Out-File $logFile

# Loop através de cada servidor na lista.
foreach ($server in $servers) {
    Write-Host "Trabalhando na instância [$server]..." -ForegroundColor Yellow
    Write-Output "Trabalhando na instância [$server]..." | Out-File $logFile -Append
    try {
        # Executa a stored procedure usando Invoke-Sqlcmd.
        # Captura a saída e registra no log.
        Invoke-Sqlcmd -ServerInstance $server -Database "DBATIVIT" -Username "tvtmon" -Password "QVk1FdPD0K3WAaW7*" -TrustServerCertificate -Query $sqlQuery | Out-File $logFile -Append

        Write-Host "Sucesso em [$server]" -ForegroundColor Green
        Write-Output "Sucesso em [$server]" | Out-File $logFile -Append

    } catch {
        # Captura e registra erros.
        $errorMessage = $_.Exception.Message
        Write-Host "Erro em [$server]: $errorMessage" -ForegroundColor Red
        Write-Output "Erro em [$server]: $errorMessage" | Out-File $logFile -Append
    }
}

Write-Host "Execução concluída. Verifique o arquivo de log em $logFile." -ForegroundColor Cyan
