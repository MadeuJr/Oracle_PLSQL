### Banco de Dados 2 - Oracle PLSQL

Este repositório destina-se a expor o trabalho feito na matéria de banco de dados 2 no Curso de Analise e Desenvolvimento de Sistemas.

O trabalho foi dividido em duas partes. A primeira é voltada para a criação do bando de dados e a realização de algumas consultas. A segunda tem o intuito de se criar comando PLSQL para poder melhorar o banco de dados.

Nesta matéria tivemos um aprofundamento na linguagem SQL da Oracle com consultas mais aprofundadas e também na linguem de programação PLSQL.

Foi-se pedido um contexto para o banco de dados que iriamos criar e daí criarmos o Diagrama Entidade-Relacionamento, modelo relacional e o Banco de dados em si. no Usuário SYSTEM criei dois usuários chamados AMADEU e JOSE onde o primeiro é o proprietário das Tabelas e Views e o segundo pode realizar SELECT em todas as tabelas do Usuário AMADEU, fazer INSERT, UPDATE e DELETE em duas tabelas, pode usar a SEQUENCE criada pelo usuário AMADEU e fazer SELECT nas Views do mesmo.

### CONTEXTO

Após consultoria com uma empresa especializada, o Banco Unity solicitou o desenvolvimento de um projeto de banco de dados para receber seus clientes e colaboradores. Cada cliente para poder abrir uma conta terá cadastrado seus principais dados sendo eles: CPF, nome, sexo, seu endereço, um ou mais e-mails e um ou mais telefones. Finalizado seu cadastro, cada cliente poderá abrir uma ou mais contas. Uma conta pode ser conta corrente, que pode enviar e receber o saldo disponível e conta poupança que só pode receber transferências e realizar saques.

A identificação de uma conta é composta da junção de um número de conta e número de agência. Duas contas podem ter o mesmo número de conta mas devem ser de agências diferentes, bem como uma duas contas podem ter o mesmo número de agência mas devem ter números de conta diferentes.

As agências, que estão localizadas em diversos lugares do Brasil, terão diversos funcionários e um gerente que comanda para cada uma. E por fim temos a as transações que cada conta realizará, elas deverão ser cadastradas com o número de conta e agência que irá realizar a transferência, o número de conta e agência da conta que receberá a transferência, o valor, a data e o número de identificação de cada transação e também um status que mostra se a transação foi cancelada, caso os uma das contas tenha sido inserido errada ou a conta não existir, ou realizada caso dê tudo certo.

Pensando em como irão funcionar as agências, o Banco Unity optou por contratar gerentes, que farão a gestão de cada agência e recebem um valor em porcentagem de bônus no salário, funcionários efetivos, que podem ser estagiários, caixas, atendentes comerciais, agentes comerciais ou assistentes da gerência, e terceirizados. Cada funcionário terá cadastrado seu CPF, nome, seu endereço, salário, um ou mais e-mails e um ou mais telefones.

Além disso, os funcionários efetivos também terão cadastrados o seu cargo na agência e os funcionários terceirizados terão o CNPJ da empresa que está prestando serviços.

Dito tudo isso, o Banco Unity aguarda o desenvolvimento do projeto solicitado e aguarda ansioso o seu término para começar a atender os clientes de forma efetiva e dando a devida importância das necessidades que eles têm.

### Diagrama Entidade-Relacionamento:

<img src="BD2_Mer.png"> 


### Organização

A criação de usuários, garantias e revogações de privilégios estão no arquivo System.sql, As tabelas, consultas e codigos PL/SQL no arquivo Amadeu.sql e as algumas consultas que o usuário JOSE pode fazer no arquivo Jose.sql
