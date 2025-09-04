CREATE DATABASE ProvadorVirtual0;
USE ProvadorVirtual0

CREATE TABLE Usuarios(
    id INT PRIMARY KEY IDENTITY(1,1),
    Nome VARCHAR(255) NOT NULL,
    Email VARCHAR(255) UNIQUE NOT NULL,
    Telefone VARCHAR(20)
);

CREATE TABLE Categoria(
    id INT PRIMARY KEY IDENTITY(1,1),
    nome VARCHAR(255) NOT NULL
);

CREATE TABLE Marca(
    id INT PRIMARY KEY IDENTITY(1,1),
    nome VARCHAR(255) NOT NULL,
    descricao TEXT
);

CREATE TABLE Produtos(
    id INT PRIMARY KEY IDENTITY(1,1),
    Nome VARCHAR(255) NOT NULL,
    Descricao TEXT,
    Preco DECIMAL(10,2) NOT NULL,
    Categoria_id INT NOT NULL,
    Marca_id INT NOT NULL,
    Material VARCHAR(255),
    CONSTRAINT FK_Produtos_Categoria FOREIGN KEY (Categoria_id) REFERENCES Categoria(id),
    CONSTRAINT FK_Produtos_Marca FOREIGN KEY (Marca_id) REFERENCES Marca(id)
);


CREATE TABLE FeedbackUsuario(
    id INT PRIMARY KEY IDENTITY(1,1),
    Usuario_id INT NOT NULL,
    Tipo VARCHAR(50), 
    Mensagem TEXT NOT NULL,
    Origem VARCHAR(30), 
    Criado_em DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Feedback_Usuario FOREIGN KEY (Usuario_id) REFERENCES Usuarios(id)
);

CREATE TABLE InteracoesProvador(
    id INT PRIMARY KEY IDENTITY(1,1),
    Usuario_id INT NOT NULL,
    Produto_id INT NOT NULL,
    Tamanho VARCHAR(10),
    Cor VARCHAR(30),
    Feedback_ajuste TEXT,
    Curtido BIT,
    Criado_em DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Provador_Usuario FOREIGN KEY (Usuario_id) REFERENCES Usuarios(id),
    CONSTRAINT FK_Provador_Produto FOREIGN KEY (Produto_id) REFERENCES Produtos(id)
);


CREATE TABLE Pedidos(
    id INT PRIMARY KEY IDENTITY(1,1),
    Usuario_id INT NOT NULL,
    Status VARCHAR(30) DEFAULT 'Pendente', -- Ex: Pendente, Enviado, Entregue
    Total DECIMAL(10,2),
    Data_pedido DATETIME DEFAULT GETDATE(),
    Rastreamento VARCHAR(100),
    CONSTRAINT FK_Pedidos_Usuario FOREIGN KEY (Usuario_id) REFERENCES Usuarios(id)
);


CREATE TABLE ItensPedido (
    id INT PRIMARY KEY IDENTITY(1,1),
    Pedido_id INT NOT NULL,
    Produto_id INT NOT NULL,
    Quantidade INT NOT NULL,
    Preco_unitario DECIMAL(10,2) NOT NULL,
    Tamanho VARCHAR(10),
    Cor VARCHAR(30),
    CONSTRAINT FK_ItensPedido_Pedido FOREIGN KEY (Pedido_id) REFERENCES Pedidos(id),
    CONSTRAINT FK_ItensPedido_Produto FOREIGN KEY (Produto_id) REFERENCES Produtos(id)
);


CREATE TABLE AvaliacoesProdutos(
    id INT PRIMARY KEY IDENTITY(1,1),
    Usuario_id INT NOT NULL,
    Produto_id INT NOT NULL,
    Nota INT NOT NULL CHECK (Nota BETWEEN 1 AND 5),
    Comentario TEXT,
    Data_Avaliacao DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Avaliacoes_Usuario FOREIGN KEY (Usuario_id) REFERENCES Usuarios(id),
    CONSTRAINT FK_Avaliacoes_Produto FOREIGN KEY (Produto_id) REFERENCES Produtos(id)
);



INSERT INTO Usuarios (Nome, Email, Telefone) VALUES 
('João Silva', 'joao@email.com', '68999998888'),
('Maria Souza', 'maria@email.com', '68988887777'),
('Carlos Pereira', 'carlos@email.com', '68977776666');

INSERT INTO Categoria (nome) VALUES 
('Camisas'),
('Calças'),
('Vestidos');


INSERT INTO Marca (nome, descricao) VALUES 
('EcoWear', 'Moda sustentável brasileira'),
('VerdeFashion', 'Marca ecológica do Norte');


INSERT INTO Produtos (Nome, Descricao, Preco, Categoria_id, Marca_id, Material) VALUES
('Camisa Orgânica Masculina', '100% algodão orgânico', 129.90, 1, 1, 'Algodão'),
('Calça de Linho Feminina', 'Leve e sustentável', 179.50, 2, 2, 'Linho'),
('Vestido Midi Floral', 'Vestido elegante com estampa floral', 219.90, 3, 2, 'Viscose');


INSERT INTO Pedidos (Usuario_id, Status, Total, Rastreamento) VALUES
(1, 'Pendente', 129.90, 'R123456789BR'),
(2, 'Enviado', 219.90, 'R987654321BR');


INSERT INTO ItensPedido (Pedido_id, Produto_id, Quantidade, Preco_unitario, Tamanho, Cor) VALUES
(1, 1, 1, 129.90, 'M', 'Branco'),
(2, 3, 1, 219.90, 'P', 'Azul');


INSERT INTO AvaliacoesProdutos (Usuario_id, Produto_id, Nota, Comentario) VALUES
(1, 1, 5, 'Excelente qualidade e caimento perfeito!'),
(2, 3, 4, 'Muito bonito, mas a cor poderia ser mais viva.'),
(3, 2, 3, 'Material confortável, mas achei o tamanho um pouco grande.');


DECLARE @Produto_ID INT;

SELECT @Produto_ID = id FROM Produtos WHERE Nome = '';

-- Declarando a variável escalar
DECLARE @Produtoid INT;

-- Atribuindo o ID do produto "Blusa de Linho" à variável
SELECT @Produto_id = id FROM Produtos WHERE Nome = 'Blusa de Linho';

-- Atualizando o estoque (ex: tabela VariacoesProduto)
UPDATE ItensPedido
SET Quantidade = Quantidade + 10
WHERE Produto_id = @Produto_id AND Tamanho = 'M';
