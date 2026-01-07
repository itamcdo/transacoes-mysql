# Desafio – Transações, Procedures e Backup MySQL

## Descrição
Este projeto tem como objetivo demonstrar o uso de transações no MySQL,
incluindo controle manual de commit e rollback, uso de procedures com
tratamento de erro e execução de backup e recovery do banco de dados.

## Estrutura do Projeto
- transacoes.sql → Transações manuais (COMMIT / ROLLBACK)
- procedure_transacao.sql → Procedure com transação e SAVEPOINT
- ecommerce_completo.sql → Backup completo do banco e-commerce

## Tecnologias Utilizadas
- MySQL
- VS Code
- Git / GitHub

## Backup e Recovery
O backup foi realizado utilizando o comando mysqldump com suporte a
procedures, eventos e triggers.
