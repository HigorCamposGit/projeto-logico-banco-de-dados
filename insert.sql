USE ecommerce;

-- Clientes (PF e PJ)
INSERT INTO clientes (tipo_cliente, nome, email, telefone, endereco) VALUES
('PF', 'João Silva', 'joao.silva@email.com', '(41) 99999-1111', 'Rua das Flores, 123 - Curitiba/PR'),
('PF', 'Mariana Costa', 'mariana.costa@email.com', '(41) 99999-2222', 'Av. República Argentina, 450 - Curitiba/PR'),
('PJ', 'Tech Solutions Ltda', 'compras@techsolutions.com.br', '(41) 3333-4444', 'Rua XV de Novembro, 780 - Curitiba/PR'),
('PF', 'Carlos Eduardo', 'carlos.edu@email.com', '(41) 99999-3333', 'Rua Mateus Leme, 90 - Curitiba/PR');

INSERT INTO clientes_pf (id_cliente, cpf) VALUES
(1, '12345678901'),
(2, '23456789012'),
(4, '34567890123');

INSERT INTO clientes_pj (id_cliente, cnpj) VALUES
(3, '11222333000181');

-- Fornecedores (note que o CNPJ 11222333000181 também aparece em vendedores)
INSERT INTO fornecedores (razao_social, cnpj, contato) VALUES
('Distribuidora Sul Eletrônicos', '11222333000181', 'vendas@suleletronicos.com.br'),
('Global Hardware Importadora', '22333444000192', 'atendimento@globalhw.com.br'),
('Acessórios Brasil SA', '33444555000103', 'comercial@acessoriosbr.com.br');

-- Terceiros / Vendedores
INSERT INTO vendedores (nome_fantasia, cnpj, localidade) VALUES
('Sul Parceiro Marketplace', '11222333000181', 'Curitiba - PR'),
('MegaTech Store', '44555666000114', 'São Paulo - SP');

-- Produtos
INSERT INTO produtos (nome_produto, categoria, descricao, preco) VALUES
('Smartphone Galaxy X', 'Eletrônicos', 'Smartphone 256GB 5G', 2200.00),
('Notebook Pro 15', 'Informática', 'Notebook 16GB RAM SSD 512GB', 4800.00),
('Tablet Tab 10', 'Eletrônicos', 'Tablet tela 10.5 polegadas', 1600.00),
('Mouse Sem Fio Ergo', 'Acessórios', 'Mouse ergonômico recarregável', 180.00);

-- Estoque
INSERT INTO estoque (id_produto, id_fornecedor, quantidade) VALUES
(1, 1, 80),
(2, 2, 35),
(3, 1, 50),
(4, 3, 150);

-- Produtos de vendedores parceiros
INSERT INTO produtos_vendedor (id_vendedor, id_produto, quantidade_disponivel) VALUES
(1, 1, 25),
(1, 4, 60),
(2, 2, 15);

-- Pedidos
INSERT INTO pedidos (id_cliente, data_pedido, status_pedido, desconto, valor_frete) VALUES
(1, '2026-11-10 14:30:00', 'Entregue', 100.00, 30.00),
(1, '2026-11-18 09:15:00', 'Em Trânsito', 0.00, 25.00),
(3, '2026-11-20 16:45:00', 'Confirmado', 300.00, 50.00),
(2, '2026-11-22 11:00:00', 'Em Preparação', 50.00, 20.00);

-- Itens dos pedidos
INSERT INTO itens_pedido (id_pedido, id_produto, quantidade, preco_unitario) VALUES
(1, 1, 1, 2200.00),
(1, 4, 1, 180.00),
(2, 3, 1, 1600.00),
(3, 2, 2, 4800.00),
(4, 1, 1, 2200.00);

-- Formas de pagamento (Pedido 1 usa pagamento dividido em 2 métodos)
INSERT INTO formas_pagamento (id_pedido, metodo_pagamento, valor_pago) VALUES
(1, 'Cartão de Crédito', 1500.00),
(1, 'PIX', 810.00),
(2, 'Boleto Bancário', 1625.00),
(3, 'Cartão de Crédito', 9350.00),
(4, 'PIX', 2170.00);

-- Entregas
INSERT INTO entrega (id_pedido, status_entrega, codigo_rastreamento, data_atualizacao) VALUES
(1, 'Entregue', 'BR2026EC001', '2026-11-15 17:20:00'),
(2, 'Em Trânsito', 'BR2026EC002', '2026-11-19 10:05:00'),
(3, 'Em Separação', 'BR2026EC003', '2026-11-21 08:40:00'),
(4, 'Pendente', 'BR2026EC004', '2026-11-22 11:10:00');