SELECT 
    pedidos.id_pedido,
    SUBSTR(clientes.nome_cliente, 1, 3) AS prefixo_cliente,
    produtos.nome_produto,
    pedidos.total AS valor_total
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
ORDER BY pedidos.id_pedido ASC;