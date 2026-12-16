-- SCRIPT DML - CERAMICA VIVA

USE CeramicaDB;

-- Cenário 1 — Categorias, fornecedores e funcionarios:
-- A equipe da Cerâmica Viva cadastrou os
-- primeiros fornecedores de argila, esmaltes e embalagens, contratou a equipe inicial,
-- definiu as categorias e registrou o estoque inicial
-- de peças cerâmicas.

INSERT INTO Categoria (idCategoria, Nome, Descricao, Ativo) VALUES
(1, 'Utensílios de Mesa', 'Pratos, tigelas e peças para o dia a dia à mesa', TRUE),
(2, 'Decoração e Vasos', 'Vasos e peças decorativas para ambientes internos', TRUE),
(3, 'Linha Cafeteria', 'Canecas e peças voltadas para café e chá', TRUE),
(4, 'Peças Esculturais', 'Obras autorais e esculturas em cerâmica', TRUE),
(5, 'Conjuntos Especiais', 'Kits completos e conjuntos para presentear ou encomenda', TRUE);

INSERT INTO Fornecedor (idFornecedor, Nome, CNPJ, Telefone, Email, Cidade) VALUES
(1, 'Argilas do Potengi Ltda', '12.345.678/0001-01', '(84) 3221-1010', 'contato@argilaspotengi.com.br', 'Natal'),
(2, 'Esmaltes & Pigmentos Nordeste ME', '23.456.789/0001-02', '(84) 3222-2020', 'vendas@esmaltesne.com.br', 'Parnamirim'),
(3, 'Embalagens Seguras Cerâmica Ltda', '34.567.890/0001-03', '(84) 3223-3030', 'comercial@embalagenceramica.com.br', 'Macaíba'),
(4, 'Fornos e Ferramentas Artesanais SA', '45.678.901/0001-04', '(84) 3224-4040', 'suporte@fornosartesanais.com.br', 'Natal'),
(5, 'Barro & Arte Suprimentos Ltda', '56.789.012/0001-05', '(84) 3225-5050', 'atendimento@barroearte.com.br', 'São José de Mipibu');

INSERT INTO Funcionario (idFuncionario, Nome, CPF, Cargo, Salario, DataAdmissao) VALUES
(1, 'Anna Fernanda', '111.222.333-44', 'Gerente de Produção', 4200.00, '2026-01-10'),
(2, 'Sergio Rubens', '222.333.444-55', 'Ceramista Sênior', 3100.00, '2026-01-12'),
(3, 'Wesley Alves', '333.444.555-66', 'Atendente e Vendas', 2200.00, '2026-01-15'),
(4, 'Irene Flores', '444.555.666-77', 'Controle de Qualidade', 2650.00, '2026-01-18'),
(5, 'Julieta Domingos', '555.666.777-88', 'Expedição e Logística', 2100.00, '2026-01-20');

INSERT INTO Produto (idProduto, idCategoria, Nome, Estoque, Preco, Material) VALUES
(1, 3, 'Caneca Artesanal Terracota 300ml', 45, 48.00, 'Argila refratária esmaltada'),
(2, 2, 'Vaso Solitário Fosco Areia', 25, 85.00, 'Grés de alta temperatura'),
(3, 1, 'Prato Raso Orgânico Branco Neve', 60, 54.00, 'Cerâmica branca vitrificada'),
(4, 1, 'Tigela Bowl Boho Verde Oliva', 40, 42.00, 'Argila vermelha esmaltada'),
(5, 5, 'Conjunto Café da Manhã 6 Peças', 15, 260.00, 'Grés esmaltado');


-- Cenário 2 — Chegada dos primeiros clientes e cadastros:
-- Na semana de abertura da loja física e do catálogo digital, cinco clientes
-- realizaram seus cadastros para comprar peças artesanais e encomendas especiais.

INSERT INTO Cliente (idCliente, Nome, CPF_CNPJ, Email, Telefone, DataCadastro) VALUES
(1, 'João José Filipy', '123.456.789-10', 'filipy.jo@gmail.com', '(84) 9002-8922', '2026-02-01'),
(2, 'Mario Souza', '234.567.890-11', 'marisouza8@gmail.com', '(84) 99102-1102', '2026-02-01'),
(3, 'Karlo Vitor Da Silva', '67.890.123/0001-06', 'karlovivi@gmail.com.br', '(84) 99103-1103', '2026-02-02'),
(4, 'Miriam Fortaleza', '345.678.901-12', 'miriam572@gmail.com', '(84) 99104-1104', '2026-02-03'),
(5, 'Aline Amorim', '456.789.012-13', 'alineee00@gmail.com', '(84) 99105-1105', '2026-02-04');


-- Cenário 3 — Primeiros Pedidos, Itens Vendidos e Pagamentos:
-- Rapidamente, os clientes fizeram pedidos atendidos pela
-- equipe de vendas, registrando os itens de cada pedido e seus pagamentos.

INSERT INTO Pedido (idPedido, idCliente, idFuncionario, DataPedido, StatusPedido, ValorTotal) VALUES
(1, 1, 3, '2026-02-02 10:11:00', 'Concluido', 96.00),
(2, 2, 3, '2026-02-02 15:48:00', 'Concluido', 85.00),
(3, 3, 1, '2026-02-03 11:20:00', 'Em Preparacao', 540.00),
(4, 4, 3, '2026-02-04 14:05:00', 'Enviado', 84.00),
(5, 5, 3, '2026-02-04 17:00:00', 'Pendente', 260.00);

INSERT INTO ItemPedido (idItemPedido, idPedido, idProduto, Quantidade, PrecoUnidade) VALUES
(1, 1, 1, 2, 48.00),
(2, 2, 2, 1, 85.00),
(3, 3, 3, 10, 54.00),
(4, 4, 4, 2, 42.00),
(5, 5, 5, 1, 260.00);

INSERT INTO Pagamento (idPagamento, idPedido, FormaPagamento, ValorPago, DataPagamento, StatusPagamento) VALUES
(1, 1, 'Pix', 96.00, '2026-02-02 10:18:00', 'Pago'),
(2, 2, 'Cartao Debito', 85.00, '2026-02-02 15:42:00', 'Pago'),
(3, 3, 'Boleto', 540.00, '2026-02-03 11:25:00', 'Pago'),
(4, 4, 'Cartao Credito', 84.00, '2026-02-04 14:08:00', 'Pago'),
(5, 5, 'Pix', 260.00, '2026-02-04 17:32:00', 'Aguardando');

-- Cenario X:
-- Ajuste de 8 registos distintos em 3 tabelas (Cliente, Pedido e ItemPedido),

-- 1) Clientes com dados de contacto/estado atualizados na auditoria
UPDATE Cliente
SET Email = 'filipy.jo@email.com', Ativo = TRUE
WHERE idCliente = 1;

UPDATE Cliente
SET Telefone = '(84) 99102-8899'
WHERE idCliente = 2;

UPDATE Cliente
SET Email = 'karlovivi@gmail.com.br'
WHERE idCliente = 3;

-- 2) Pedidos com status e observacao atualizados no acompanhamento operacional
UPDATE Pedido
SET StatusPedido = 'Concluido', Observacao = 'Entregue e conferido na loja'
WHERE idPedido = 4;

UPDATE Pedido
SET StatusPedido = 'Em Preparacao', Observacao = 'Aguardar confirmacao do Pix'
WHERE idPedido = 5;

UPDATE Pedido
SET Observacao = 'Encomenda corporativa com embalagem reforçada'
WHERE idPedido = 3;

-- 3) Itens de pedido com preco unitario ajustado apos conferencia de tabela
UPDATE ItemPedido
SET PrecoUnitario = 46.00
WHERE idItemPedido = 1;

UPDATE ItemPedido
SET PrecoUnitario = 82.00
WHERE idItemPedido = 2;

-- Cenario Y:
-- Remocao de 3 registos invalidos/de teste apos auditoria de dependencias.
-- Exemplo: remocao de um registo em Cliente (sem pedidos associados) e de
-- registros de teste/duplicados.

-- Exemplo 1 (cliente de teste/cadastro duplicado)
DELETE FROM Cliente
WHERE idCliente = 5;

-- Exemplo 2 (caso algum pedido/pagamento de teste exista):
-- DELETE FROM Pagamento WHERE idPedido = 99;
-- DELETE FROM ItemPedido WHERE idPedido = 99;
-- DELETE FROM Pedido WHERE idPedido = 99;