-- =============================================================================
-- TRABALHO FINAL DE BANCO DE DADOS - 2026.2
-- Arquivo 2 de 3: Insercao de dados (DML)
--
-- Minimo ~10 tuplas por tabela, com casos variados para testar as consultas.
--
-- ORDEM DE EXECUCAO (respeitar dependencias de FK):
--   1. Independentes: Abrigo, Voluntario, Adotante, Veterinario, Vacina,
--      Campanha_Castracao
--   2. Dependentes:   Adocao -> Animal -> Presta_Servico, Doacao_Financeira,
--      Consulta, Aplicacao_Vacina, Procedimento_Castracao
--
-- Cada integrante preenche o(s) bloco(s) do seu modulo. Os blocos estao na
-- ordem correta de execucao; NAO reordenar.
-- =============================================================================


-- #############################################################################
-- BLOCO 1 - TABELAS INDEPENDENTES
-- #############################################################################

-- =============================================================================
-- [MODULO GABRIEL] Abrigo  (6 tuplas - cidades/bairros/UF distintos)
-- =============================================================================
INSERT INTO Abrigo (CNPJ, Nome, Cidade, Bairro, UF, CEP, Capacidade, Logradouro, Numero, Complemento) VALUES
('12345678000101', 'Abrigo Patas Felizes',        'Sao Jose dos Campos', 'Centro',        'SP', '12210010',  80, 'Rua das Flores',        '120',  'Galpao A'),
('23456789000102', 'Lar Temporario Amigo Fiel',   'Sao Paulo',           'Vila Mariana',  'SP', '04101000', 120, 'Avenida Lins de Vasconcelos', '2200', NULL),
('34567890000103', 'ONG Resgate Animal',          'Campinas',            'Cambui',        'SP', '13024000',  50, 'Rua Coronel Quirino',   '88',   'Casa 2'),
('45678901000104', 'Refugio Vida Pet',            'Rio de Janeiro',      'Tijuca',        'RJ', '20511000',  60, 'Rua Conde de Bonfim',   '450',  NULL),
('56789012000105', 'Associacao Focinhos Carentes','Belo Horizonte',      'Savassi',       'MG', '30140000',  40, 'Rua Pernambuco',        '1000', 'Sala 3'),
('67890123000106', 'Instituto Quatro Patas',      'Curitiba',            'Batel',         'PR', '80420000', 100, 'Avenida do Batel',      '1500', 'Bloco B');

-- =============================================================================
-- [MODULO GABRIEL] Voluntario  (10 tuplas - funcoes e disponibilidades variadas)
-- =============================================================================
INSERT INTO Voluntario (Nome, Funcao, Disponibilidade) VALUES
('Ana Souza',        'Cuidadora',          'Manha'),
('Bruno Lima',       'Transporte',         'Fins de semana'),
('Carla Mendes',     'Veterinaria auxiliar','Tarde'),
('Diego Alves',      'Limpeza',            'Noite'),
('Eduarda Rocha',    'Captacao de recursos','Integral'),
('Felipe Nunes',     'Fotografia',         'Fins de semana'),
('Gabriela Castro',  'Adestramento',       'Tarde'),
('Henrique Dias',    'Administrativo',     'Manha'),
('Isabela Freitas',  'Cuidadora',          'Integral'),
('Joao Pereira',     'Transporte',         'Noite');

-- =============================================================================
-- [MODULO LETICIA] Adotante
-- -----------------------------------------------------------------------------
-- TODO (Leticia): inserir pelo menos ~10 adotantes completos, com cidades/UF
-- variadas e com/sem contato de referencia e telefone secundario.
-- Colunas: Nome, Email, Telefone_Principal, Telefone_Secundario,
--          Perfil_Rede_Social, Contato_Referencia_Nome, Contato_Referencia_Tel,
--          Cidade, Bairro, UF, CEP, Logradouro, Numero, Complemento
-- =============================================================================


-- =============================================================================
-- [MODULO MARIA PAULA] Veterinario
-- -----------------------------------------------------------------------------
INSERT INTO Veterinario (Nome, CRMV) VALUES
('Dra. Camila Monteiro',   'CRMV-SP 34821'),
('Dr. Rafael Albuquerque', 'CRMV-SP 41902'),
('Dra. Beatriz Nogueira',  'CRMV-RJ 18450'),
('Dr. Lucas Vasconcelos',  'CRMV-MG 22719'),
('Dra. Fernanda Cavalcanti','CRMV-PR 15983'),
('Dr. Thiago Siqueira',    'CRMV-SP 50114');



-- =============================================================================
-- [MODULO MARIA PAULA] Vacina
-- -----------------------------------------------------------------------------
INSERT INTO Vacina (Nome_Vacina, Tipo_Vacina) VALUES
('Antirrabica',             'Viral Inativada'),
('V10 Polivalente',         'Viral Atenuada/Inativada'),
('V8 Polivalente',          'Viral Atenuada/Inativada'),
('Triplice Felina (V3)',    'Viral Atenuada'),
('Quadrupla Felina (V4)',   'Viral/Bacteriana'),
('Quintupla Felina (V5)',   'Viral/Bacteriana (inclui FeLV)'),
('Giardiavax',              'Protozoario Inativado'),
('Tosse dos Canis (Gripe)', 'Bacteriana/Viral'),
('Leishmaniose Canina',     'Recombinante'),
('Parvovirose Puppy',       'Viral Atenuada');


-- =============================================================================
-- [MODULO MARIA PAULA] Campanha_Castracao
-- -----------------------------------------------------------------------------
INSERT INTO Campanha_Castracao (Periodo_Inicio, Periodo_Fim, Meta_Atendimentos, Parceiros_Envolvidos) VALUES
('2026-02-01', '2026-02-28', 120, 'Prefeitura de SJC e Pet Shop Amigo'),
('2026-03-01', '2026-03-31', 150, 'Empresa VerdeVida e Faculdade de Veterinaria'),
('2026-04-15', '2026-05-15',  80, 'Clinica VetSaude'),
('2026-05-10', '2026-06-10', 200, 'Grupo Solidario BH e Zoonoses Municipal'),
('2026-07-01', '2026-07-31', 100, 'Instituto Quatro Patas e Conselho Regional');


-- #############################################################################
-- BLOCO 2 - TABELAS DEPENDENTES
-- #############################################################################

-- =============================================================================
-- [MODULO LETICIA] Adocao  (depende de Adotante)
-- -----------------------------------------------------------------------------
-- TODO (Leticia): ~10 adocoes com status variados (Pendente, Aprovada,
-- Recusada, Cancelada). Aprovadas devem ter Data_Aprovacao e Termo_Assinado=TRUE.
-- =============================================================================


-- =============================================================================
-- [MODULO LETICIA] Animal  (depende de Abrigo e, opcionalmente, de Adocao)
-- -----------------------------------------------------------------------------
-- TODO (Leticia): ~15 animais variados (caes e gatos, portes/idades/sexos/status
-- diferentes). ID_Abrigo obrigatorio (1 a 6, ja criados por Gabriel).
-- ID_Adocao so para animais com status 'Adotado'; demais ficam NULL.
-- =============================================================================


-- =============================================================================
-- [MODULO GABRIEL] Presta_Servico  (depende de Voluntario e Abrigo)
-- Vinculos de voluntarios a abrigos (10 vinculos; alguns voluntarios em mais
-- de um abrigo, alguns abrigos com varios voluntarios).
-- =============================================================================
INSERT INTO Presta_Servico (ID_Voluntario, ID_Abrigo) VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 2),
(5, 3),
(6, 3),
(7, 4),
(8, 5),
(9, 6),
(10, 6),
(1, 2),   -- Ana atua em dois abrigos
(5, 1);   -- Eduarda (captacao) atende tambem o abrigo 1

-- =============================================================================
-- [MODULO GABRIEL] Doacao_Financeira  (depende de Abrigo e Campanha_Castracao)
-- 10 doacoes: destinadas tanto a abrigos (sem campanha) quanto a campanhas.
--
-- ATENCAO: as linhas com ID_Campanha preenchido exigem que as campanhas de
-- Maria Paula ja existam (ID 1 a 4). Se as campanhas ainda nao estiverem
-- carregadas, estes INSERTs falharao por FK. Rodar apos o bloco de campanhas.
-- =============================================================================
INSERT INTO Doacao_Financeira (Nome_Doador, Valor, Data_Doacao, Destinacao, ID_Abrigo, ID_Campanha) VALUES
('Mariana Oliveira',   250.00, '2026-01-15', 'Racao',              1, NULL),
('Pet Shop Amigo',    1500.00, '2026-02-03', 'Campanha castracao', 1, 1),
('Roberto Carvalho',   100.00, '2026-02-20', 'Custos veterinarios',2, NULL),
('Empresa VerdeVida', 3000.00, '2026-03-10', 'Campanha castracao', 3, 2),
('Juliana Santos',     500.00, '2026-03-18', 'Reforma do canil',   3, NULL),
('Anonimo',             75.50, '2026-04-01', 'Livre',              4, NULL),
('Clinica VetSaude',   800.00, '2026-04-22', 'Campanha castracao', 2, 3),
('Fernando Teixeira',  420.00, '2026-05-05', 'Medicamentos',       5, NULL),
('Grupo Solidario BH', 2200.00,'2026-05-19', 'Campanha castracao', 5, 4),
('Patricia Gomes',     320.00, '2026-06-02', 'Racao',              6, NULL);

-- =============================================================================
-- [MODULO MARIA PAULA] Consulta  (depende de Animal e Veterinario)
-- =============================================================================
INSERT INTO Consulta (Data_Consulta, Diagnostico, Procedimentos_Realizados, ID_Animal, ID_Veterinario) VALUES
('2026-01-12', 'Desidratacao leve e desnutricao',       'Fluidoterapia e suplementacao vitaminica', 1, 1),
('2026-01-20', 'Otite bilateral externa',               'Limpeza otologica e prescricao de gotas',  2, 1),
('2026-02-05', 'Animal saudavel - avaliacao de rotina', 'Exame clinico geral e vermifugacao',     3, 2),
('2026-02-14', 'Dermatite alergica a picada de pulga',  'Aplicacao de antipulgas e corticoide',   4, 3),
('2026-03-02', 'Fratura simples em membro posterior',   'Radiografia e imobilizacao com tala',    5, 2),
('2026-03-19', 'Conjuntivite bacteriana',               'Higienizacao ocular e colirio antibiotico',6, 4),
('2026-04-08', 'Gastroenterite aguda',                  'Medicacao antiemetica e dieta leve',     7, 5),
('2026-04-25', 'Check-up pre-adocao',                   'Hemograma completo e teste FIV/FeLV',    8, 1),
('2026-05-11', 'Infestacao por carrapatos',             'Administracao de isoxazolina oral',      9, 6),
('2026-06-03', 'Animal saudavel - liberado para adocao','Exame fisico e microchipagem',          10, 2);


-- =============================================================================
-- [MODULO MARIA PAULA] Aplicacao_Vacina  (depende de Animal e Vacina)
-- -----------------------------------------------------------------------------
INSERT INTO Aplicacao_Vacina (ID_Animal, ID_Vacina, Data_Aplicacao, Reforco_Pendente) VALUES
(1,  1, '2026-01-15', FALSE),
(1,  2, '2026-01-15', TRUE),
(2,  1, '2026-01-25', FALSE),
(2,  3, '2026-02-10', FALSE),
(3,  4, '2026-02-06', TRUE),
(4,  5, '2026-02-20', FALSE),
(5,  1, '2026-03-10', FALSE),
(6,  6, '2026-03-25', TRUE),
(7,  7, '2026-04-12', TRUE),
(8,  8, '2026-04-28', FALSE),
(9,  2, '2026-05-15', TRUE),
(10, 1, '2026-06-05', FALSE);


-- =============================================================================
-- [MODULO MARIA PAULA] Procedimento_Castracao
--   (depende de Animal, Veterinario e, opcionalmente, Campanha_Castracao)
-- -----------------------------------------------------------------------------
INSERT INTO Procedimento_Castracao (Data_Procedimento, Status, Peso_Pre_Cirurgico, Observacoes, ID_Animal, ID_Veterinario, ID_Campanha) VALUES
('2026-02-10', 'Realizada', 14.50, 'Cirurgia sem intercorrencias',             1,  1, 1),
('2026-02-18', 'Realizada',  8.20, 'Recuperacao rapida pos-anestesia',         2,  2, 1),
('2026-03-08', 'Realizada',  4.10, 'Gata jovem, pontos absorviveis',           3,  1, 2),
('2026-03-22', 'Cancelada', 19.00, 'Animal apresentou febre no dia',           4,  3, 2),
('2026-04-20', 'Realizada', 22.30, 'Castracao via campanha parceira',          5,  6, 3),
('2026-05-02', 'Realizada',  3.80, 'Procedimento avulso fora de campanha',     6,  4, NULL),
('2026-05-18', 'Realizada', 11.40, 'Atendimento dentro da meta de maio',       7,  5, 4),
('2026-06-01', 'Agendada',  16.00, 'Jejum de 12h orientado ao abrigo',         8,  2, 4),
('2026-06-15', 'Agendada',   5.50, 'Castracao avulsa aguardando exame',        9,  1, NULL),
('2026-07-10', 'Agendada',  12.80, 'Inscrito na campanha de julho',           10,  6, 5);
