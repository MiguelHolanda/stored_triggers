USE cinemastored;

-- Testar procedure
CALL cadastrar_sessao(
    1,
    1,
    '2027-01-15 19:30:00',
    25.00
);

-- Consultar sessoes
SELECT * FROM sessoes;

-- Testar trigger
UPDATE filmes
SET titulo = 'Interestelar Especial'
WHERE id = 1;

-- Consultar historico
SELECT * FROM historico_filmes;