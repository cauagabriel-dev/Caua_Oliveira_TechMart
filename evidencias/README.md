# 📸 Evidências de Homologação — Sprint 3 (`db_techmart`)

Comprovação visual dos testes funcionais, automações, regras de segurança e plano de contingência executados no MySQL Workbench.

---

### 1. Trava de Segurança e Campanha Promocional (`sp_aplicar_desconto_categoria`)
Validação do bloqueio de percentuais inválidos (`<= 0%` ou `> 50%`) e aplicação bem-sucedida de desconto em lote.

![Trava de Desconto](01_trava_desconto.png)

---

### 2. Classificador Automático de Fidelidade (`fn_classificar_fidelidade_cliente`)
Consulta retornando os selos `DIAMANTE`, `OURO`, `PRATA` e `PROSPECT (SEM COMPRAS)` conforme o histórico de pedidos.

![Fidelidade de Clientes](02_fidelidade_clientes.png)

---

### 3. Rastreabilidade e Triggers de Estoque (`log_auditoria_operacoes`)
Registros gravados automaticamente na tabela de auditoria após operações de venda e reajuste promocional.

![Log de Auditoria](03_triggers_auditoria.png)

---

### 4. Contingência: Backup e Restauração (`backup_db_techmart_full.sql`)
Comprovação da estrutura e dos gatilhos do banco `db_techmart` restaurados após simulação de perda total (`DROP DATABASE`).

![Backup e Restore](04_backup_restore.png)
