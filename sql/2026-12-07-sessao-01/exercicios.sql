-- ============================================================
-- Sessão 01 de SQL — 07/12/2026
-- Temas: SELECT/FROM, WHERE, ORDER BY (ASC/DESC),
--        COUNT com GROUP BY, leitura de queries
--
-- Banco de treino: entregas de logística (o domínio que eu
-- conheço do trabalho). Estrutura mínima das tabelas:
--
--   transportadoras (id, nome, uf)
--   clientes        (id, nome, cidade, uf)
--   entregas        (id, cliente_id, transportadora_id,
--                    status, valor_frete, data_entrega)
--   status possíveis: 'entregue', 'em_transito', 'atrasada'
-- ============================================================


-- ------------------------------------------------------------
-- 1) SELECT / FROM — escolher colunas de uma tabela
-- ------------------------------------------------------------

-- Todas as colunas de entregas (para conhecer a tabela)
SELECT *
FROM entregas;

-- Só as colunas que interessam
SELECT id, status, valor_frete
FROM entregas;


-- ------------------------------------------------------------
-- 2) WHERE — filtrar linhas
--    Erro que eu cometia: confundir tabela, coluna e valor.
--    'atrasada' é um VALOR (vai entre aspas);
--    status é a COLUNA (sem aspas);
--    entregas é a TABELA (vai no FROM).
-- ------------------------------------------------------------

-- Entregas atrasadas
SELECT id, cliente_id, valor_frete
FROM entregas
WHERE status = 'atrasada';

-- Entregas com frete acima de R$ 300
SELECT id, status, valor_frete
FROM entregas
WHERE valor_frete > 300;

-- Dois filtros juntos: atrasadas E frete alto
SELECT id, valor_frete
FROM entregas
WHERE status = 'atrasada'
  AND valor_frete > 300;


-- ------------------------------------------------------------
-- 3) ORDER BY — ordenar o resultado
--    ASC  = crescente  (menor -> maior)  [é o padrão]
--    DESC = decrescente (maior -> menor)
--    Erro que eu cometia: trocar os dois.
-- ------------------------------------------------------------

-- Fretes do maior para o menor
SELECT id, status, valor_frete
FROM entregas
ORDER BY valor_frete DESC;

-- Fretes do menor para o maior (ASC explícito)
SELECT id, status, valor_frete
FROM entregas
ORDER BY valor_frete ASC;

-- Atrasadas primeiro pelo frete mais caro
SELECT id, valor_frete
FROM entregas
WHERE status = 'atrasada'
ORDER BY valor_frete DESC;


-- ------------------------------------------------------------
-- 4) COUNT + GROUP BY — contar por grupo
--    Regra que aprendi: com GROUP BY, só posso selecionar
--    a coluna do agrupamento e funções de agregação
--    (COUNT, SUM, AVG...). Coluna "solta" no SELECT dá erro
--    ou resultado sem sentido — foi outro erro meu na sessão.
-- ------------------------------------------------------------

-- Quantas entregas em cada status?
SELECT status, COUNT(*) AS total
FROM entregas
GROUP BY status;

-- Quantas entregas por transportadora?
SELECT transportadora_id, COUNT(*) AS total
FROM entregas
GROUP BY transportadora_id
ORDER BY total DESC;

-- Quantas entregas atrasadas por transportadora?
-- (WHERE filtra ANTES de agrupar)
SELECT transportadora_id, COUNT(*) AS atrasadas
FROM entregas
WHERE status = 'atrasada'
GROUP BY transportadora_id
ORDER BY atrasadas DESC;


-- ------------------------------------------------------------
-- 5) Leitura de query — o exercício inverso
--    Em vez de escrever, ler a query pronta e dizer em
--    português o que ela retorna. Foi o formato em que
--    mais acertei (4 de 4).
--
--    Exemplo: "lista id e frete das entregas em trânsito
--    com frete acima de 200, da mais cara para a mais barata"
-- ------------------------------------------------------------

SELECT id, valor_frete
FROM entregas
WHERE status = 'em_transito'
  AND valor_frete > 200
ORDER BY valor_frete DESC;
