SELECT
	produtos.nome_produto,
    SUM(pedidos.total) as total_vendas,
    CASE
    	WHEN SUM (pedidos.total) > 300 then 'Receita Alta'
        ELSE 'Receita Baixa'
    END AS classificacao_receita
 FROM produtos
INNER JOIN pedidos ON produtos.id_produto = pedidos.id_produto
GROUP BY produtos.id_produto, produtos.nome_produto
ORDER BY total_vendas DESC;