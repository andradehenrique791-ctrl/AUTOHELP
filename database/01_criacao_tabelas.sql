-- =========================================
-- AUTOMOTIONS
-- Banco de dados para oficinas mecânicas
-- =========================================


-- 1. TABELA DE CLIENTES

CREATE TABLE clientes (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150),
    telefone VARCHAR(20)
);


-- 2. TABELA DE VEICULOS

CREATE TABLE veiculos (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    ano INTEGER,
    placa VARCHAR(10) UNIQUE NOT NULL,
    cliente_id INTEGER NOT NULL,

    CONSTRAINT fk_cliente
        FOREIGN KEY (cliente_id)
        REFERENCES clientes(id)
);


-- 3. TABELA DE FUNCIONARIOS

CREATE TABLE funcionarios (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50) NOT NULL,
    email VARCHAR(150),
    telefone VARCHAR(20)
);


-- 4. TABELA DE SERVICOS

CREATE TABLE servicos (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    preco NUMERIC(10,2) NOT NULL,
    duracao_minutos INTEGER
);


-- 5. TABELA DE AGENDAMENTOS

CREATE TABLE agendamentos (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    cliente_id INTEGER NOT NULL,
    veiculo_id INTEGER NOT NULL,
    funcionario_id INTEGER NOT NULL,
    servico_id INTEGER NOT NULL,
    data_agendamento DATE NOT NULL,
    hora_agendamento TIME NOT NULL,
    status VARCHAR(30) DEFAULT 'Agendado',

    CONSTRAINT fk_agendamento_cliente
        FOREIGN KEY (cliente_id)
        REFERENCES clientes(id),

    CONSTRAINT fk_agendamento_veiculo
        FOREIGN KEY (veiculo_id)
        REFERENCES veiculos(id),

    CONSTRAINT fk_agendamento_funcionario
        FOREIGN KEY (funcionario_id)
        REFERENCES funcionarios(id),

    CONSTRAINT fk_agendamento_servico
        FOREIGN KEY (servico_id)
        REFERENCES servicos(id)
);


-- 6. TABELA DE ORDENS DE SERVICO

CREATE TABLE ordens_servico (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    agendamento_id INTEGER,
    veiculo_id INTEGER NOT NULL,
    funcionario_id INTEGER NOT NULL,
    data_abertura DATE NOT NULL,
    data_conclusao DATE,
    valor_total NUMERIC(10,2) NOT NULL,
    status VARCHAR(30) DEFAULT 'Aberta',

    CONSTRAINT fk_os_agendamento
        FOREIGN KEY (agendamento_id)
        REFERENCES agendamentos(id),

    CONSTRAINT fk_os_veiculo
        FOREIGN KEY (veiculo_id)
        REFERENCES veiculos(id),

    CONSTRAINT fk_os_funcionario
        FOREIGN KEY (funcionario_id)
        REFERENCES funcionarios(id)
);
