# Construindo Primeiro Projeto Lógico de Banco de Dados

Projeto desenvolvido para o desafio da **Formação SQL Database Specialist** (DIO), aplicando o mapeamento lógico, com foco em integridade referencial, restrições (`PK`, `FK`, `UNIQUE`, `CHECK`), persistência de dados de teste e consultas SQL analíticas em **MySQL**.

## 1. Contexto e Refinamentos do Modelo Lógico

O esquema modela as operações centrais de um e-commerce com os seguintes refinamentos:

- **Cliente PF e PJ (Especialização Disjunta):** a tabela base `clientes` centraliza os dados comuns e possui `tipo_cliente` (`'PF'` ou `'PJ'`), enquanto `clientes_pf` (`cpf` único) e `clientes_pj` (`cnpj` único) especializam cada tipo com chave primária referenciando `clientes(id_cliente)`.
- **Múltiplas Formas de Pagamento:** a tabela `formas_pagamento` referencia `pedidos(id_pedido)` e registra o `metodo_pagamento` e `valor_pago`, permitindo que um pedido seja quitado com uma ou mais formas de pagamento.
- **Entrega e Rastreamento:** a tabela `entrega` associa-se ao pedido (`id_pedido` único) com `status_entrega` (`'Pendente'`, `'Em Separação'`, `'Em Trânsito'`, `'Entregue'`) e `codigo_rastreamento` único.
- **Catálogo, Estoque, Fornecedores e Vendedores:** separa `fornecedores`, `vendedores` parceiros, `produtos`, `estoque` (`id_produto` + `id_fornecedor`), `produtos_vendedor` e `itens_pedido` para viabilizar cálculos reais de valores e quantidades.

## 2. Diagrama Lógico (Mermaid)

```mermaid
erDiagram
    CLIENTES ||--o| CLIENTES_PF : especializa_pf
    CLIENTES ||--o| CLIENTES_PJ : especializa_pj
    CLIENTES ||--o{ PEDIDOS : realiza
    PEDIDOS ||--|{ ITENS_PEDIDO : contem
    PRODUTOS ||--o{ ITENS_PEDIDO : compoe
    PEDIDOS ||--o{ FORMAS_PAGAMENTO : possui
    PEDIDOS ||--o| ENTREGA : gera
    PRODUTOS ||--o{ ESTOQUE : armazena
    FORNECEDORES ||--o{ ESTOQUE : supre
    VENDEDORES ||--o{ PRODUTOS_VENDEDOR : anuncia
    PRODUTOS ||--o{ PRODUTOS_VENDEDOR : vendido_por

    CLIENTES {
        int id_cliente PK
        enum tipo_cliente
        string nome
        string email
        string telefone
        string endereco
    }
    CLIENTES_PF {
        int id_cliente PK,FK
        string cpf
    }
    CLIENTES_PJ {
        int id_cliente PK,FK
        string cnpj
    }
    FORNECEDORES {
        int id_fornecedor PK
        string razao_social
        string cnpj
        string contato
    }
    VENDEDORES {
        int id_vendedor PK
        string nome_fantasia
        string cnpj
        string localidade
    }
    PRODUTOS {
        int id_produto PK
        string nome_produto
        enum categoria
        string descricao
        decimal preco
    }
    ESTOQUE {
        int id_estoque PK
        int id_produto FK
        int id_fornecedor FK
        int quantidade
    }
    PEDIDOS {
        int id_pedido PK
        int id_cliente FK
        datetime data_pedido
        enum status_pedido
        decimal desconto
        decimal valor_frete
    }
    ITENS_PEDIDO {
        int id_pedido PK,FK
        int id_produto PK,FK
        int quantidade
        decimal preco_unitario
    }
    FORMAS_PAGAMENTO {
        int id_pagamento PK
        int id_pedido FK
        enum metodo_pagamento
        decimal valor_pago
    }
    ENTREGA {
        int id_entrega PK
        int id_pedido FK
        enum status_entrega
        string codigo_rastreamento
        datetime data_atualizacao
    }
```
	

3.Perguntas Respondidas em queries.sql
Produtos por categoria e preço (SELECT, WHERE, ORDER BY): lista produtos de Eletrônicos e Informática com preço a partir de R$ 1.500,00 em ordem decrescente.

Valor líquido por pedido (Atributo derivado + JOIN): calcula subtotal_itens - desconto + valor_frete e exibe a identificação do cliente.

Pedidos por cliente (JOIN, GROUP BY, HAVING): conta os pedidos de cada cliente filtrando grupos com HAVING COUNT(p.id_pedido) >= 1.

Vendedor que também é fornecedor (INNER JOIN por CNPJ): cruza fornecedores e vendedores pelo cnpj para identificar parceiros em ambos os papéis.

Produtos, fornecedores, estoque e valor total em estoque (Atributo derivado + JOIN): exibe quantidades e quantidade * preco.

Relação de fornecedores e produtos (JOIN): lista os produtos vinculados a cada fornecedor no estoque.

Pagamentos e entregas acima de R$ 2.000,00 (JOIN, GROUP BY, HAVING): consolida métodos de pagamento, total pago, status de entrega e código de rastreio.

---
4. Estrutura do Repositório
Plaintext
projeto-logico-ecommerce/
├── schema.sql        # Criação do banco, tabelas e constraints (MySQL)
├── insert.sql        # Carga de dados de teste
├── queries.sql       # Consultas SQL com as cláusulas exigidas
└── README.md         # Documentação e diagrama lógico

---

6. Como Executar (MySQL)
Salve todos os arquivos em UTF-8 e, no terminal dentro da pasta do projeto, execute:

Bash
`mysql -u root -p < schema.sql`
`mysql -u root -p < insert.sql`
`mysql -u root -p < queries.sql`

---

## 🤝 Conecte-se Comigo

<p align="center">
  <img src="https://github.com/HigorCamposGit.png" width="100px" style="border-radius: 50%;" alt="Foto de Higor de Campos" /><br />
  <b>Projeto atualizado por:</b> <a href="https://github.com/HigorCamposGit">Higor de Campos</a>
</p>

---
