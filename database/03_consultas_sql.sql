-- =========================================
-- AUTOMOTIONS
-- Consultas SQL
-- =========================================


-- 1. Listar todos os clientes

SELECT *
FROM clientes;


-- 2. Listar todos os veículos

SELECT *
FROM veiculos;


-- 3. Consultar veículos e seus proprietários

SELECT
    v.id,
    v.marca,
    v.modelo,
    v.ano,
    v.placa,
    c.nome AS proprietario
FROM veiculos v
INNER JOIN clientes c
    ON v.cliente_id = c.id;


-- 4. Consultar os agendamentos completos

SELECT
    a.id AS agendamento,
    c.nome AS cliente,
    v.marca,
    v.modelo,
    f.nome AS funcionario,
    s.nome AS servico,
    a.data_agendamento,
    a.hora_agendamento,
    a.status
FROM agendamentos a
INNER JOIN clientes c
    ON a.cliente_id = c.id
INNER JOIN veiculos v
    ON a.veiculo_id = v.id
INNER JOIN funcionarios f
    ON a.funcionario_id = f.id
INNER JOIN servicos s
    ON a.servico_id = s.id;


-- 5. Consultar ordens de serviço

SELECT
    os.id,
    c.nome AS cliente,
    v.modelo AS veiculo,
    f.nome AS funcionario,
    os.data_abertura,
    os.data_conclusao,
    os.valor_total,
    os.status
FROM ordens_servico os
INNER JOIN agendamentos a
    ON os.agendamento_id = a.id
INNER JOIN clientes c
    ON a.cliente_id = c.id
INNER JOIN veiculos v
    ON os.veiculo_id = v.id
INNER JOIN funcionarios f
    ON os.funcionario_id = f.id;


-- 6. Listar serviços por preço

SELECT
    nome,
    descricao,
    preco
FROM servicos
ORDER BY preco ASC;
