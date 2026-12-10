USE cinemastored;

DELIMITER //

CREATE TRIGGER historico_filme
AFTER UPDATE ON filmes
FOR EACH ROW
BEGIN
    IF OLD.titulo <> NEW.titulo THEN

        INSERT INTO historico_filmes (
            filme_id,
            titulo_antigo,
            titulo_novo
        )
        VALUES (
            OLD.id,
            OLD.titulo,
            NEW.titulo
        );

    END IF;
END //

DELIMITER ;