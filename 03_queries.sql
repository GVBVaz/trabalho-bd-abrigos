-- =============================================================================
-- TRABALHO FINAL DE BANCO DE DADOS - 2026.2
-- Arquivo 3 de 3: Consultas SQL
--
-- EXIGENCIA DO ENUNCIADO (total = 18 consultas):
--   * 10 consultas com operadores basicos, cada uma com JOIN de 2+ tabelas
--   *  3 consultas com LEFT JOIN ou RIGHT JOIN
--   *  5 consultas com agregacao (AVG, SUM, COUNT...) + GROUP BY / HAVING / ORDER BY
--
-- Para cada consulta: enunciado (comentario), comando SQL e, no relatorio,
-- o resultado retornado.
--
-- DISTRIBUICAO SUGERIDA (6 consultas por integrante = 18):
--   Gabriel     -> Q01, Q02, Q03, Q04 (basicas c/ join) + Q11 (LEFT JOIN) + Q14 (agregacao)
--   Leticia     -> Q05, Q06, Q07      (basicas c/ join) + Q12 (LEFT JOIN) + Q15, Q16 (agregacao)
--   Maria Paula -> Q08, Q09, Q10      (basicas c/ join) + Q13 (RIGHT JOIN) + Q17, Q18 (agregacao)
-- (Ajustar livremente entre o grupo; o importante e fechar 10 + 3 + 5.)
-- =============================================================================


-- #############################################################################
-- GRUPO A - 10 CONSULTAS BASICAS COM JUNCAO (JOIN de 2+ tabelas)
-- #############################################################################

-- -----------------------------------------------------------------------------
-- [GABRIEL] Q01 - Lista todas as doacoes com o nome do abrigo que as recebeu.
-- -----------------------------------------------------------------------------
SELECT d.ID_Doacao,
       d.Nome_Doador,
       d.Valor,
       d.Data_Doacao,
       a.Nome AS Abrigo
FROM Doacao_Financeira d
JOIN Abrigo a ON a.ID_Abrigo = d.ID_Abrigo
ORDER BY d.Data_Doacao;

-- -----------------------------------------------------------------------------
-- [GABRIEL] Q02 - Mostra quais voluntarios prestam servico em quais abrigos,
-- com a funcao do voluntario e a cidade do abrigo.
-- -----------------------------------------------------------------------------
SELECT v.Nome   AS Voluntario,
       v.Funcao,
       a.Nome   AS Abrigo,
       a.Cidade
FROM Presta_Servico ps
JOIN Voluntario v ON v.ID_Voluntario = ps.ID_Voluntario
JOIN Abrigo     a ON a.ID_Abrigo     = ps.ID_Abrigo
ORDER BY a.Nome, v.Nome;

-- -----------------------------------------------------------------------------
-- [GABRIEL] Q03 - Doacoes que foram destinadas a uma campanha de castracao,
-- mostrando a campanha e seus parceiros (junta 3 tabelas).
-- -----------------------------------------------------------------------------
SELECT d.Nome_Doador,
       d.Valor,
       a.Nome      AS Abrigo,
       c.ID_Campanha,
       c.Parceiros_Envolvidos
FROM Doacao_Financeira d
JOIN Abrigo a             ON a.ID_Abrigo   = d.ID_Abrigo
JOIN Campanha_Castracao c ON c.ID_Campanha = d.ID_Campanha
ORDER BY d.Valor DESC;

-- -----------------------------------------------------------------------------
-- [GABRIEL] Q04 - Doacoes acima de R$ 500,00 com o abrigo beneficiado,
-- em ordem decrescente de valor.
-- -----------------------------------------------------------------------------
SELECT d.Nome_Doador,
       d.Valor,
       a.Nome AS Abrigo,
       a.Cidade,
       a.UF
FROM Doacao_Financeira d
JOIN Abrigo a ON a.ID_Abrigo = d.ID_Abrigo
WHERE d.Valor > 500.00
ORDER BY d.Valor DESC;

-- -----------------------------------------------------------------------------
-- [LETICIA] Q05 - basica com JOIN (ex.: animais com o abrigo onde estao).
-- TODO (Leticia)
-- -----------------------------------------------------------------------------

-- -----------------------------------------------------------------------------
-- [LETICIA] Q06 - basica com JOIN (ex.: adocoes aprovadas com dados do adotante).
-- TODO (Leticia)
-- -----------------------------------------------------------------------------

-- -----------------------------------------------------------------------------
-- [LETICIA] Q07 - basica com JOIN (ex.: animais ja adotados + data da adocao).
-- TODO (Leticia)
-- -----------------------------------------------------------------------------

-- -----------------------------------------------------------------------------
-- [MARIA PAULA] Q08 - Lista todas as consultas realizadas, mostrando a data,
-- o diagnostico, a especie/raca do animal e o nome/CRMV do veterinario.
-- -----------------------------------------------------------------------------
SELECT c.ID_Consulta,
       c.Data_Consulta,
       a.Especie,
       a.Raca,
       c.Diagnostico,
       v.Nome AS Veterinario,
       v.CRMV
FROM Consulta c
JOIN Animal      a ON a.ID_Animal      = c.ID_Animal
JOIN Veterinario v ON v.ID_Veterinario = c.ID_Veterinario
ORDER BY c.Data_Consulta;

-- -----------------------------------------------------------------------------
-- [MARIA PAULA] Q09 - Lista as vacinas aplicadas em cada animal, indicando
-- quais ainda possuem reforco pendente.
-- -----------------------------------------------------------------------------
SELECT a.ID_Animal,
       a.Especie,
       a.Raca,
       vac.Nome_Vacina,
       vac.Tipo_Vacina,
       av.Data_Aplicacao,
       av.Reforco_Pendente
FROM Aplicacao_Vacina av
JOIN Animal a   ON a.ID_Animal   = av.ID_Animal
JOIN Vacina vac ON vac.ID_Vacina = av.ID_Vacina
ORDER BY av.Data_Aplicacao DESC;

-- -----------------------------------------------------------------------------
-- [MARIA PAULA] Q10 - Lista os procedimentos de castracao vinculados a uma
-- campanha, exibindo o animal, o veterinario responsavel e os parceiros.
-- -----------------------------------------------------------------------------
SELECT pc.ID_Castracao,
       pc.Data_Procedimento,
       pc.Status,
       a.Especie,
       v.Nome AS Veterinario,
       cc.ID_Campanha,
       cc.Parceiros_Envolvidos
FROM Procedimento_Castracao pc
JOIN Animal             a  ON a.ID_Animal      = pc.ID_Animal
JOIN Veterinario        v  ON v.ID_Veterinario = pc.ID_Veterinario
JOIN Campanha_Castracao cc ON cc.ID_Campanha   = pc.ID_Campanha
ORDER BY pc.Data_Procedimento;


-- #############################################################################
-- GRUPO B - 3 CONSULTAS COM LEFT JOIN / RIGHT JOIN
-- #############################################################################

-- -----------------------------------------------------------------------------
-- [GABRIEL] Q11 - Todos os abrigos e o total de doacoes que receberam,
-- INCLUSIVE os que nunca receberam doacao (aparecem com total zero/NULL).
-- Usa LEFT JOIN para nao descartar abrigos sem doacao.
-- -----------------------------------------------------------------------------
SELECT a.Nome AS Abrigo,
       a.Cidade,
       COUNT(d.ID_Doacao)        AS Qtd_Doacoes,
       COALESCE(SUM(d.Valor), 0) AS Total_Arrecadado
FROM Abrigo a
LEFT JOIN Doacao_Financeira d ON d.ID_Abrigo = a.ID_Abrigo
GROUP BY a.ID_Abrigo, a.Nome, a.Cidade
ORDER BY Total_Arrecadado DESC;

-- -----------------------------------------------------------------------------
-- [LETICIA] Q12 - LEFT JOIN (ex.: todos os animais e sua adocao, inclusive os
-- que ainda nao foram adotados).
-- TODO (Leticia)
-- -----------------------------------------------------------------------------

-- -----------------------------------------------------------------------------
-- [MARIA PAULA] Q13 - Lista todas as vacinas cadastradas e quantas vezes cada
-- uma foi aplicada, INCLUSIVE as vacinas que nunca foram aplicadas (total 0).
-- Usa RIGHT JOIN para manter todas as vacinas da tabela da direita.
-- -----------------------------------------------------------------------------
SELECT vac.ID_Vacina,
       vac.Nome_Vacina,
       vac.Tipo_Vacina,
       COUNT(av.ID_Animal) AS Qtd_Aplicacoes
FROM Aplicacao_Vacina av
RIGHT JOIN Vacina vac ON vac.ID_Vacina = av.ID_Vacina
GROUP BY vac.ID_Vacina, vac.Nome_Vacina, vac.Tipo_Vacina
ORDER BY Qtd_Aplicacoes DESC, vac.Nome_Vacina;


-- #############################################################################
-- GRUPO C - 5 CONSULTAS COM AGREGACAO (GROUP BY / HAVING / ORDER BY)
-- #############################################################################

-- -----------------------------------------------------------------------------
-- [GABRIEL] Q14 - Total arrecadado por abrigo (apenas abrigos cujo total
-- arrecadado ultrapassa R$ 1.000,00), do maior para o menor.
-- Usa SUM + GROUP BY + HAVING + ORDER BY, com junta de 2 tabelas.
-- -----------------------------------------------------------------------------
SELECT a.Nome AS Abrigo,
       COUNT(d.ID_Doacao) AS Qtd_Doacoes,
       SUM(d.Valor)       AS Total_Arrecadado,
       AVG(d.Valor)       AS Media_Por_Doacao
FROM Abrigo a
JOIN Doacao_Financeira d ON d.ID_Abrigo = a.ID_Abrigo
GROUP BY a.ID_Abrigo, a.Nome
HAVING SUM(d.Valor) > 1000.00
ORDER BY Total_Arrecadado DESC;

-- -----------------------------------------------------------------------------
-- [LETICIA] Q15 - agregacao (ex.: quantidade de animais por abrigo, do abrigo
-- mais cheio para o mais vazio) - GROUP BY + ORDER BY.
-- TODO (Leticia)
-- -----------------------------------------------------------------------------

-- -----------------------------------------------------------------------------
-- [LETICIA] Q16 - agregacao (ex.: numero de adocoes por status) -
-- GROUP BY + ORDER BY.
-- TODO (Leticia)
-- -----------------------------------------------------------------------------

-- -----------------------------------------------------------------------------
-- [MARIA PAULA] Q17 - Compara o total de procedimentos de castracao vinculados
-- a cada campanha com a meta de atendimentos, filtrando campanhas que tiveram
-- pelo menos 2 procedimentos registrados (GROUP BY + HAVING + ORDER BY).
-- -----------------------------------------------------------------------------
SELECT cc.ID_Campanha,
       cc.Periodo_Inicio,
       cc.Periodo_Fim,
       cc.Meta_Atendimentos,
       COUNT(pc.ID_Castracao) AS Total_Procedimentos
FROM Campanha_Castracao cc
JOIN Procedimento_Castracao pc ON pc.ID_Campanha = cc.ID_Campanha
GROUP BY cc.ID_Campanha, cc.Periodo_Inicio, cc.Periodo_Fim, cc.Meta_Atendimentos
HAVING COUNT(pc.ID_Castracao) >= 2
ORDER BY Total_Procedimentos DESC;

-- -----------------------------------------------------------------------------
-- [MARIA PAULA] Q18 - Quantidade de consultas realizadas por cada veterinario,
-- ordenada do profissional com mais atendimentos para o com menos.
-- -----------------------------------------------------------------------------
SELECT v.Nome AS Veterinario,
       v.CRMV,
       COUNT(c.ID_Consulta) AS Total_Consultas
FROM Veterinario v
JOIN Consulta c ON c.ID_Veterinario = v.ID_Veterinario
GROUP BY v.ID_Veterinario, v.Nome, v.CRMV
ORDER BY Total_Consultas DESC, v.Nome;


-- =============================================================================
-- FIM DAS CONSULTAS
-- =============================================================================
