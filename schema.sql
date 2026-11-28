-- Criação do banco de dados
DROP DATABASE IF EXISTS ecommerce;
CREATE DATABASE ecommerce
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE ecommerce;

-- Tabela base de clientes (especialização disjunta PF / PJ)
CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    tipo_cliente ENUM('PF', 'PJ') NOT NULL,
    nome VARCHAR(120) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    endereco VARCHAR(255)
);

-- Especialização Pessoa Física
CREATE TABLE clientes_pf (
    id_cliente INT PRIMARY KEY,
    cpf CHAR(11) NOT NULL UNIQUE,
    CONSTRAINT fk_pf_cliente
        FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
        ON DELETE CASCADE
);

-- Especialização Pessoa Jurídica
CREATE TABLE clientes_pj (
    id_cliente INT PRIMARY KEY,
    cnpj CHAR(14) NOT NULL UNIQUE,
    CONSTRAINT fk_pj_cliente
        FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
        ON DELETE CASCADE
);

-- Fornecedores
CREATE TABLE fornecedores (
    id_fornecedor INT AUTO_INCREMENT PRIMARY KEY,
    razao_social VARCHAR(120) NOT NULL,
    cnpj CHAR(14) NOT NULL UNIQUE,
    contato VARCHAR(100)
);

-- Terceiros / Vendedores parceiros
CREATE TABLE vendedores (
    id_vendedor INT AUTO_INCREMENT PRIMARY KEY,
    nome_fantasia VARCHAR(120) NOT NULL,
    cnpj CHAR(14) NOT NULL UNIQUE,
    localidade VARCHAR(120)
);

-- Produtos
CREATE TABLE produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR(120) NOT NULL,
    categoria ENUM('Eletrônicos', 'Informática', 'Acessórios', 'Casa') NOT NULL,
    descricao VARCHAR(255),
    preco DECIMAL(10, 2) NOT NULL CHECK (preco > 0)
);

-- Estoque por produto e fornecedor
CREATE TABLE estoque (
    id_estoque INT AUTO_INCREMENT PRIMARY KEY,
    id_produto INT NOT NULL,
    id_fornecedor INT NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade >= 0),
    CONSTRAINT fk_estoque_produto
        FOREIGN KEY (id_produto) REFERENCES produtos(id_produto),
    CONSTRAINT fk_estoque_fornecedor
        FOREIGN KEY (id_fornecedor) REFERENCES fornecedores(id_fornecedor),
    CONSTRAINT uq_produto_fornecedor UNIQUE (id_produto, id_fornecedor)
);

-- Relação de produtos vendidos por terceiros/vendedores
CREATE TABLE produtos_vendedor (
    id_vendedor INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade_disponivel INT NOT NULL CHECK (quantidade_disponivel >= 0),
    PRIMARY KEY (id_vendedor, id_produto),
    CONSTRAINT fk_pv_vendedor
        FOREIGN KEY (id_vendedor) REFERENCES vendedores(id_vendedor),
    CONSTRAINT fk_pv_produto
        FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);

-- Pedidos
CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    data_pedido DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status_pedido ENUM('Aguardando Pagamento', 'Confirmado', 'Em Preparação', 'Enviado', 'Entregue', 'Cancelado')
        NOT NULL DEFAULT 'Confirmado',
    desconto DECIMAL(10, 2) NOT NULL DEFAULT 0.00 CHECK (desconto >= 0),
    valor_frete DECIMAL(10, 2) NOT NULL DEFAULT 0.00 CHECK (valor_frete >= 0),
    CONSTRAINT fk_pedidos_cliente
        FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

-- Itens de cada pedido
CREATE TABLE itens_pedido (
    id_pedido INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    preco_unitario DECIMAL(10, 2) NOT NULL CHECK (preco_unitario > 0),
    PRIMARY KEY (id_pedido, id_produto),
    CONSTRAINT fk_ip_pedido
        FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido)
        ON DELETE CASCADE,
    CONSTRAINT fk_ip_produto
        FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);

-- Formas de pagamento (permite múltiplos pagamentos por pedido)
CREATE TABLE formas_pagamento (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL,
    metodo_pagamento ENUM('Cartão de Crédito', 'PIX', 'Boleto Bancário', 'Débito') NOT NULL,
    valor_pago DECIMAL(10, 2) NOT NULL CHECK (valor_pago > 0),
    CONSTRAINT fk_pagamento_pedido
        FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido)
        ON DELETE CASCADE
);

-- Entrega com status e código de rastreamento
CREATE TABLE entrega (
    id_entrega INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL UNIQUE,
    status_entrega ENUM('Pendente', 'Em Separação', 'Em Trânsito', 'Entregue') NOT NULL DEFAULT 'Pendente',
    codigo_rastreamento VARCHAR(40) UNIQUE,
    data_atualizacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_entrega_pedido
        FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido)
        ON DELETE CASCADE
);