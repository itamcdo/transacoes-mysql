DELIMITER $$

CREATE PROCEDURE realizar_pedido (
    IN p_id_produto INT,
    IN p_quantidade INT
)
BEGIN
    DECLARE erro INT DEFAULT 0;

    -- Tratamento de erro
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    SET erro = 1;

    START TRANSACTION;

    -- Atualiza estoque
    UPDATE produtos
    SET estoque = estoque - p_quantidade
    WHERE id_produto = p_id_produto;

    -- Ponto de salvamento
    SAVEPOINT antes_pedido;

    -- Insere pedido
    INSERT INTO pedidos (id_cliente, data_pedido, status)
    VALUES (1, NOW(), 'CONFIRMADO');

    -- Verificação de erro
    IF erro = 1 THEN
        ROLLBACK TO SAVEPOINT antes_pedido;
        ROLLBACK;
    ELSE
        COMMIT;
    END IF;

END$$

DELIMITER ;
