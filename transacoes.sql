-- Desabilita o autocommit
SET autocommit = 0;

-- =========================
-- CODE 1 - Transação simples
-- =========================
START TRANSACTION;

UPDATE produtos
SET estoque = estoque - 1
WHERE id_produto = 1;

INSERT INTO pedidos (id_cliente, data_pedido, status)
VALUES (1, NOW(), 'CONFIRMADO');

COMMIT;

-- =========================
-- CODE 2 - Transação com ROLLBACK
-- =========================
START TRANSACTION;

UPDATE produtos
SET estoque = estoque - 1000
WHERE id_produto = 1;

-- Erro proposital / cancelamento
ROLLBACK;
