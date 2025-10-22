@echo off
setlocal

:: Definindo o diretório principal
set "RAIZ=C:\GestorArquivos"

:: Função para registrar atividades no log
call :registrar_log "Início do script de gestão de arquivos" "Sucesso"

:: Criando os diretórios
echo Criando diretórios...
if not exist "%RAIZ%" (
    mkdir "%RAIZ%"
    call :registrar_log "Criação de diretório %RAIZ%" "Sucesso"
) else (
    call :registrar_log "Diretório %RAIZ% já existe" "Ignorado"
)

if not exist "%RAIZ%\Documentos" (
    mkdir "%RAIZ%\Documentos"
    call :registrar_log "Criação de diretório %RAIZ%\Documentos" "Sucesso"
) else (
    call :registrar_log "Diretório %RAIZ%\Documentos já existe" "Ignorado"
)

if not exist "%RAIZ%\Logs" (
    mkdir "%RAIZ%\Logs"
    call :registrar_log "Criação de diretório %RAIZ%\Logs" "Sucesso"
) else (
    call :registrar_log "Diretório %RAIZ%\Logs já existe" "Ignorado"
)

if not exist "%RAIZ%\Backups" (
    mkdir "%RAIZ%\Backups"
    call :registrar_log "Criação de diretório %RAIZ%\Backups" "Sucesso"
) else (
    call :registrar_log "Diretório %RAIZ%\Backups já existe" "Ignorado"
)

:: Criando e escrevendo nos arquivos de texto
echo Criando e escrevendo nos arquivos...
echo Relatório gerado em %DATE% %TIME% > "%RAIZ%\Documentos\relatorio.txt"
call :registrar_log "Criação e escrita no arquivo relatorio.txt" "Sucesso"

echo Dados de clientes: João, Maria, Pedro > "%RAIZ%\Documentos\dados.csv"
call :registrar_log "Criação e escrita no arquivo dados.csv" "Sucesso"

echo [config] > "%RAIZ%\Documentos\config.ini"
echo ambiente=produção >> "%RAIZ%\Documentos\config.ini"
call :registrar_log "Criação e escrita no arquivo config.ini" "Sucesso"

:: Simulação de backup
echo Realizando backup...
xcopy "%RAIZ%\Documentos\*.*" "%RAIZ%\Backups\" /E /I /H /Y
if %ERRORLEVEL% == 0 (
    call :registrar_log "Backup de Documentos realizado com sucesso" "Sucesso"
) else (
    call :registrar_log "Falha ao realizar backup de Documentos" "Falha"
)

:: Gerando arquivo de backup completo
echo Backup realizado em %DATE% %TIME% > "%RAIZ%\Backups\backup_completo.bak"
call :registrar_log "Arquivo de backup completo gerado" "Sucesso"

:: Criando o relatório final de execução
echo Gerando relatório de execução...
set /a total_arquivos=3
set /a total_pastas=4
echo RELATÓRIO DE EXECUÇÃO > "%RAIZ%\resumo_execucao.txt"
echo ---------------------- >> "%RAIZ%\resumo_execucao.txt"
echo Total de arquivos criados: %total_arquivos% >> "%RAIZ%\resumo_execucao.txt"
echo Total de pastas criadas: %total_pastas% >> "%RAIZ%\resumo_execucao.txt"
echo Data/Hora do backup: %DATE% %TIME% >> "%RAIZ%\resumo_execucao.txt"
call :registrar_log "Relatório de execução gerado" "Sucesso"

:: Fim do script
call :registrar_log "Fim do script de gestão de arquivos" "Sucesso"
exit /b

:: Função para registrar no log
:registrar_log
set "datahora=%DATE% %TIME%"
set "msg=%~1"
set "resultado=%~2"
echo %datahora% - %msg% - %resultado% >> "%RAIZ%\Logs\atividade.log"
exit /b
