# Sessão 01 de SQL — 07/12/2026

Primeira sessão guiada. Contexto honesto: eu já tinha visto SQL antes, mas fazia mais de um ano que não mexia, e o máximo que eu fazia era ajustar consulta pronta com ajuda de IA. Sozinho, eu não sabia nem por onde começar. A sessão foi no formato "aprender fazendo": exercício, tentativa minha, dica quando eu errava (sem resposta pronta).

Banco de treino: entregas de logística (transportadoras, clientes, entregas) — domínio que eu conheço do trabalho, para a dificuldade ficar no SQL e não no assunto.

## O que foi estudado

- `SELECT` / `FROM` — escolher colunas e tabela
- `WHERE` — filtrar linhas, inclusive dois filtros com `AND`
- `ORDER BY` — `ASC` (crescente, é o padrão) e `DESC` (decrescente)
- `COUNT(*)` com `GROUP BY` — contar por grupo, com `WHERE` filtrando antes de agrupar
- Leitura de queries prontas e identificação de erros em queries erradas

Exercícios em [exercicios.sql](exercicios.sql).

## Erros que cometi (e a correção)

1. **Confundir tabela, coluna e valor.** Eu misturava o que ia no `FROM`, o que era nome de coluna e o que era valor. Correção que fixou: tabela vai no `FROM`; coluna vai sem aspas; valor de texto vai entre aspas (`status = 'atrasada'`).
2. **Trocar `ASC` e `DESC`.** Eu invertia a direção da ordenação. Correção: `ASC` = sobe (menor → maior), `DESC` = desce (maior → menor); sem escrever nada, o padrão é `ASC`.
3. **Coluna solta com `GROUP BY`.** Tentei selecionar colunas fora do agrupamento junto com `COUNT`. Correção: com `GROUP BY`, o `SELECT` só aceita a coluna agrupada e funções de agregação — o resto não tem um valor único por grupo.

## O que funcionou

A dinâmica invertida — ler uma query pronta e explicar em português o que ela retorna — foi onde eu mais acertei: 4 de 4. Ler antes de escrever me ajudou a montar o modelo mental da ordem das cláusulas (`FROM` → `WHERE` → `GROUP BY` → `SELECT` → `ORDER BY`).

## Dúvidas e pendências para as próximas sessões

- `AVG` e outras agregações (`SUM`, `MIN`, `MAX`) combinadas com `GROUP BY`
- `JOIN` — juntar entregas com clientes e transportadoras para mostrar nomes em vez de ids
- `HAVING` — filtrar depois de agrupar (diferença prática para o `WHERE`)
- Subquery — consulta dentro de consulta
- `UPDATE` — alterar dados, e o cuidado de sempre usar `WHERE`

Saí da sessão ainda sem confiança para escrever sozinho, mas sabendo o caminho: é praticar sessão a sessão, registrando erro e correção aqui.
