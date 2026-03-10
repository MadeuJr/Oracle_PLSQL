-- ##########################################################################
-- ##########################################################################
-- ##########################################################################

--                  TRABALHO BANCO DE DADOS 2 PARTE - 1

-- ##########################################################################
-- ##########################################################################
-- ##########################################################################

--                 AMADEU JOSE ANDRADE JUNIOR - SC301181X

-- CRIAÇÃO DO USUÁRIO AMADEU E GARANTIA DE PRIVILEGIOS 

ALTER SESSION SET "_ORACLE_SCRIPT"=TRUE;

CREATE USER AMADEU IDENTIFIED BY amadeu;

ALTER USER AMADEU QUOTA UNLIMITED ON USERS;

GRANT CREATE SESSION, CREATE TABLE, CREATE SEQUENCE, CREATE VIEW, CREATE MATERIALIZED VIEW TO AMADEU;

-- CASO NECESSARIO DROPAR USUÁRIO

-- DROP USER AMADEU CASCADE;

-- CRIAÇÃO DO USUARIO JOSE 

CREATE USER JOSE IDENTIFIED BY jose;

ALTER USER JOSE QUOTA UNLIMITED ON USERS;

-- GARANTIA DE PRIVILEGIOS

-- CRIAÇÃO DE SESSÃO

GRANT CREATE SESSION TO JOSE;

-- GARANTIA DE SELECT A TODAS AS TABELAS DO BANCO DE DADOS

GRANT SELECT ANY TABLE TO JOSE;

-- GARANTIA DE SELECT NAS DUAS TABELAS DO BANCO DE DADOS

GRANT INSERT, UPDATE, DELETE ON AMADEU.CLIENTE TO JOSE;
GRANT INSERT, UPDATE, DELETE ON AMADEU.TRANSACAO TO JOSE;

-- GARANTIA DE USO DA SEQUENCE QUE É USADA NA TABELA TRANSACAO DO USUARIO AMADEU

GRANT SELECT ON AMADEU.SEQ_ID_TRANSACAO TO JOSE;

-- GARANTIA DE SELECT NAS VIEWS

GRANT SELECT ON AMADEU.V_CLIENTES_MULTIPLOS_CONTAS TO JOSE;
GRANT SELECT ON AMADEU.V_CONTAGEM_TIPOS_CONTAS TO JOSE;
GRANT SELECT ON AMADEU.V_SALDO_TOTAL_CLIENTE TO JOSE;
GRANT SELECT ON AMADEU.V_TRANSACOES_RECENTES TO JOSE;
GRANT SELECT ON AMADEU.V_TRANSACOES_RECENTES_CLIENTE TO JOSE;

-- **********************************************************************************

-- REVOGAÇÃO DE PRIVILEGIOS

-- REVOGAÇÃO DELETE NAS TABELAS

REVOKE DELETE ON AMADEU.CLIENTE FROM JOSE;
REVOKE DELETE ON AMADEU.TRANSACAO FROM JOSE;


-- ##########################################################################
-- ##########################################################################
-- ##########################################################################

--                  TRABALHO BANCO DE DADOS 2 PARTE - 2

-- ##########################################################################
-- ##########################################################################
-- ##########################################################################

-- GARANTIA DE PRIVILÉGIOS PARA CRIAÇÃO DE FUNCTIONS, PROCEDURES, E TRIGGERS

GRANT CREATE PROCEDURE, CREATE TRIGGER TO AMADEU;