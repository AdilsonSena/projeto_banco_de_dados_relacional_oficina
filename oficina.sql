CREATE DATABASE IF NOT EXISTS oficina;

USE oficina;

CREATE TABLE Cliente (
    id_cliente INT PRIMARY KEY,
    nome VARCHAR(100),
    email VARCHAR(100),
    telefone VARCHAR(15),
    endereco VARCHAR(255)
);

CREATE TABLE Veiculo (
    id_veiculo INT PRIMARY KEY,
    modelo VARCHAR(100),
    placa VARCHAR(10),
    id_cliente INT,
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);

CREATE TABLE Funcionario (
    id_funcionario INT PRIMARY KEY,
    nome VARCHAR(100),
    cargo VARCHAR(50),
    salario DECIMAL(10, 2)
);

CREATE TABLE Servico (
    id_servico INT PRIMARY KEY,
    nome_servico VARCHAR(100),
    descricao TEXT,
    preco DECIMAL(10, 2)
);

CREATE TABLE Ordem_Servico (
    id_os INT PRIMARY KEY,
    id_cliente INT,
    id_funcionario INT,
    data_abertura DATE,
    data_fechamento DATE,
    status VARCHAR(50),
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
    FOREIGN KEY (id_funcionario) REFERENCES Funcionario(id_funcionario)
);

CREATE TABLE Itens_Ordem_Servico (
    id_os INT,
    id_servico INT,
    quantidade INT,
    valor_total DECIMAL(10, 2),
    PRIMARY KEY (id_os, id_servico),
    FOREIGN KEY (id_os) REFERENCES Ordem_Servico(id_os),
    FOREIGN KEY (id_servico) REFERENCES Servico(id_servico)
);

-- Inserção de Dados para Testes:

-- Inserir clientes
INSERT INTO Cliente (id_cliente, nome, email, telefone, endereco) 
VALUES (1, 'João Silva', 'joao@email.com', '123456789', 'Rua A, 123');

-- Inserir veículos
INSERT INTO Veiculo (id_veiculo, modelo, placa, id_cliente) 
VALUES (1, 'Fusca', 'ABC1234', 1);

-- Inserir funcionários
INSERT INTO Funcionario (id_funcionario, nome, cargo, salario) 
VALUES (1, 'Carlos Souza', 'Mecânico', 1500.00);

-- Inserir serviços
INSERT INTO Servico (id_servico, nome_servico, descricao, preco) 
VALUES (1, 'Troca de óleo', 'Troca de óleo do motor', 50.00);

-- Inserir ordem de serviço
INSERT INTO Ordem_Servico (id_os, id_cliente, id_funcionario, data_abertura, data_fechamento, status) 
VALUES (1, 1, 1, '2025-08-15', '2025-08-16', 'Finalizada');

-- Inserir itens de ordem de serviço
INSERT INTO Itens_Ordem_Servico (id_os, id_servico, quantidade, valor_total) 
VALUES (1, 1, 1, 50.00);

-- Recuperações simples com SELECT

-- Selecionar todos os clientes
SELECT * FROM Cliente;

-- Filtros com WHERE
-- Buscar ordens de serviço que estão pendentes
SELECT * FROM Ordem_Servico 
WHERE status = 'Pendente';

-- Calcular o total pago por um cliente baseado nos itens de ordem de serviço
SELECT o.id_cliente, SUM(i.valor_total) AS total_pago
FROM Ordem_Servico o
JOIN Itens_Ordem_Servico i ON o.id_os = i.id_os
GROUP BY o.id_cliente;

-- Listar funcionários ordenados pelo salário em ordem decrescente
SELECT * FROM Funcionario
ORDER BY salario DESC;

-- Buscar clientes que têm um total de serviços superior a R$ 100,00
SELECT o.id_cliente, SUM(i.valor_total) AS total_pago
FROM Ordem_Servico o
JOIN Itens_Ordem_Servico i ON o.id_os = i.id_os
GROUP BY o.id_cliente
HAVING SUM(i.valor_total) > 100;

-- Junção entre tabelas para uma visão mais complexa
-- Listar todos os serviços feitos em uma ordem de serviço, com o nome do cliente e funcionário
SELECT c.nome AS cliente, f.nome AS funcionario, s.nome_servico, i.quantidade, i.valor_total
FROM Itens_Ordem_Servico i
JOIN Ordem_Servico o ON i.id_os = o.id_os
JOIN Cliente c ON o.id_cliente = c.id_cliente
JOIN Funcionario f ON o.id_funcionario = f.id_funcionario
JOIN Servico s ON i.id_servico = s.id_servico
WHERE o.status = 'Finalizada';
