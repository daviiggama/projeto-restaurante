-- Bancos do laboratório: SOAP e REST são independentes.
CREATE DATABASE IF NOT EXISTS restaurante_soap
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

CREATE DATABASE IF NOT EXISTS restaurante_rest
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Substitua SUA_SENHA_SEGURA por uma senha própria; não versione a senha real.
CREATE USER 'restaurante'@'localhost'
IDENTIFIED BY 'SUA_SENHA_SEGURA';

GRANT SELECT, INSERT, UPDATE, DELETE,
CREATE, ALTER, INDEX, REFERENCES
ON restaurante_soap.*
TO 'restaurante'@'localhost';

GRANT SELECT, INSERT, UPDATE, DELETE,
CREATE, ALTER, INDEX, REFERENCES
ON restaurante_rest.*
TO 'restaurante'@'localhost';

-- Conferência.
SHOW DATABASES;
SHOW GRANTS FOR 'restaurante'@'localhost';
