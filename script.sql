SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

Drop DATABASE IF EXISTS traveline;
CREATE DATABASE IF NOT EXISTS traveline
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;

USE traveline;

CREATE TABLE pais (
    idpais INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(35) NOT NULL,
    continente VARCHAR(45),
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE uf (
    iduf INT AUTO_INCREMENT PRIMARY KEY,
    sigla CHAR(2) NOT NULL UNIQUE,
    nome VARCHAR(45) NOT NULL,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE meio (
    idmodal INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(45) NOT NULL,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE agencia (
    idAgencia INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cnpj VARCHAR(18) NOT NULL,
    email VARCHAR(100) NOT NULL,
    dataCadastro DATE,
    telefone VARCHAR(20),
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status TINYINT NOT NULL DEFAULT 1
);

CREATE TABLE codigo_ativacao (
    idcodigo INT AUTO_INCREMENT PRIMARY KEY,
    codigo VARCHAR(45) NOT NULL UNIQUE,
    status TINYINT NOT NULL DEFAULT 1,
    gerado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    idAgencia INT NOT NULL,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (idAgencia)
        REFERENCES agencia(idAgencia)
);

CREATE TABLE tela (
	idTela INT AUTO_INCREMENT PRIMARY KEY,
    tela VARCHAR(40) NOT NULL UNIQUE,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE cargo (
	idCargo INT AUTO_INCREMENT PRIMARY KEY,
    cargo VARCHAR(40) NOT NULL,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    idAgencia INT NOT NULL,
    CONSTRAINT uk_cargo_agencia UNIQUE (idAgencia, cargo),
    FOREIGN KEY (idAgencia) REFERENCES agencia(idAgencia)
);

CREATE TABLE permissao (
	idPermissao INT AUTO_INCREMENT PRIMARY KEY,
    idTela INT NOT NULL,
    idCargo INT NOT NULL,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (idTela) REFERENCES tela(idTela),
    FOREIGN KEY (idCargo) REFERENCES cargo(idCargo)
);

CREATE TABLE usuario (
    idusuario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    idCargo INT NOT NULL,
    idAgencia INT NOT NULL,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (idAgencia)
        REFERENCES agencia(idAgencia),
    FOREIGN KEY (idCargo)
        REFERENCES cargo(idCargo)
       
);

CREATE TABLE preferencias_usuario (
	idUsuario INT PRIMARY KEY,
    temaClaro TINYINT NOT NULL DEFAULT 1,
    evolucaoDemanda TINYINT NOT NULL DEFAULT 1,
    mercadosDestaque TINYINT NOT NULL DEFAULT 1,
    participacaoMercados TINYINT NOT NULL DEFAULT 1,
    sazonalidadeTuristica TINYINT NOT NULL DEFAULT 1,
    preferenciaTransporte TINYINT NOT NULL DEFAULT 1,
    distribuicaoGeografica TINYINT NOT NULL DEFAULT 1,
    receberEmail TINYINT NOT NULL DEFAULT 1,
    
    FOREIGN KEY (idUsuario) REFERENCES usuario(idusuario)
);

CREATE TABLE planilha (
    idplanilha INT AUTO_INCREMENT PRIMARY KEY,
    caminho VARCHAR(255) NOT NULL,
    nome VARCHAR(60) NOT NULL,
    dataHora DATETIME,
    situacao VARCHAR(45),
    dataInicio DATE,
    dataConclusao DATE,
    agencia_idAgencia INT NOT NULL,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (agencia_idAgencia)
        REFERENCES agencia(idAgencia)
);

CREATE TABLE turista_por_estado_mes (
    idturista_por_estado_mes INT AUTO_INCREMENT PRIMARY KEY,
    ano VARCHAR(45),
    mes VARCHAR(45),
    quantidade_turista INT,
    planilha_idplanilha INT,
    uf_iduf INT,
    meio_idmodal INT,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (planilha_idplanilha)
        REFERENCES planilha(idplanilha),

    FOREIGN KEY (uf_iduf)
        REFERENCES uf(iduf),

    FOREIGN KEY (meio_idmodal)
        REFERENCES meio(idmodal)
);

CREATE TABLE turista_por_pais_mes (
    idturista_por_pais_mes INT AUTO_INCREMENT PRIMARY KEY,
    ano VARCHAR(45),
    mes VARCHAR(45),
    quantidade_turistas INT,
    meio_idmodal INT,
    pais_idpais INT,
    planilha_idplanilha INT,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (meio_idmodal)
        REFERENCES meio(idmodal),
    FOREIGN KEY (pais_idpais)
        REFERENCES pais(idpais),
    FOREIGN KEY (planilha_idplanilha)
        REFERENCES planilha(idplanilha)
);

CREATE TABLE relatorio (
    idrelatorio INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(300),
    mensagem VARCHAR(300),
    descricao VARCHAR(300),
    dataCriacao DATE,
    usuario_idusuario INT NOT NULL,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_idusuario)
        REFERENCES usuario(idusuario)
);

CREATE TABLE recomendacoes (
    idrecomendacoes INT AUTO_INCREMENT PRIMARY KEY,
    dataGeracao DATETIME,
    pontuacao DECIMAL(5,2),
    nivel VARCHAR(45),
    sazonalidade VARCHAR(45),
    idAgencia INT NOT NULL,
    idLocalDestino INT,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (idAgencia)
        REFERENCES agencia(idAgencia)
);

CREATE TABLE dados_brutos_importacao (
    iddado_bruto INT AUTO_INCREMENT PRIMARY KEY,
    planilha_idplanilha INT NOT NULL,
    continente_origem VARCHAR(60),
    pais_origem VARCHAR(60),
    uf_destino CHAR(2),
    via_acesso VARCHAR(30),
    mes_referencia VARCHAR(20),
    ano_referencia VARCHAR(20),
    quantidade_turistas INT,
    posicao_ranking INT,
    percentual_participacao DECIMAL(5,2),
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (planilha_idplanilha)
        REFERENCES planilha(idplanilha)
);

CREATE TABLE log_java (
    idlog INT AUTO_INCREMENT PRIMARY KEY,
    nivel VARCHAR(20),
    mensagem TEXT NOT NULL,
    classe VARCHAR(255),
    dataHora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO tela (tela) VALUES 
('Visão Geral'),
('Painel de Controle'),
('Recomendações'),
('Relatórios'),
('Upload de Arquivos'),
('Painel Administrativo');


INSERT INTO agencia
(idAgencia, nome, cnpj, email, dataCadastro, telefone)
VALUES
(1, 'Traveline Turismo', '12.345.678/0001-90', 'contato@travelineturismo.com', '2026-10-01', '(11) 99999-1111'),
(2, 'Global Travel', '23.456.789/0001-01', 'guilhermesdomingues31@gmail.com', '2026-10-05', '(11) 99999-2222'),
(3, 'Mundo Viagens', '34.567.890/0001-12', 'contato@mundoviagens.com', '2026-10-10', '(21) 99999-3333');

INSERT INTO codigo_ativacao
(idcodigo, codigo, status, gerado_em, idAgencia)
VALUES
(1, 'TRAVELINE001', 1, '2026-10-01 09:00:00', 1),
(2, 'GLOBAL002', 1, '2026-10-05 09:00:00', 2),
(3, 'MUNDO003', 1, '2026-10-10 09:00:00', 3),
(4, 'TRAVELINE-ANTIGO', 0, '2026-09-01 09:00:00', 1),
(5, 'GLOBAL-ANTIGO', 0, '2026-09-05 09:00:00', 2),
(6, 'MUNDO-ANTIGO', 0, '2026-09-10 09:00:00', 3);

INSERT INTO cargo (cargo, idAgencia)
VALUES
('Administrador', 1), ('Gerente', 1), ('Analista', 1),
('Administrador', 2), ('Gerente', 2), ('Analista', 2),
('Administrador', 3), ('Gerente', 3), ('Analista', 3);

SET @administrador1 = (SELECT idCargo FROM cargo WHERE cargo = 'Administrador' AND idAgencia = 1);
SET @analista1 = (SELECT idCargo FROM cargo WHERE cargo = 'Analista' AND idAgencia = 1);
SET @gerente2 = (SELECT idCargo FROM cargo WHERE cargo = 'Gerente' AND idAgencia = 2);
SET @analista2 = (SELECT idCargo FROM cargo WHERE cargo = 'Analista' AND idAgencia = 2);
SET @administrador3 = (SELECT idCargo FROM cargo WHERE cargo = 'Administrador' AND idAgencia = 3);

INSERT INTO usuario
(idusuario, nome, email, senha, idCargo, idAgencia)
VALUES
(1, 'Guilherme Silva', 'guilherme@travelineturismo.com', '123456', @administrador1, 1),
(2, 'Ana Souza', 'ana@travelineturismo.com', '123456', @analista1, 1),
(3, 'Guilherme Domingues', 'guilhermesdomingues31@gmail.com', '123456', @gerente2, 2),
(4, 'Gabriel Ortiz', 'biel.marsura@gmail.com', '123456', @gerente2, 2),
(5, 'Mariana Costa', 'mariana@globaltravel.com', '123456', @analista2, 2),
(6, 'Pedro Santos', 'pedro@mundoviagens.com', '123456', @administrador3, 3),
(7, 'Roberto Almeida', 'robertoalmeida@mundoviagens.com', '123456', @analista1, 2);

INSERT INTO preferencias_usuario
(idUsuario, temaClaro, evolucaoDemanda, mercadosDestaque, participacaoMercados, sazonalidadeTuristica, preferenciaTransporte, distribuicaoGeografica)
VALUES
(1, 1, 1, 1, 1, 1, 1, 1),
(2, 1, 1, 1, 1, 1, 1, 1),
(3, 1, 1, 1, 1, 1, 1, 1),
(4, 1, 1, 1, 1, 1, 1, 1),
(5, 1, 1, 1, 1, 1, 1, 1);
INSERT INTO permissao (idTela, idCargo)
SELECT t.idTela, c.idCargo
FROM cargo c
CROSS JOIN tela t
WHERE (c.cargo = 'Administrador' AND t.tela = 'Painel Administrativo')
   OR (c.cargo = 'Gerente' AND t.tela <> 'Painel Administrativo')
   OR (c.cargo = 'Analista' AND t.tela IN (
       'Visão Geral', 'Recomendações', 'Relatórios', 'Upload de Arquivos'
   ));
