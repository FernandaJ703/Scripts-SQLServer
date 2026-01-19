# Script: cms_banco_sql_RunCheckList_Identity_Servidor.ps1

## Objetivo
Verificação do percentual de utilização dos campos identity.

## Localização no Repositório
- Diretório: `scripts/`
- Nome do arquivo: `cms_banco_sql_RunCheckList_Identity_Servidor.ps1`

## Responsável Técnico
- Nome: Valberti Martins / Fernanda Ruch
- Contato: valberti.sampaio@tivit.com / fernanda.garcia@tivit.com

## Parâmetros de Entrada
| Parâmetro | Descrição                          | Obrigatório | Valor padrão |
|-----------|------------------------------------|-------------|--------------|
| `$servers`| deve ser fornecido o nome do servidor SQL. O nome deve ser o mesmo que é exibido pelo comando `Select @@SERVERNAME`    | Sim     | `NULL`    |

## Ações Realizadas
1. Armazenar na variavel `$servers` o servidor informado a ser verificados.
2. Armezenar na variavel `$sqlQuery` a procedure que será executada.
3. A Variavel `$logFile` aponta para o arquivo `C:\Temp\LogRunChecklist_Identity_<Nome do Servidor>.txt`.
4. O `$sqlQuery` é executado no servidor da `$servers` gravando o resultado na `$logFile`.

## Pré-requisitos
- O usuário que irá executar o script tem que ter permissão no SQL Server.
- Servidor que irá executar o script tem que ter conectividade ao servidor SQL Server.
- As procedures de checlist devem existir na base DBATIVIT.
- O parâmetro deve ser informado.
- Script validado e aprovado conforme as políticas da TIVIT.

## Logs e Auditoria
- Logs gerados em: `C:\temp\`
- Auditoria disponível no Portal One Cloud.

## Histórico de Alterações
| Data       | Versão | Autor         | Alteração                         |
|------------|--------|---------------|------------------------------------|
| 05/12/2025 | 1.0    | Valberti / Fernanda | Criação do script                 |
| <DD/MM/AAAA>| <X.X> | <Nome>        | <Descrição da alteração>  
