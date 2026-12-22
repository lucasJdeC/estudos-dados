-- Sessão 02 de SQL — 22/12/2026
-- Temas: AVG, JOIN e HAVING
-- Banco de treino (exemplo pequeno usado na sessão):
--   transportadoras(id, nome)
--     1 TransLog | 2 RotaSul | 3 ViaCargo
--   entregas(id, transportadora_id, valor_frete, status)
--     1, 1, 200, entregue   | 2, 1, 300, entregue | 3, 1, 250, atrasada
--     4, 2, 400, entregue   | 5, 2, 100, entregue | 6, 3, 500, em_transito

-- ============================================================
-- Leitura 1 — AVG com WHERE
-- O WHERE filtra antes; a média é só das entregues:
-- (200 + 300 + 400 + 100) / 4 = 250
-- ============================================================
SELECT AVG(valor_frete) AS frete_medio
FROM entregas
WHERE status = 'entregue';

-- ============================================================
-- Leitura 2 — JOIN
-- Traz o nome da transportadora (que está na outra tabela)
-- para a entrega atrasada. Resultado: TransLog, 250
-- ============================================================
SELECT t.nome, e.valor_frete
FROM entregas e
JOIN transportadoras t ON e.transportadora_id = t.id
WHERE e.status = 'atrasada';

-- ============================================================
-- Leitura 3 — HAVING
-- Transportadoras com mais de 2 entregas.
-- Resultado: transportadora_id 1, qtd 3
-- ============================================================
SELECT transportadora_id, COUNT(*) AS qtd
FROM entregas
GROUP BY transportadora_id
HAVING COUNT(*) > 2;

-- ============================================================
-- Escrita — nome + frete médio por transportadora,
-- só das que têm mais de 1 entrega
-- Resultado: TransLog 250 | RotaSul 250
-- (ViaCargo tem 1 entrega só, o HAVING corta)
--
-- Minhas tentativas antes de acertar:
-- 1) SELECT transportadora_id COUNT (*) ... GRUPO BY ...
--    -> faltou vírgula, faltou a média, faltou o JOIN para o nome
-- 2) JOIN transportadora t ON transportadora_id = transportadora_id
--    -> tabela no plural (transportadoras) e o ON comparava a
--       coluna com ela mesma; o certo é e.transportadora_id = t.id
-- ============================================================
SELECT t.nome, AVG(e.valor_frete) AS frete_medio
FROM entregas e
JOIN transportadoras t ON e.transportadora_id = t.id
GROUP BY t.nome
HAVING COUNT(*) > 1;
