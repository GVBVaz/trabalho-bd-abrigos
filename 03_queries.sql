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
-- [LETICIA] Q05 - Animais aptos para adocao (status 'Disponivel' e sem adocao
-- vinculada), com o abrigo e a cidade onde estao.
-- -----------------------------------------------------------------------------
SELECT an.ID_Animal,
       an.Especie,
       an.Raca,
       an.Idade,
       an.Porte,
       an.Sexo,
       ab.Nome AS Abrigo,
       ab.Cidade,
       ab.UF
FROM Animal an
JOIN Abrigo ab ON ab.ID_Abrigo = an.ID_Abrigo
WHERE an.Status = 'Disponivel' AND an.ID_Adocao IS NULL
ORDER BY ab.Nome, an.Especie, an.Idade;

-- -----------------------------------------------------------------------------
-- [LETICIA] Q06 - Adocoes aprovadas com os dados do adotante (nome, telefone e
-- cidade) e o animal adotado (junta 3 tabelas).
-- -----------------------------------------------------------------------------
SELECT ad.ID_Adocao,
       t.Nome AS Adotante,
       t.Telefone_Principal,
       t.Cidade,
       t.UF,
       an.ID_Animal,
       an.Especie,
       ad.Data_Aprovacao,
       ad.Termo_Assinado
FROM Adocao ad
JOIN Adotante t ON t.ID_Adotante = ad.ID_Adotante
JOIN Animal an ON an.ID_Adocao = ad.ID_Adocao
WHERE ad.Status_Adocao = 'Aprovada'
ORDER BY ad.Data_Aprovacao, an.ID_Animal;

-- -----------------------------------------------------------------------------
-- [LETICIA] Q07 - Lista os animais adotados no primeiro semestre de 2026, com o
-- abrigo de origem, o adotante, a data da adocao e os dias desde o resgate.
-- -----------------------------------------------------------------------------
SELECT an.ID_Animal,
       an.Especie,
       an.Raca,
       ab.Nome AS Abrigo_Origem,
       t.Nome AS Adotante,
       an.Data_de_Resgate,
       ad.Data_Aprovacao AS Data_Adocao,
       ad.Data_Aprovacao - an.Data_de_Resgate AS Dias_Resgate_ate_Adocao
FROM Animal an
JOIN Adocao ad ON ad.ID_Adocao = an.ID_Adocao
JOIN Adotante t ON t.ID_Adotante = ad.ID_Adotante
JOIN Abrigo ab ON ab.ID_Abrigo = an.ID_Abrigo
WHERE an.Status = 'Adotado'
    AND ad.Data_Aprovacao BETWEEN '2026-01-01' AND '2026-06-30'
ORDER BY ad.Data_Aprovacao;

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
-- [LETICIA] Q12 - Todos os animais com a situacao da adocao e o nome do
-- adotante, INCLUSIVE os ainda nao adotados (aparecem com NULL).
-- Usa LEFT JOIN para nao descartar animais sem adocao.
-- -----------------------------------------------------------------------------
SELECT an.ID_Animal,
       an.Especie,
       an.Raca,
       an.Status AS Status_Animal,
       ad.Status_Adocao,
       ad.Data_Aprovacao,
       t.Nome AS Adotante
FROM Animal an
LEFT JOIN Adocao ad ON ad.ID_Adocao = an.ID_Adocao
LEFT JOIN Adotante t ON t.ID_Adotante = ad.ID_Adotante
ORDER BY an.ID_Animal;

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
-- [LETICIA] Q15 - Taxa de ocupacao de cada abrigo (animais 'Disponivel' ou
-- 'Em tratamento' em relacao a capacidade), do mais cheio para o mais vazio.
-- Usa COUNT + GROUP BY + ORDER BY, com junta de 2 tabelas.
-- -----------------------------------------------------------------------------
SELECT ab.Nome AS Abrigo,
       ab.Cidade,
       ab.Capacidade,
       COUNT(an.ID_Animal) AS Animais_Abrigados,
       ROUND(COUNT(an.ID_Animal) * 100.0 / ab.Capacidade, 2) AS Taxa_Ocupacao_Pct
FROM Abrigo ab
JOIN Animal an ON an.ID_Abrigo = ab.ID_Abrigo
WHERE an.Status IN ('Disponivel', 'Em tratamento')
GROUP BY ab.ID_Abrigo, ab.Nome, ab.Cidade, ab.Capacidade
ORDER BY Taxa_Ocupacao_Pct DESC, ab.Nome;

-- -----------------------------------------------------------------------------
-- [LETICIA] Q16 - Quantidade de adocoes por status, com a primeira e a ultima
-- solicitacao e o tempo medio ate a aprovacao (so existe para as aprovadas).
-- Usa COUNT + MIN + MAX + AVG + GROUP BY + ORDER BY.
-- -----------------------------------------------------------------------------
SELECT ad.Status_Adocao AS Status,
       COUNT(*) AS Total_Adocoes,
       MIN(ad.Data_Solicitacao) AS Primeira_Solicitacao,
       MAX(ad.Data_Solicitacao) AS Ultima_Solicitacao,
       ROUND(AVG(ad.Data_Aprovacao - ad.Data_Solicitacao), 1)
        AS Media_Dias_Ate_Aprovacao
FROM Adocao ad
GROUP BY ad.Status_Adocao
ORDER BY Total_Adocoes DESC, ad.Status_Adocao;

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
