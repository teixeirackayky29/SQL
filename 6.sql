SELECT 
    LOWER(produtos.nome_produto) AS nome_produto_minusculo,
    SUM(pedidos.quantidade) AS quantidade_total
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
GROUP BY produtos.id_produto, LOWER(produtos.nome_produto)
ORDER BY nome_produto_minusculo ASC;