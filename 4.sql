SELECT 
    clientes.nome_cliente, 
    COUNT(pedidos.id_pedido) AS pedidos_qualificados
FROM clientes
INNER JOIN pedidos ON clientes.id_cliente = pedidos.id_cliente
WHERE pedidos.data_pedido >= '2023-12-01'
  AND pedidos.data_pedido < '2024-01-01'
  AND pedidos.total > 100
GROUP BY clientes.id_cliente, clientes.nome_cliente
HAVING COUNT(pedidos.id_pedido) >= 2
ORDER BY pedidos_qualificados DESC, clientes.nome_cliente ASC;