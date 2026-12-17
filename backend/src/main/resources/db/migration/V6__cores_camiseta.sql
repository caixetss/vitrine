-- As cores à venda passam a ser as que aparecem na foto do produto.
UPDATE produto_variacao v
SET nome_cor = nova.nome,
    cor_hex = nova.hex,
    codigo_estoque = regexp_replace(v.codigo_estoque, '[^-]+$', nova.sigla)
FROM produto p,
     (VALUES ('Branco', 'Amarelo', '#FACC15', 'AMR'),
             ('Preto', 'Vermelho', '#B91C1C', 'VRM')) AS nova (cor_antiga, nome, hex, sigla)
WHERE p.id = v.id_produto
  AND p.slug = 'camiseta-basica-algodao-pima-unissex'
  AND v.nome_cor = nova.cor_antiga;
