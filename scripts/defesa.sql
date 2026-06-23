SELECT
COUNT(*) AS total_luanda
FROM PRODUTO;

-- -----

SELECT
COUNT(*) AS total_benguela FROM PRODUTO;

SELECT
COUNT(*) AS total_huambo
FROM PRODUTO;

-- -----------------------

DELIMITER $$
CREATE PROCEDURE Inserir50ProdutosLoop()
BEGIN
  DECLARE i INT DEFAULT 1;
  DECLARE v_desc VARCHAR(150);
  DECLARE v_cat VARCHAR(50);
  DECLARE v_preco DECIMAL(10,2);

  WHILE i <= 50 DO
    -- Alternar as categorias a cada iteração
    SET v_cat = ELT((i MOD 3) + 1, 'Alimentação', 'Bebidas', 'Higiene/Limpeza');

    -- Gerar nomes de produtos angolanos consoante a categoria
    IF v_cat = 'Alimentação' THEN
       SET v_desc = CONCAT(ELT((i MOD 6) + 1, 'Fuba de Bombó', 'Fuba de Milho', 'Feijão Macunde', 'Óleo de Palma', 'Arroz Agulha', 'Peixe Seco Cacusso'), ' - Lote ', i);
       SET v_preco = 500.00 + (i * 30);
    ELSEIF v_cat = 'Bebidas' THEN
       SET v_desc = CONCAT(ELT((i MOD 4) + 1, 'Cerveja Cuca', 'Sumo de Múcua', 'Gasosa Blue', 'Água Mineral Chela'), ' - Lote ', i);
       SET v_preco = 250.00 + (i * 15);
    ELSE
       SET v_desc = CONCAT(ELT((i MOD 3) + 1, 'Sabão Azul em Barra', 'Lixívia Neoblanc', 'Detergente Omo'), ' - Lote ', i);
       SET v_preco = 400.00 + (i * 20);
    END IF;

    -- Inserir o produto individualmente
    INSERT INTO PRODUTO (descricao, categoria, preco, activo)
    VALUES (v_desc, v_cat, v_preco, 1);

    SET i = i + 1;
  END WHILE;
END$$

DELIMITER ;

