-- =========================================
-- AUTOMOTIONS
-- Atualização e exclusão de registros
-- =========================================


-- 1. ATUALIZAR O TELEFONE DE UM CLIENTE

UPDATE clientes
SET telefone = '(11) 98888-7777'
WHERE id = 1;


-- 2. ATUALIZAR O PREÇO DE UM SERVIÇO

UPDATE servicos
SET preco = 200.00
WHERE id = 1;


-- 3. ATUALIZAR O STATUS DE UM AGENDAMENTO

UPDATE agendamentos
SET status = 'Concluído'
WHERE id = 1;


-- 4. ATUALIZAR UMA ORDEM DE SERVIÇO

UPDATE ordens_servico
SET
    status = 'Concluída',
    data_conclusao = '2026-12-10'
WHERE id = 1;


-- 5. EXCLUIR UM AGENDAMENTO ESPECÍFICO

-- ATENÇÃO: execute somente se tiver certeza
-- de que o registro pode ser removido.

DELETE FROM agendamentos
WHERE id = 6;
