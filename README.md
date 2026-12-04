# 🛒 TechMart Corporate Systems (`db_techmart`)

> **SGBD:** `MySQL 8.0+` &nbsp;|&nbsp; **Status:** ✅ `Homologado` &nbsp;|&nbsp; **Modelo:** `Relacional (DDL, DML, DQL, DCL)`

Projeto completo de modelagem, manipulação, automação, segurança e contingência de Banco de Dados Relacional desenvolvido para homologação técnica.

* **Autor:** Cauã Gabriel Oliveira da Silva
* **Turma:** 2º Ano E.M.
* **SGBD:** MySQL 8.0+

---

## 📂 Estrutura do Repositório

| Arquivo | Etapa | Descrição |
| :--- | :---: | :--- |
| `01_sprint1_ddl.sql` | Sprint 1 | Criação do banco `db_techmart`, 8 tabelas, chaves primárias, estrangeiras e restrições (DDL). |
| `02_sprint2_dml_dql.sql` | Sprint 2 | Carga inicial de dados (DML) e 10 consultas analíticas/gerenciais com `JOIN`, `CTE` e subqueries (DQL). |
| `03_sprint3_automacao_dcl.sql` | Sprint 3 | Stored Procedure, Function, Triggers de estoque/faturamento e controle de acesso de usuários (DCL). |
| `backup_db_techmart_full.sql` | Sprint 3 | Dump completo da estrutura, dados, rotinas e gatilhos para recuperação de desastres. |
| [`evidencias/`](evidencias/) | Sprint 3 | Prints comprobatórios dos testes de trava, fidelidade, triggers e backup/restore. |

---

## ⚙️ Principais Recursos Implementados

* **Automação Comercial:**
  * `sp_aplicar_desconto_categoria`: Reajuste promocional em lote com trava de segurança (`0% < desconto <= 50%`) e log automático.
  * `fn_classificar_fidelidade_cliente`: Classificação automática de clientes (`DIAMANTE`, `OURO`, `PRATA` e `PROSPECT`).
* **Blindagem Reativa (Triggers):**
  * Validação preventiva de saldo em estoque e preenchimento automático de preço unitário (`BEFORE INSERT`).
  * Baixa automática de estoque, atualização do total do pedido e auditoria (`AFTER INSERT`).
  * Estorno automático de estoque e abatimento financeiro em caso de remoção de item (`AFTER DELETE`).
* **Segurança e Governança (DCL):**
  * Segregação de privilégios para os perfis `admin_dba`, `gerente_comercial` (com restrição via `REVOKE`) e `operador_pdv`.

---

## 🚀 Como Executar o Projeto

### Opção A: Execução passo a passo (Scripts)
1. Execute `01_sprint1_ddl.sql` no MySQL Workbench para criar a estrutura do banco.
2. Execute `02_sprint2_dml_dql.sql` para popular as tabelas e gerar os relatórios.
3. Execute `03_sprint3_automacao_dcl.sql` para criar as rotinas, triggers e perfis de acesso.

### Opção B: Restauração rápida (Contingência)
1. No MySQL Workbench, acesse **Server → Data Import**.
2. Selecione **Import from Self-Contained File** e aponte para `backup_db_techmart_full.sql`.
3. Defina o schema de destino como `db_techmart` e clique em **Start Import**.
