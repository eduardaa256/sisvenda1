--tabela usuarios--
CREATE TABLE if NOT EXISTS usuarios (
ID INTERGER PRIMARY KEY AUTOINCREMENT,
nome TEXT NOT NULL,
USUARIO TEXT NOT NULL UNIQUE,
SENHA HASH TEXT NOT NULL,
CARGO TEXT NOT NULL CHECK (cargo IN ('adiministrador','usuario')),
ativo INTERGER NOT NULL DEFAULT 1,
criado_em TIMEDTAMP DEFAULT CURRENT_TIMESTAMP,
); 

--tabela produtos--
CREATE TABLE if NOT EXISTS produtos (
id INTERGER PRIMARY KEY UNIQUE,
codigo_barras TEXT NULL UNIQUE,
nome  TEXT NOT NULL,
preco_custo REAL NOT NULL DEFAULT 0,0,
preco_venda REAL NOT NULL DEFAULT 0,0,
estoque INTERGER NOT NULL DEFAULT 0,
ativo INTERGER NOT NULL DEFAULT 1,
criado_em  TIMEDTAMP DEFAULT CURRENT_TIMESTAMP
);

--TABELA VENDAS--
CREATE TABLE IF NOT EXISTS vendas (
id INTERGER PRIMARY KEY AUTOINCREMENT,
data_vendas TIMEDTAMP DEFAULT CURRENT_TIMESTAMP,
usuario_id INTERGER NOT NULL,
total REAL NOT NULL DEFAULT 0.0, -- total  da venda 
forma_pagamento  TEXT  NOT NULL DEFAULT 'dinheiro',
FOREIGN KEY (usuario_id) REFERENCES usuario(id) --chave estrangeira 
);

CREATE table if not EXISTS itens_vendas (
id INTERGER PRIMARY KEY AUTOINCREMENT
vendas_id INTERGER NOT NULL,
produtos_id INTERGER NOT NULL,
quatidade_id INTERGER NOT NUL,L
preco_unitario REAL NOT NULL,
FOREIGN KEY (vendas_id) REFERENCES vendas(id) ON DELETE CASCADE,--chave estrageira para tabela vendas--
FOREIGN KEY (produtos_id) REFERENCES produtos(id) --chave estrageira para a tabela produtos--
);

