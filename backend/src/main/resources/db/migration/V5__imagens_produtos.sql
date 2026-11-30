DELETE FROM produto_imagem WHERE url LIKE 'https://placehold.co/%';

INSERT INTO produto_imagem (id_produto, url, texto_alternativo, posicao_galeria)
SELECT p.id, '/produtos/' || p.slug || '.jpg', p.nome, 0
FROM produto p
WHERE NOT EXISTS (SELECT 1 FROM produto_imagem i WHERE i.id_produto = p.id);
