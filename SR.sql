CREATE DATABASE IF NOT EXISTS ReservasDB;
USE ReservasDB;



CREATE TABLE Eventos (
    EventoID INT AUTO_INCREMENT PRIMARY KEY,
    NomeEvento VARCHAR(150) NOT NULL,
    CapacidadeTotal INT NOT NULL,
    BilhetesDisponiveis INT NOT NULL,
    DataEvento DATE NOT NULL,
    Local VARCHAR(200)
);

CREATE TABLE Participantes (
    ParticipanteID INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(120) NOT NULL,
    Email VARCHAR(120) NOT NULL UNIQUE,
    Telefone VARCHAR(20)
);


CREATE TABLE Reservas (
    ReservaID INT AUTO_INCREMENT PRIMARY KEY,
    EventoID INT NOT NULL,
    ParticipanteID INT NOT NULL,
    NomeEvento VARCHAR(150),
    Quantidade INT NOT NULL,
    DataReserva DATETIME DEFAULT CURRENT_TIMESTAMP,
    Estado ENUM('Activa','Cancelada') DEFAULT 'Activa',

    FOREIGN KEY (EventoID)
        REFERENCES Eventos(EventoID),

    FOREIGN KEY (ParticipanteID)
        REFERENCES Participantes(ParticipanteID)
);

show tables;


INSERT INTO Eventos
(NomeEvento, CapacidadeTotal, BilhetesDisponiveis, DataEvento, Local)
VALUES
('Concerto de Jazz',500,500,'2025-08-10','Sala Luanda'),
('Conferencia Tech Angola',300,300,'2025-09-05','Centro de Convencoes'),
('Festival de Musica Urbana',1000,1000,'2025-10-15','Estadio da Cidadela'),
('Exposicao de Arte Moderna',200,200,'2025-07-20','Museu Nacional'),
('Workshop de Programacao',80,80,'2025-08-25','Instituto Tecnologico');

SELECT * FROM Eventos;

INSERT INTO Participantes
(Nome,Email,Telefone)
VALUES
('Ana Beatriz Ferreira','ana@email.com','923000001'),
('Carlos Silva','carlos@email.com','923000002'),
('Diana Costa','diana@email.com','923000003'),
('Eduardo Pinto','eduardo@email.com','923000004'),
('Eduardo Santos','eduardosantos@email.com','923044004'),
('Fatima Kuanda','fatima@email.com','923000005');

INSERT INTO Reservas
(EventoID, ParticipanteID, NomeEvento, Quantidade)
VALUES
(1,1,'Concerto de Jazz',2),
(1,2,'Concerto de Jazz',1),
(2,3,'Conferencia Tech Angola',3),
(3,4,'Festival de Musica Urbana',5);

UPDATE Eventos
SET BilhetesDisponiveis = 497
WHERE EventoID = 1;

UPDATE Eventos
SET BilhetesDisponiveis = 297
WHERE EventoID = 2;

UPDATE Eventos
SET BilhetesDisponiveis = 995
WHERE EventoID = 3;

SELECT * FROM Eventos;

