-- Fragmento de vendas da Luanda (lojas com provincia_id = 1)
CREATE OR REPLACE VIEW frag_venda_luanda AS
SELECT v.* FROM VENDA v
JOIN LOJA l ON v.loja_id = l.id
WHERE l.provincia_id = 1;
-- Fragmento de vendas de Benguela (provincia_id = 2)
CREATE OR REPLACE VIEW frag_venda_benguela AS
SELECT v.* FROM VENDA v
JOIN LOJA l ON v.loja_id = l.id
WHERE l.provincia_id = 2;
-- Fragmento de vendas de Huambo (provincia_id = 3)
CREATE OR REPLACE VIEW frag_venda_huambo AS
SELECT v.* FROM VENDA v
JOIN LOJA l ON v.loja_id = l.id
WHERE l.provincia_id = 3;

-- ------------- Fragmentação vertical ---------------- --
CREATE OR REPLACE VIEW frag_produto_catalogo AS
SELECT id, descricao, categoria 
FROM PRODUTO;

CREATE OR REPLACE VIEW frag_produto_comercial AS
SELECT id, preco, activo 
FROM PRODUTO;

CREATE OR REPLACE VIEW frag_produto_reconstituicao AS
SELECT C.id, C.descricao, C.categoria, M.preco, M.activo
FROM frag_produto_catalogo C INNER JOIN frag_produto_comercial M ON C.id = M.id;