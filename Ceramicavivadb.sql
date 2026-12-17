-- =========================================================================
-- Contexto: Loja de cerâmica
-- =========================================================================

DROP DATABASE IF EXISTS CeramicaDB;
CREATE DATABASE IF NOT EXISTS CeramicaDB;
USE CeramicaDB;

-- PARTE 1: TABELA CATEGORIA
CREATE TABLE Categoria (

idCategoria INT UNSIGNED NOT NULL PRIMARY KEY,
Nome VARCHAR(125) NOT NULL,
Descricao VARCHAR(125),
Ativo BOOLEAN

);

-- PARTE 2: TABELA CLIENTE

CREATE TABLE Cliente (
    idCliente INT UNSIGNED NOT NULL PRIMARY KEY,
    Nome VARCHAR(125) NOT NULL,
    CPF_CNPJ VARCHAR(18) NOT NULL,
    Email VARCHAR(120),
    Telefone VARCHAR(20),
    DataCadastro DATE NOT NULL DEFAULT (CURRENT_DATE),

    CONSTRAINT uq_cliente_documento UNIQUE (CPF_CNPJ)
);

-- PARTE 3: TABELA DO PRODUTO
CREATE TABLE Produto (

  idProduto int UNSIGNED NOT NULL PRIMARY KEY,

  -- idCategoria (FK): Vai conectar as entidades
  -- Precisa ter EXATAMENTE o mesmo tipo de dado da origem (INT UNSIGNED).
  idCategoria INT UNSIGNED NOT NULL,
  
  -- Atributos
  Nome VARCHAR(125) NOT NULL,
  Estoque DECIMAL UNSIGNED,
  Preco DECIMAL (10,2) NOT NULL,
  Material VARCHAR(80),

  -- CONSTRAINT (Restrição de Integridade Referencial):
  -- O produto precisa estar em uma categoria
  CONSTRAINT fk_categoria
    FOREIGN KEY (idCategoria)
    REFERENCES Categoria(idCategoria)
);

-- PARTE 4: TABELA FORNECEDOR

CREATE TABLE Fornecedor (

    idFornecedor INT UNSIGNED NOT NULL PRIMARY KEY,
    Nome VARCHAR(125) NOT NULL,
    CNPJ VARCHAR(18) NOT NULL,
    Telefone VARCHAR(20),
    Email VARCHAR(120),
    Cidade VARCHAR(120) NOT NULL,

    CONSTRAINT uq_fornecedor_cnpj UNIQUE (CNPJ)
);

-- PARTE 5: FUNCIONARIO
CREATE TABLE Funcionario (
    idFuncionario INT UNSIGNED NOT NULL PRIMARY KEY,
    Nome VARCHAR(125) NOT NULL,
    CPF VARCHAR(14) NOT NULL,
    Cargo VARCHAR(80) NOT NULL,
    Salario DECIMAL(10,2) NOT NULL,
    DataAdmissao DATE NOT NULL,

    CONSTRAINT uq_funcionario_cpf UNIQUE (CPF),
    CONSTRAINT chk_funcionario_salario CHECK (Salario > 0)
);

-- PARTE 6: PEDIDO

CREATE TABLE Pedido (
    idPedido INT UNSIGNED NOT NULL PRIMARY KEY,
    idCliente INT UNSIGNED NOT NULL,
    idFuncionario INT UNSIGNED NOT NULL,
    DataPedido TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    StatusPedido VARCHAR(30) NOT NULL DEFAULT 'Pendente',
    ValorTotal DECIMAL(10,2) NOT NULL DEFAULT 0.00,

    CONSTRAINT fk_pedido_cliente
	FOREIGN KEY (idCliente) 
	REFERENCES Cliente(idCliente),
	CONSTRAINT fk_pedido_funcionario
	FOREIGN KEY (idFuncionario) REFERENCES Funcionario(idFuncionario),
    CONSTRAINT chk_pedido_valor_total CHECK (ValorTotal >= 0),
    CONSTRAINT chk_pedido_status CHECK (
        StatusPedido IN ('Pendente', 'Em Preparacao', 'Enviado', 'Concluido', 'Cancelado')
    )
);

-- PARTE 7: ITEM DO PEDIDO

CREATE TABLE ItemPedido (
    idItemPedido INT UNSIGNED NOT NULL PRIMARY KEY,
    idPedido INT UNSIGNED NOT NULL,
    idProduto INT UNSIGNED NOT NULL,
    Quantidade DECIMAL(10,2) NOT NULL,
    PrecoUnidade DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_itempedido_pedido
        FOREIGN KEY (idPedido) REFERENCES Pedido(idPedido),
    CONSTRAINT fk_itempedido_produto
        FOREIGN KEY (idProduto) REFERENCES Produto(idProduto),
    CONSTRAINT uq_itempedido_pedido_produto UNIQUE (idPedido, idProduto),
    CONSTRAINT chk_itempedido_quantidade CHECK (Quantidade > 0),
    CONSTRAINT chk_itempedido_preco_unidade CHECK (PrecoUnidade >= 0)
);

-- PARTE 8: PAGAMENTO

CREATE TABLE Pagamento (
    idPagamento INT UNSIGNED NOT NULL PRIMARY KEY,
    idPedido INT UNSIGNED NOT NULL,
    FormaPagamento VARCHAR(40) NOT NULL,
    ValorPago DECIMAL(10,2) NOT NULL,
    DataPagamento TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    StatusPagamento VARCHAR(30) NOT NULL DEFAULT 'Aguardando',

    CONSTRAINT fk_pagamento_pedido
        FOREIGN KEY (idPedido) REFERENCES Pedido(idPedido),
    CONSTRAINT chk_pagamento_valor CHECK (ValorPago > 0),
    CONSTRAINT chk_pagamento_forma CHECK (
        FormaPagamento IN ('Pix', 'Cartao Credito', 'Cartao Debito', 'Boleto', 'Dinheiro')
    ),
    CONSTRAINT chk_pagamento_status CHECK (
        StatusPagamento IN ('Aguardando', 'Pago', 'Estornado', 'Recusado')
    )
);

-- ============================================================
-- EVOLUCAO DA ESTRUTURA (ALTER TABLE)
-- ============================================================

-- Regra de negocio: Registrar observacoes de producao/entrega nos pedidos
-- sem quebrar registros antigos usando DEFAULT.
ALTER TABLE Pedido
    ADD COLUMN Observacao VARCHAR(200) NOT NULL DEFAULT 'Sem observacoes';

-- Regra de negocio: Controlar se o cliente esta ativo e ampliar Email para
-- suportar enderecos maiores.
ALTER TABLE Cliente
    ADD COLUMN Ativo BOOLEAN NOT NULL DEFAULT TRUE,
    MODIFY COLUMN Email VARCHAR(160);
