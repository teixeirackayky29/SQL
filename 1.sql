SELECT 
    pedidos.id_pedido, 
    pedidos.id_produto, 
    pedidos.quantidade, 
    FORMAT('%.2f', pedidos.total) AS total
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
WHERE produtos.preco > 25
ORDER BY pedidos.id_produto ASC, pedidos.id_pedido ASC;