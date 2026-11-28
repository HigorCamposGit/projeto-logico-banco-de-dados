USE ecommerce;

-- 1. Recuperação simples + filtro WHERE + ordenação ORDER BY:
-- Pergunta: Quais produtos da categoria Eletrônicos ou Informática custam a partir de R$ 1.500,00, ordenados do maior para o menor preço?
SELECT
    id_produto,
    nome_produto,
    categoria,
    preco
FROM produtos
WHERE categoria IN ('Eletrônicos', 'Informática')
  AND preco >= 1500.00
ORDER BY preco DESC;

-- 2. Atributo derivado + JOIN + filtro WHERE:
-- Pergunta: Qual o valor líquido de cada pedido (subtotal dos itens - desconto + frete) e o resumo do cliente?
SELECT
    p.id_pedido,
    CONCAT(c.nome, ' (', c.tipo_cliente, ')') AS cliente_identificado,
    SUM(ip.quantidade * ip.preco_unitario) AS subtotal_itens,
    p.desconto,
    p.valor_frete,
    ROUND((SUM(ip.quantidade * ip.preco_unitario) - p.desconto + p.valor_frete), 2) AS valor_liquido_pedido
FROM pedidos p
JOIN clientes c ON c.id_cliente = p.id_cliente
JOIN itens_pedido ip ON ip.id_pedido = p.id_pedido
GROUP BY p.id_pedido, c.nome, c.tipo_cliente, p.desconto, p.valor_frete
ORDER BY valor_liquido_pedido DESC;

-- 3. Quantos pedidos foram feitos por cada cliente? (JOIN + GROUP BY + HAVING)
-- Pergunta: Quais clientes já realizaram pelo menos 1 pedido e qual a quantidade total de pedidos de cada um?
SELECT
    c.id_cliente,
    c.nome,
    c.tipo_cliente,
    COUNT(p.id_pedido) AS total_pedidos
FROM clientes c
LEFT JOIN pedidos p ON p.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome, c.tipo_cliente
HAVING COUNT(p.id_pedido) >= 1
ORDER BY total_pedidos DESC, c.nome ASC;

-- 4. Algum vendedor também é fornecedor?
-- Pergunta: Existem parceiros cadastrados simultaneamente como fornecedor e vendedor (comparando pelo CNPJ)?
SELECT
    f.cnpj,
    f.razao_social AS nome_fornecedor,
    v.nome_fantasia AS nome_vendedor,
    v.localidade
FROM fornecedores f
INNER JOIN vendedores v ON f.cnpj = v.cnpj;

-- 5. Relação de produtos, fornecedores e estoques + atributo derivado:
-- Pergunta: Qual a relação de produtos, fornecedores, quantidade em estoque e valor total parado em estoque?
SELECT
    p.nome_produto,
    f.razao_social AS fornecedor,
    e.quantidade AS quantidade_estoque,
    p.preco AS preco_unitario,
    (e.quantidade * p.preco) AS valor_total_estoque
FROM estoque e
JOIN produtos p ON p.id_produto = e.id_produto
JOIN fornecedores f ON f.id_fornecedor = e.id_fornecedor
ORDER BY valor_total_estoque DESC;

-- 6. Relação de nomes dos fornecedores e nomes dos produtos:
-- Pergunta: Quais produtos cada fornecedor supre?
SELECT
    f.razao_social AS fornecedor,
    p.nome_produto AS produto
FROM fornecedores f
JOIN estoque e ON e.id_fornecedor = f.id_fornecedor
JOIN produtos p ON p.id_produto = e.id_produto
ORDER BY f.razao_social, p.nome_produto;

-- 7. Múltiplas formas de pagamento e status de entrega por pedido (JOIN + HAVING):
-- Pergunta: Quais pedidos tiveram pagamento somado acima de R$ 2.000,00 e qual o status/rastreio da entrega?
SELECT
    p.id_pedido,
    c.nome AS cliente,
    e.status_entrega,
    e.codigo_rastreamento,
    COUNT(fp.id_pagamento) AS qtd_formas_pagamento,
    GROUP_CONCAT(fp.metodo_pagamento SEPARATOR ' + ') AS metodos_utilizados,
    SUM(fp.valor_pago) AS total_pago
FROM pedidos p
JOIN clientes c ON c.id_cliente = p.id_cliente
JOIN formas_pagamento fp ON fp.id_pedido = p.id_pedido
LEFT JOIN entrega e ON e.id_pedido = p.id_pedido
GROUP BY p.id_pedido, c.nome, e.status_entrega, e.codigo_rastreamento
HAVING SUM(fp.valor_pago) > 2000.00
ORDER BY total_pago DESC;