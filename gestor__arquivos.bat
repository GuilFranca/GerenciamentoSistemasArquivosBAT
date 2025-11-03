@echo off
setlocal

set "RAIZ=C:\GestorArquivos"

call :registrar_log "Inicio do script de gestao de arquivos" "Sucesso"

echo Criando diretorios...
if not exist "%RAIZ%" (
    mkdir "%RAIZ%"
    call :registrar_log "Criacao de diretorio %RAIZ%" "Sucesso"
) else (
    call :registrar_log "Diretorio %RAIZ% ja existe" "Ignorado"
)

if not exist "%RAIZ%\Documentos" (
    mkdir "%RAIZ%\Documentos"
    call :registrar_log "Criacao de diretorio %RAIZ%\Documentos" "Sucesso"
) else (
    call :registrar_log "Diretorio %RAIZ%\Documentos ja existe" "Ignorado"
)

if not exist "%RAIZ%\Logs" (
    mkdir "%RAIZ%\Logs"
    call :registrar_log "Criacao de diretorio %RAIZ%\Logs" "Sucesso"
) else (
    call :registrar_log "Diretorio %RAIZ%\Logs já existe" "Ignorado"
)

if not exist "%RAIZ%\Backups" (
    mkdir "%RAIZ%\Backups"
    call :registrar_log "Criacao de diretorio %RAIZ%\Backups" "Sucesso"
) else (
    call :registrar_log "Diretorio %RAIZ%\Backups ja existe" "Ignorado"
)

echo Criando e escrevendo nos arquivos...
echo Relatório gerado em %DATE% %TIME% > "%RAIZ%\Documentos\relatorio.txt"
call :registrar_log "Criacao e escrita no arquivo relatorio.txt" "Sucesso"

echo Dados de clientes: João, Maria, Pedro > "%RAIZ%\Documentos\dados.csv"
call :registrar_log "Criacao e escrita no arquivo dados.csv" "Sucesso"

echo [config] > "%RAIZ%\Documentos\config.ini"
echo ambiente=produção >> "%RAIZ%\Documentos\config.ini"
call :registrar_log "Criacao e escrita no arquivo config.ini" "Sucesso"

echo Realizando backup...
xcopy "%RAIZ%\Documentos\*.*" "%RAIZ%\Backups\" /E /I /H /Y
if %ERRORLEVEL% == 0 (
    call :registrar_log "Backup de Documentos realizado com sucesso" "Sucesso"
) else (
    call :registrar_log "Falha ao realizar backup de Documentos" "Falha"
)

echo Backup realizado em %DATE% %TIME% > "%RAIZ%\Backups\backup_completo.bak"
call :registrar_log "Arquivo de backup completo gerado" "Sucesso"

echo Gerando relatorio de execucao...
set /a total_arquivos=3
set /a total_pastas=4
echo RELATORIO DE EXECUCAO > "%RAIZ%\resumo_execucao.txt"
echo ---------------------- >> "%RAIZ%\resumo_execucao.txt"
echo Total de arquivos criados: %total_arquivos% >> "%RAIZ%\resumo_execucao.txt"
echo Total de pastas criadas: %total_pastas% >> "%RAIZ%\resumo_execucao.txt"
echo Data/Hora do backup: %DATE% %TIME% >> "%RAIZ%\resumo_execucao.txt"
call :registrar_log "Relatorio de execução gerado" "Sucesso"

call :registrar_log "Fim do script de gestao de arquivos" "Sucesso"

pause
exit /b

:registrar_log
set "datahora=%DATE% %TIME%"
set "msg=%~1"
set "resultado=%~2"
echo %datahora% - %msg% - %resultado% >> "%RAIZ%\Logs\atividade.log"
exit /b
