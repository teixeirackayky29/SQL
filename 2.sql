SELECT 
    clientes.nome_cliente, 
    SUM(pedidos.quantidade) AS quantidade_total
FROM clientes
INNER JOIN pedidos ON clientes.id_cliente = pedidos.id_cliente
GROUP BY clientes.id_cliente, clientes.nome_cliente
ORDER BY quantidade_total DESC;