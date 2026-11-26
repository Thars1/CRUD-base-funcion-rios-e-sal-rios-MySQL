
CREATE SCHEMA `empresa`;
USE empresa;

CREATE TABLE Funcionarios(
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
cargo VARCHAR(100) NOT NULL
);

CREATE TABLE SALARIOS(
id INT AUTO_INCREMENT PRIMARY KEY,
funcionario_id INT NULL,
salario DECIMAL (10,2),
data_pagamento DATE NULL,
FOREIGN KEY (funcionario_id) REFERENCES Funcionarios(id)
	ON DELETE CASCADE
    ON UPDATE CASCADE
);

INSERT INTO Funcionarios (nome,cargo)
VALUES ("Bruno","Gerente"), ("Daniel", "Analista de Sistemas"), ("Maria", "Desenvolvedor"),
("Tharsis", "Desenvolvedor"), ("Gustavo","Desenvolvedor" );

INSERT INTO salarios(funcionario_id,salario, data_pagamento)
VALUES (1,5000.00, '2026-11-01'),(2,10000.00, '2026-11-20'),(3,3500.00, '2026-11-26'),(4,4500.00, '2026-11-25')
,(5,3000.00, '2026-11-05');

UPDATE salarios 
set salario = 7500.00
WHERE funcionario_id = 1;

DELETE FROM funcionarios
WHERE id in (5);

SELECT funcionarios.id, funcionarios.nome, salarios.salario
FROM funcionarios
RIGHT JOIN salarios
ON funcionarios.id = salarios.funcionario_id;

SELECT funcionarios.cargo,  AVG(salarios.salario) AS media_salario_por_cargo
from funcionarios
INNER JOIN salarios on  funcionarios.id = salarios.funcionario_id
GROUP BY cargo;
 

SELECT *
FROM funcionarios
RIGHT JOIN salarios
ON funcionarios.id = salarios.funcionario_id;