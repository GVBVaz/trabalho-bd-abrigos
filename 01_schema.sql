-- =============================================================================
-- TRABALHO FINAL DE BANCO DE DADOS - 2026.2
-- Sistema de gestao de abrigos e ONGs de protecao animal (ODS 15)
--
-- Arquivo 1 de 3: DDL (Data Definition Language)
-- SGBD: PostgreSQL (PostgreSQL Global Development Group) / hospedado no Neon
--
-- Integrantes:
--   Gabriel Vaz Baruel            - RA 176.323
--   Leticia Fonseca Pereira       - RA 176.561
--   Maria Paula M. Paschoalotto   - RA 178.497
--
-- Convencao de nomes: identificadores sem acento e sem barra (ver README).
-- Ordem de criacao: tabelas independentes primeiro, depois as dependentes de FK.
-- =============================================================================

-- Executar num banco limpo. O bloco abaixo remove as tabelas se ja existirem,
-- na ordem inversa das dependencias, para permitir reexecucao do script.
DROP TABLE IF EXISTS Aplicacao_Vacina        CASCADE;
DROP TABLE IF EXISTS Procedimento_Castracao  CASCADE;
DROP TABLE IF EXISTS Consulta                CASCADE;
DROP TABLE IF EXISTS Doacao_Financeira       CASCADE;
DROP TABLE IF EXISTS Presta_Servico          CASCADE;
DROP TABLE IF EXISTS Animal                  CASCADE;
DROP TABLE IF EXISTS Adocao                  CASCADE;
DROP TABLE IF EXISTS Campanha_Castracao      CASCADE;
DROP TABLE IF EXISTS Vacina                  CASCADE;
DROP TABLE IF EXISTS Veterinario             CASCADE;
DROP TABLE IF EXISTS Adotante                CASCADE;
DROP TABLE IF EXISTS Voluntario              CASCADE;
DROP TABLE IF EXISTS Abrigo                  CASCADE;


-- =============================================================================
-- ETAPA 1 - TABELAS INDEPENDENTES (sem chaves estrangeiras)
-- =============================================================================

-- -----------------------------------------------------------------------------
-- [MODULO GABRIEL] Abrigo
-- -----------------------------------------------------------------------------
CREATE TABLE Abrigo (
    ID_Abrigo     SERIAL       PRIMARY KEY,
    CNPJ          CHAR(14)     NOT NULL UNIQUE,
    Nome          VARCHAR(120) NOT NULL,
    Cidade        VARCHAR(80)  NOT NULL,
    Bairro        VARCHAR(80),
    UF            CHAR(2)      NOT NULL,
    CEP           CHAR(8),
    Capacidade    INTEGER,
    Logradouro    VARCHAR(120),
    Numero        VARCHAR(10),
    Complemento   VARCHAR(60),
    CONSTRAINT chk_abrigo_cnpj       CHECK (CNPJ ~ '^[0-9]{14}$'),
    CONSTRAINT chk_abrigo_uf         CHECK (UF ~ '^[A-Z]{2}$'),
    CONSTRAINT chk_abrigo_capacidade CHECK (Capacidade IS NULL OR Capacidade > 0)
);

-- -----------------------------------------------------------------------------
-- [MODULO GABRIEL] Voluntario
-- -----------------------------------------------------------------------------
CREATE TABLE Voluntario (
    ID_Voluntario   SERIAL       PRIMARY KEY,
    Nome            VARCHAR(120) NOT NULL,
    Funcao          VARCHAR(60)  NOT NULL,
    Disponibilidade VARCHAR(40)
);

-- -----------------------------------------------------------------------------
-- [MODULO LETICIA] Adotante
-- -----------------------------------------------------------------------------
CREATE TABLE Adotante (
    ID_Adotante               SERIAL       PRIMARY KEY,
    Nome                      VARCHAR(120) NOT NULL,
    Email                     VARCHAR(120) NOT NULL UNIQUE,
    Telefone_Principal        VARCHAR(20)  NOT NULL,
    Telefone_Secundario       VARCHAR(20),
    Perfil_Rede_Social        VARCHAR(120),
    Contato_Referencia_Nome   VARCHAR(120),
    Contato_Referencia_Tel    VARCHAR(20),
    Cidade                    VARCHAR(80),
    Bairro                    VARCHAR(80),
    UF                        CHAR(2),
    CEP                       CHAR(8),
    Logradouro                VARCHAR(120),
    Numero                    VARCHAR(10),
    Complemento               VARCHAR(60)
);

-- -----------------------------------------------------------------------------
-- [MODULO MARIA PAULA] Veterinario
-- -----------------------------------------------------------------------------
CREATE TABLE Veterinario (
    ID_Veterinario SERIAL       PRIMARY KEY,
    Nome           VARCHAR(120) NOT NULL,
    CRMV           VARCHAR(20)  NOT NULL UNIQUE
);

-- -----------------------------------------------------------------------------
-- [MODULO MARIA PAULA] Vacina
-- -----------------------------------------------------------------------------
CREATE TABLE Vacina (
    ID_Vacina   SERIAL       PRIMARY KEY,
    Nome_Vacina VARCHAR(80)  NOT NULL,
    Tipo_Vacina VARCHAR(60)  NOT NULL
);

-- -----------------------------------------------------------------------------
-- [MODULO MARIA PAULA] Campanha_Castracao
-- -----------------------------------------------------------------------------
CREATE TABLE Campanha_Castracao (
    ID_Campanha        SERIAL       PRIMARY KEY,
    Periodo_Inicio     DATE         NOT NULL,
    Periodo_Fim        DATE         NOT NULL,
    Meta_Atendimentos  INTEGER      NOT NULL,
    Parceiros_Envolvidos VARCHAR(200),
    CONSTRAINT chk_campanha_periodo CHECK (Periodo_Fim >= Periodo_Inicio),
    CONSTRAINT chk_campanha_meta    CHECK (Meta_Atendimentos > 0)
);


-- =============================================================================
-- ETAPA 2 - TABELAS DEPENDENTES (com chaves estrangeiras)
-- Ordem: Adocao -> Animal -> Presta_Servico, Doacao_Financeira, Consulta,
--        Aplicacao_Vacina, Procedimento_Castracao
-- =============================================================================

-- -----------------------------------------------------------------------------
-- [MODULO LETICIA] Adocao
--   FK: ID_Adotante -> Adotante
-- -----------------------------------------------------------------------------
CREATE TABLE Adocao (
    ID_Adocao        SERIAL       PRIMARY KEY,
    Data_Solicitacao DATE         NOT NULL,
    Data_Aprovacao   DATE,
    Status_Adocao    VARCHAR(20)  NOT NULL DEFAULT 'Pendente',
    Termo_Assinado   BOOLEAN      NOT NULL DEFAULT FALSE,
    ID_Adotante      INTEGER      NOT NULL,
    CONSTRAINT fk_adocao_adotante
        FOREIGN KEY (ID_Adotante) REFERENCES Adotante (ID_Adotante),
    CONSTRAINT chk_adocao_status
        CHECK (Status_Adocao IN ('Pendente', 'Aprovada', 'Recusada', 'Cancelada'))
);

-- -----------------------------------------------------------------------------
-- [MODULO LETICIA] Animal
--   FK: ID_Abrigo -> Abrigo (obrigatoria)
--   FK: ID_Adocao -> Adocao (anulavel: animal ainda disponivel nao tem adocao)
-- -----------------------------------------------------------------------------
CREATE TABLE Animal (
    ID_Animal        SERIAL       PRIMARY KEY,
    Local_de_Resgate VARCHAR(120),
    Especie          VARCHAR(30)  NOT NULL,
    Raca             VARCHAR(60),
    Idade            INTEGER,
    Porte            VARCHAR(20),
    Sexo             CHAR(1),
    Status           VARCHAR(20)  NOT NULL DEFAULT 'Disponivel',
    Data_de_Resgate  DATE,
    ID_Abrigo        INTEGER      NOT NULL,
    ID_Adocao        INTEGER,
    CONSTRAINT fk_animal_abrigo
        FOREIGN KEY (ID_Abrigo) REFERENCES Abrigo (ID_Abrigo),
    CONSTRAINT fk_animal_adocao
        FOREIGN KEY (ID_Adocao) REFERENCES Adocao (ID_Adocao),
    CONSTRAINT chk_animal_sexo   CHECK (Sexo IN ('M', 'F')),
    CONSTRAINT chk_animal_idade  CHECK (Idade IS NULL OR Idade >= 0),
    CONSTRAINT chk_animal_status
        CHECK (Status IN ('Disponivel', 'Em tratamento', 'Adotado', 'Obito'))
);

-- -----------------------------------------------------------------------------
-- [MODULO GABRIEL] Presta_Servico  (tabela associativa Voluntario x Abrigo)
--   PK composta; FKs para Voluntario e Abrigo
-- -----------------------------------------------------------------------------
CREATE TABLE Presta_Servico (
    ID_Voluntario INTEGER NOT NULL,
    ID_Abrigo     INTEGER NOT NULL,
    CONSTRAINT pk_presta_servico PRIMARY KEY (ID_Voluntario, ID_Abrigo),
    CONSTRAINT fk_presta_voluntario
        FOREIGN KEY (ID_Voluntario) REFERENCES Voluntario (ID_Voluntario),
    CONSTRAINT fk_presta_abrigo
        FOREIGN KEY (ID_Abrigo) REFERENCES Abrigo (ID_Abrigo)
);

-- -----------------------------------------------------------------------------
-- [MODULO GABRIEL] Doacao_Financeira
--   FK: ID_Abrigo   -> Abrigo (obrigatoria: doacao sempre destinada a um abrigo)
--   FK: ID_Campanha -> Campanha_Castracao (anulavel: pode nao ter campanha)
-- -----------------------------------------------------------------------------
CREATE TABLE Doacao_Financeira (
    ID_Doacao    SERIAL        PRIMARY KEY,
    Nome_Doador  VARCHAR(120)  NOT NULL,
    Valor        NUMERIC(10,2) NOT NULL,
    Data_Doacao  DATE          NOT NULL,
    Destinacao   VARCHAR(120),
    ID_Abrigo    INTEGER       NOT NULL,
    ID_Campanha  INTEGER,
    CONSTRAINT fk_doacao_abrigo
        FOREIGN KEY (ID_Abrigo) REFERENCES Abrigo (ID_Abrigo),
    CONSTRAINT fk_doacao_campanha
        FOREIGN KEY (ID_Campanha) REFERENCES Campanha_Castracao (ID_Campanha),
    CONSTRAINT chk_doacao_valor CHECK (Valor > 0)
);

-- -----------------------------------------------------------------------------
-- [MODULO MARIA PAULA] Consulta
--   FK: ID_Animal      -> Animal
--   FK: ID_Veterinario -> Veterinario
-- -----------------------------------------------------------------------------
CREATE TABLE Consulta (
    ID_Consulta             SERIAL  PRIMARY KEY,
    Data_Consulta           DATE    NOT NULL,
    Diagnostico             VARCHAR(200),
    Procedimentos_Realizados VARCHAR(200),
    ID_Animal               INTEGER NOT NULL,
    ID_Veterinario          INTEGER NOT NULL,
    CONSTRAINT fk_consulta_animal
        FOREIGN KEY (ID_Animal) REFERENCES Animal (ID_Animal),
    CONSTRAINT fk_consulta_veterinario
        FOREIGN KEY (ID_Veterinario) REFERENCES Veterinario (ID_Veterinario)
);

-- -----------------------------------------------------------------------------
-- [MODULO MARIA PAULA] Aplicacao_Vacina (associativa Animal x Vacina)
--   PK composta; FKs para Animal e Vacina
-- -----------------------------------------------------------------------------
CREATE TABLE Aplicacao_Vacina (
    ID_Animal        INTEGER NOT NULL,
    ID_Vacina        INTEGER NOT NULL,
    Data_Aplicacao   DATE    NOT NULL,
    Reforco_Pendente BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT pk_aplicacao_vacina PRIMARY KEY (ID_Animal, ID_Vacina, Data_Aplicacao),
    CONSTRAINT fk_aplicacao_animal
        FOREIGN KEY (ID_Animal) REFERENCES Animal (ID_Animal),
    CONSTRAINT fk_aplicacao_vacina
        FOREIGN KEY (ID_Vacina) REFERENCES Vacina (ID_Vacina)
);

-- -----------------------------------------------------------------------------
-- [MODULO MARIA PAULA] Procedimento_Castracao
--   FK: ID_Animal      -> Animal
--   FK: ID_Veterinario -> Veterinario
--   FK: ID_Campanha    -> Campanha_Castracao (anulavel: castracao avulsa)
-- -----------------------------------------------------------------------------
CREATE TABLE Procedimento_Castracao (
    ID_Castracao      SERIAL        PRIMARY KEY,
    Data_Procedimento DATE          NOT NULL,
    Status            VARCHAR(20)   NOT NULL DEFAULT 'Agendada',
    Peso_Pre_Cirurgico NUMERIC(5,2),
    Observacoes       VARCHAR(200),
    ID_Animal         INTEGER       NOT NULL,
    ID_Veterinario    INTEGER       NOT NULL,
    ID_Campanha       INTEGER,
    CONSTRAINT fk_castracao_animal
        FOREIGN KEY (ID_Animal) REFERENCES Animal (ID_Animal),
    CONSTRAINT fk_castracao_veterinario
        FOREIGN KEY (ID_Veterinario) REFERENCES Veterinario (ID_Veterinario),
    CONSTRAINT fk_castracao_campanha
        FOREIGN KEY (ID_Campanha) REFERENCES Campanha_Castracao (ID_Campanha),
    CONSTRAINT chk_castracao_status
        CHECK (Status IN ('Agendada', 'Realizada', 'Cancelada')),
    CONSTRAINT chk_castracao_peso CHECK (Peso_Pre_Cirurgico IS NULL OR Peso_Pre_Cirurgico > 0)
);

-- =============================================================================
-- FIM DO SCHEMA
-- =============================================================================
