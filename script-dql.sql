-- ============================================================
-- SCRIPT DQL - CERAMICA VIVA (INVESTIGACOES E RELATORIOS)
-- ============================================================

USE CeramicaDB;

-- INVESTIGACAO PARA OS AJUSTES (UPDATES)

SELECT idCliente, Nome, Email, Telefone, Ativo
FROM Cliente
WHERE idCliente IN (1, 2, 3);
-- Resultado encontrado:
-- João José Filipy	filipy.jo@email.com	(84) 9002-8922	1
-- Mario Souza	marisouza8@gmail.com	(84) 99102-8899	1
-- Karlo Vitor Da Silva	karlovivi@gmail.com.br	(84) 99103-1103	1

SELECT idPedido, idCliente, StatusPedido, ValorTotal, Observacao
FROM Pedido
WHERE idPedido IN (3, 4, 5);
-- Resultado encontrado:
-- 3	3	Em Preparacao	540.00	Encomenda corporativa com embalagem reforçada
-- 4	4	Concluido	84.00	Entregue e conferido na loja

SELECT idItemPedido, idPedido, idProduto, Quantidade, PrecoUnidade
FROM ItemPedido
WHERE idItemPedido IN (1, 2);
-- Resultado encontrado:
-- 1	1	1	2.00	46.00
-- 2	2	2	1.00	82.00

-- Relatorios regenciais e Analise cruzada

-- (INNER JOIN + ORDER BY)
-- Pergunta de negocio: Quais sao os detalhes das vendas realizadas (cliente, pedido,
-- data, produto, quantidade e subtotal), ordenados da data mais recente para a mais
-- antiga e do maior subtotal para o menor?

SELECT
    c.Nome AS Cliente,
    p.idPedido,
    p.DataPedido,
    p.StatusPedido,
    pr.Nome AS Produto,
    ip.Quantidade,
    ip.PrecoUnidade,
    (ip.Quantidade * ip.PrecoUnidade) AS SubtotalItem
FROM Cliente c
INNER JOIN Pedido p ON p.idCliente = c.idCliente
INNER JOIN ItemPedido ip ON ip.idPedido = p.idPedido
INNER JOIN Produto pr ON pr.idProduto = ip.idProduto
ORDER BY p.DataPedido DESC, SubtotalItem DESC;
-- Resultado tabular:
-- Miriam Fortaleza	4	2026-02-04 14:05:00	Concluido	Tigela Bowl Boho Verde Oliva	2.00	42.00	84.0000
-- Karlo Vitor Da Silva	3	2026-02-03 11:20:00	Em Preparacao	Prato Raso Orgânico Branco Neve	10.00	54.00	540.0000
-- Mario Souza	2	2026-02-02 15:48:00	Concluido	Vaso Solitário Fosco Areia	1.00	82.00	82.0000
-- João José Filipy	1	2026-02-02 10:11:00	Concluido	Caneca Artesanal Terracota 300ml	2.00	46.00	92.0000


-- 3.2 Relatorio de Ociosidade ou Pendencias (LEFT JOIN + WHERE ... IS NULL)
-- Pergunta de negocio: Quais produtos cadastrados no catalogo ainda nao possuem
-- nenhum registo de venda em ItemPedido, ordenados alfabeticamente pelo nome?
SELECT
    pr.idProduto,
    pr.Nome AS Produto,
    cat.Nome AS Categoria,
    pr.Estoque,
    pr.Preco
FROM Produto pr
INNER JOIN Categoria cat ON cat.idCategoria = pr.idCategoria
LEFT JOIN ItemPedido ip ON ip.idProduto = pr.idProduto
WHERE ip.idItemPedido IS NULL
ORDER BY pr.Nome ASC;
-- Resultado tabular:
-- 5	Conjunto Café da Manhã 6 Peças	Conjuntos Especiais	15	260.00


-- INNER JOIN + GROUP BY + Agregacoes
-- Pergunta de negocio: Qual o volume de itens vendidos, o faturamento total e o
-- ticket medio por item em cada categoria de produto, do maior faturamento para o menor?
SELECT
    cat.Nome AS Categoria,
    COUNT(ip.idItemPedido) AS TotalLinhasItem,
    SUM(ip.Quantidade * ip.PrecoUnidade) AS FaturamentoTotal,
    AVG(ip.Quantidade * ip.PrecoUnidade) AS MediaPorItem
FROM Categoria cat
INNER JOIN Produto pr ON pr.idCategoria = cat.idCategoria
INNER JOIN ItemPedido ip ON ip.idProduto = pr.idProduto
GROUP BY cat.idCategoria, cat.Nome
ORDER BY FaturamentoTotal DESC;
-- Resultado tabular:
-- Utensílios de Mesa	2	624.0000	312.00000000
-- Linha Cafeteria	1	92.0000	92.00000000
-- Decoração e Vasos	1	82.0000	82.00000000