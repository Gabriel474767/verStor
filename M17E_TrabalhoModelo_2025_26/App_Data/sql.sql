create table utilizadores (
	username nvarchar(100) primary key identity(1,1),
	nome varchar(100) not null,
	email varchar(100) not null,
	perfil varchar(15) not null,
	pass varchar(100) not null,
	token nvarchar(500) null
);

create table animais (
	id int identity primary key,
	nome nvarchar(100) not null,
	especie nvarchar(100) not null,
	topologia varchar(100) check(topologia in ('Cães','Gatos','Répteis','Peixes')) not null,
	idade int not null,
	preco decimal(10, 2) not null
);

create table acessorios (
	ean nchar(13) primary key,
	nome nvarchar(100) not null,
	preco decimal (10, 2) not null,
	tipo varchar(100) not null
	);

create table compras (
    id int identity(1,1) primary key,
    data_compra date default(getdate()) not null,
    total float(53)  not null,
    id_cliente  nvarchar (100) not null references utilizadores(username),
    finalizada bit default ((0)) not null,
    estado varchar (20) default ('Espera confirmação') null,
);

create table produtos_compra (
    id int identity (1, 1) primary key,
    id_compra  int not null,
    ean nchar (13) not null references acessorios(ean),
    quantidade int not null,
    preco float (53) not null,
    foreign key (id_Compra) references Compras (Id) on delete cascade
);

INSERT INTO UTILIZADORES(NOME,EMAIL,PASS,PERFIL)
VALUES ('admin','admin@pet.com',HASHBYTES('SHA2_512','12345'),0)

-- DROP TABLE produto_compra, compras, acessorios, animais, utilizadores