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
-- =============================================================================
INSERT INTO Adotante (Nome, Email, Telefone_Principal, Telefone_Secundario, Perfil_Rede_Social, Contato_Referencia_Nome,
Contato_Referencia_Tel, Cidade, Bairro, UF, CEP, Logradouro, Numero, Complemento) VALUES
('Larissa Moreira Campos', 'larissa.campos@example.com', '(12) 98101-0001', '(12) 3922-4410', '@larissa.campos',
    'Paulo Campos', '(12) 98101-0010',
    'Sao Jose dos Campos', 'Jardim Esplanada', 'SP', '12242010', 'Rua das Palmeiras', '350', 'Apto 42'),
('Thiago Barbosa Neves', 'thiago.neves@example.com', '(11) 98102-0002', NULL, NULL,
    NULL, NULL,
    'Sao Paulo', 'Pinheiros', 'SP', '05422001', 'Rua dos Ipes', '1020', 'Apto 81'),
('Renata Figueiredo Lopes', 'renata.lopes@example.com', '(19) 98103-0003', '(19) 3251-0003', '@renata.lopes',
    'Carlos Lopes', '(19) 98103-0030',
    'Campinas', 'Taquaral', 'SP', '13076011', 'Rua das Hortensias', '455', NULL),
('Eduardo Vasques Silva', 'eduardo.silva@example.com', '(21) 98104-0004', '(21) 2547-0004', NULL,
    'Marta Silva', '(21) 98104-0040',
    'Rio de Janeiro', 'Copacabana', 'RJ', '22021001', 'Rua do Sol', '800', 'Apto 1203'),
('Aline Cardoso Mattos', 'aline.mattos@example.com', '(31) 98105-0005', NULL, '@aline.mattos',
    NULL, NULL,
    'Belo Horizonte', 'Funcionarios', 'MG', '30140071', 'Rua dos Jacarandas', '620', 'Casa'),
('Gustavo Ferraz Almeida', 'gustavo.almeida@example.com', '(41) 98106-0006', '(41) 3232-0006', NULL,
    'Helena Ferraz', '(41) 98106-0060',
    'Curitiba', 'Agua Verde', 'PR', '80620010', 'Avenida das Araucarias', '2100', 'Bloco A apto 12'),
('Beatriz Santana Rocha', 'beatriz.rocha@example.com', '(71) 98107-0007', NULL, '@bia.santana',
    'Joana Santana', '(71) 98107-0070',
    'Salvador', 'Pituba', 'BA', '41810012', 'Rua dos Coqueiros', '95', 'Apto 302'),
('Marcelo Tavares Junior', 'marcelo.tavares@example.com', '(51) 98108-0008', '(51) 3333-0008', NULL,
    NULL, NULL,
    'Porto Alegre', 'Moinhos de Vento', 'RS', '90570020', 'Rua das Figueiras', '210', NULL),
('Tatiane Oliveira Brito', 'tatiane.oliveira@example.com', '(12) 98109-0009', NULL, '@tati.brito',
    'Rogerio Brito', '(12) 98109-0090',
    'Jacarei', 'Centro', 'SP', '12300100', 'Rua dos Cravos', '45', 'Casa 1'),
('Leonardo Pacheco Souza', 'leonardo.souza@example.com', '(48) 98110-0010', NULL, '@leo.souza',
    NULL, NULL,
    'Florianopolis', 'Trindade', 'SC', '88036000', 'Rua das Gaivotas', '1500', 'Apto 504');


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
-- =============================================================================
INSERT INTO Adocao (Data_Solicitacao, Data_Aprovacao, Status_Adocao, Termo_Assinado, ID_Adotante) VALUES
('2026-02-24', '2026-03-05', 'Aprovada',  TRUE,   1),
('2026-03-02', '2026-03-20', 'Aprovada',  TRUE,   9),
('2026-03-20', '2026-04-10', 'Aprovada',  TRUE,   3),
('2026-04-28', '2026-05-12', 'Aprovada',  TRUE,   2),
('2026-05-08', '2026-06-02', 'Aprovada',  TRUE,   5),
('2026-06-01', '2026-06-20', 'Aprovada',  TRUE,   6),
('2026-08-03', '2026-08-20', 'Aprovada',  TRUE,   4), -- envolve 2 animais
('2026-08-14', NULL,         'Cancelada', FALSE,  7),
('2026-09-10', NULL,         'Recusada',  FALSE, 10),
('2026-11-20', NULL,         'Pendente',  FALSE,  7), -- adotante 7 fez nova solicitacao apos cancelar a anterior
('2026-11-28', NULL,         'Pendente',  FALSE,  8);


-- =============================================================================
-- [MODULO LETICIA] Animal  (depende de Abrigo e, opcionalmente, de Adocao)
-- =============================================================================
INSERT INTO Animal (Local_de_Resgate, Especie, Raca, Idade, Porte, Sexo, Status, Data_de_Resgate, ID_Abrigo, ID_Adocao) VALUES
('Rua das Acacias, Jardim Aquarius - Sao Jose dos Campos',  'Cachorro', 'SRD',               3, 'Medio',   'F', 'Adotado',       '2026-01-05', 1, 1),
('Avenida Andromeda, Jardim Satelite - Sao Jose dos Campos','Cachorro', 'Pinscher',          2, 'Pequeno', 'M', 'Adotado',       '2026-01-10', 1, 2),
('Praca Carlos Gomes, Centro - Campinas',                   'Gato',     'SRD',               1, 'Pequeno', 'F', 'Adotado',       '2026-01-28', 3, 3),
('Rua Haddock Lobo, Tijuca - Rio de Janeiro',               'Gato',     'SRD',               2, 'Pequeno', 'M', 'Em tratamento', '2026-02-08', 4, NULL),
('Marginal Pinheiros - Sao Paulo',                          'Cachorro', 'Labrador mestico',  4, 'Grande',  'M', 'Adotado',       '2026-02-20', 2, 4),
('Rua Sergipe, Savassi - Belo Horizonte',                   'Gato',     'Siames',            1, 'Pequeno', 'M', 'Adotado',       '2026-03-05', 5, 5),
('Avenida Sete de Setembro, Batel - Curitiba',              'Cachorro', 'SRD',               5, 'Medio',   'F', 'Adotado',       '2026-03-28', 6, 6),
('Parque Santos Dumont - Sao Jose dos Campos',              'Cachorro', 'Beagle',            3, 'Medio',   'M', 'Disponivel',    '2026-04-10', 1, NULL),
('Rua Barao de Jaguara, Centro - Campinas',                 'Cachorro', 'Poodle',            6, 'Pequeno', 'F', 'Disponivel',    '2026-05-02', 3, NULL),
('Rua Marechal Deodoro, Centro - Curitiba',                 'Cachorro', 'SRD',               1, 'Medio',   'M', 'Disponivel',    '2026-05-12', 6, NULL),
('Praca da Liberdade - Belo Horizonte',                     'Gato',     'Persa',             4, 'Pequeno', 'F', 'Disponivel',    '2026-06-10', 5, NULL),
('Avenida Paulista, Bela Vista - Sao Paulo',                'Cachorro', 'Pastor Alemao',     5, 'Grande',  'M', 'Em tratamento', '2026-07-03', 2, NULL),
('Rua Voluntarios da Patria, Botafogo - Rio de Janeiro',    'Gato',     'SRD',               0, 'Pequeno', 'M', 'Adotado',       '2026-07-15', 4, 7),
('Rua Voluntarios da Patria, Botafogo - Rio de Janeiro',    'Gato',     'SRD',               0, 'Pequeno', 'F', 'Adotado',       '2026-07-15', 4, 7),
('Estrada da Boiada, Barao Geraldo - Campinas',             'Cachorro', 'Golden Retriever',  7, 'Grande',  'M', 'Obito',         '2026-04-18', 3, NULL),
('Rua Dom Pedro II, Vila Adyana - Sao Jose dos Campos',     'Cachorro', 'SRD',               0, 'Medio',   'F', 'Disponivel',    '2026-09-14', 1, NULL),
('Rua da Bahia, Centro - Belo Horizonte',                   'Gato',     'Siames',            3, 'Pequeno', 'M', 'Disponivel',    '2026-08-09', 5, NULL),
('Avenida Afonso Pena - Belo Horizonte',                    'Cachorro', 'SRD',               8, 'Pequeno', 'F', 'Disponivel',    '2026-10-02', 5, NULL);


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
