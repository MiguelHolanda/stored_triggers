# stored_triggers

# 🎬 Banco de Dados Cinema

## 📌 Sobre o projeto

Este projeto consiste em um banco de dados desenvolvido em MySQL para gerenciar as principais informações de um cinema.

O sistema permite cadastrar filmes, salas e sessões, utilizando Stored Procedures e Triggers para automatizar operações e registrar alterações.

## 🛠️ Tecnologias utilizadas

- MySQL
- SQL
- Stored Procedures
- Triggers

## 🗄️ Estrutura do banco de dados

O banco possui quatro tabelas:

- **filmes:** armazena informações dos filmes.
- **salas:** armazena as salas e suas capacidades.
- **sessoes:** registra as sessões dos filmes.
- **historico_filmes:** registra alterações nos títulos dos filmes.

## ⚙️ Stored Procedure

### cadastrar_sessao

Responsável por cadastrar sessões de cinema, recebendo os seguintes parâmetros:

- ID do filme;
- ID da sala;
- Data e horário;
- Preço da sessão.

**Exemplo:**

```sql
CALL cadastrar_sessao(
    1, 1, '2027-01-15 19:30:00', 25.00
);
```

## 🔔 Trigger

### historico_filme

Responsável por registrar automaticamente alterações nos títulos dos filmes.

Quando um título é atualizado, a Trigger armazena:

- ID do filme;
- Título antigo;
- Título novo;
- Data da alteração.

## 🧪 Testes e resultados

### 1. Cadastro de sessão

Comando utilizado para testar a Stored Procedure.

**Print do resultado:**

<img width="1131"  alt="image" src="https://github.com/user-attachments/assets/0c98ce15-da35-45c7-8a50-4321db48ce6f" />


![Resultado do cadastro de sessão](prints/cadastro-sessao.png)

### 2. Consulta das sessões

Resultado da consulta das sessões cadastradas.

**Print do resultado:**

<img width="1037" height="266" alt="image" src="https://github.com/user-attachments/assets/2ba7cf99-d917-4615-b593-e7e8188f4020" />


![Consulta das sessões](prints/consulta-sessoes.png)

### 3. Alteração do título de um filme

Comando utilizado para testar a Trigger.

**Print do resultado:**



![Alteração do filme](prints/alteracao-filme.png)

### 4. Histórico de alterações

Resultado da consulta da tabela `historico_filmes`, demonstrando o registro automático da alteração.

**Print do resultado:**

<img width="1114" height="262" alt="image" src="https://github.com/user-attachments/assets/3378b677-d454-4857-8cc0-7d791a45c096" />


![Histórico de alterações](prints/historico-filmes.png)

## ▶️ Como executar o projeto

1. Abra o MySQL Workbench.
2. Execute o arquivo `01_banco_cinema.sql`.
3. Execute o arquivo `02_dados.sql`.
4. Execute o arquivo `03_procedure.sql`.
5. Execute o arquivo `04_trigger.sql`.
6. Execute o arquivo `05_testes.sql`.
7. Verifique os resultados das consultas.

## 🎯 Objetivo do projeto

O objetivo é aplicar os conhecimentos de banco de dados relacionais, SQL, Stored Procedures e Triggers, utilizando automações para facilitar o gerenciamento das informações de um cinema.

## 👨‍💻 Autores

- Miguel Holanda
- Felipe Lisboa
- Alexandre Sartori
- Lucas Vieira
