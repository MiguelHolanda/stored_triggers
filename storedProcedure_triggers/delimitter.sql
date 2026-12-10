USE cinemastored;

DELIMITER //

CREATE PROCEDURE cadastrar_sessao(
    IN p_filme_id INT,
    IN p_sala_id INT,
    IN p_data_hora DATETIME,
    IN p_preco DECIMAL(8,2)
)
BEGIN
    INSERT INTO sessoes (
        filme_id,
        sala_id,
        data_hora,
        preco
    )
    VALUES (
        p_filme_id,
        p_sala_id,
        p_data_hora,
        p_preco
    );
END //

DELIMITER ;