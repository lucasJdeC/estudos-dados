# Sessão 02 de SQL — 22/12/2026

Segunda sessão guiada, no mesmo formato: explicação com exemplo real, leitura de query pronta e depois escrita, com dica quando eu erro em vez de resposta pronta. Pedi duas mudanças de formato nesta sessão: explicar cada conceito com exemplo antes das perguntas e trazer os dados das tabelas junto em toda pergunta, para não precisar voltar nas mensagens anteriores.

Banco de treino: o mesmo domínio de logística da sessão 01, num exemplo pequeno (3 transportadoras, 6 entregas) para dar para conferir cada resultado na mão.

## O que foi estudado

- `AVG` — média de uma coluna; com `WHERE`, o filtro roda antes da média
- `JOIN ... ON` — colar duas tabelas pela chave (`entregas.transportadora_id = transportadoras.id`) para mostrar nome em vez de id
- Apelidos de tabela (`entregas e`, `transportadoras t`) — encurtam o nome e dizem de qual tabela cada coluna vem; necessários quando as duas tabelas têm coluna com o mesmo nome (`id`)
- `HAVING` — filtro depois do `GROUP BY`; o `WHERE` filtra linhas antes de agrupar, o `HAVING` filtra os grupos prontos

Exercícios em [exercicios.sql](exercicios.sql). Leitura: 3 de 3.

## Erros que cometi (e a correção)

1. **Query de escrita sem a média e sem o nome.** Na primeira tentativa juntei `GROUP BY` + `HAVING` certo, mas selecionei `COUNT(*)` no lugar da média e esqueci que o nome não está na tabela `entregas` — sem `JOIN`, nome não aparece. Também escrevi `GRUPO BY`: SQL só entende inglês, é `GROUP BY`.
2. **`ON` comparando a coluna com ela mesma.** Escrevi `ON transportadora_id = transportadora_id`, que é sempre verdade e não cola nada. Correção: a regra do `ON` liga as duas tabelas — `e.transportadora_id = t.id`. Na mesma tentativa, escrevi o nome da tabela no singular (`transportadora`); nome de tabela tem que ser exato.
3. **Selecionar id agrupando por outra coisa.** Para selecionar `t.nome`, o `GROUP BY` precisa ser por `t.nome` — mesma regra da sessão 01: no `SELECT` só entra a coluna agrupada e agregações.

## O que funcionou

A leitura continua sendo meu ponto forte (3 de 3). Na escrita, a estrutura geral (`SELECT` → `FROM`/`JOIN` → `GROUP BY` → `HAVING`) eu montei sozinho; os erros foram de detalhe — qual função vai no `SELECT`, como escrever o `ON`, nome exato da tabela. Na terceira tentativa a query saiu completa e correta.

## Dúvidas e pendências para as próximas sessões

- Subquery — consulta dentro de consulta
- `UPDATE` — alterar dados, e o cuidado de sempre usar `WHERE`
- `SUM`, `MIN`, `MAX` combinados com `GROUP BY` e `JOIN`
- `LEFT JOIN` — o que acontece com transportadora sem nenhuma entrega no `JOIN` comum (ela some do resultado)
