/*REXX*/
/* Olá, usuário!

1 - Crie um script que peça o nome do usuário e exiba uma saudação personalizada.
Exemplo: Olá, Lucas! Seja bem-vindo ao REXX.
2 - Par ou Ímpar
Solicite um número ao usuário e diga se ele é par ou ímpar.
3 - Contador de 1 a 10
Use um loop DO para imprimir os números de 1 a 10.
4 - Tabuada
Peça um número e exiba sua tabuada de 1 a 10.
5 - Conversor de temperatura
Solicite uma temperatura em Celsius e converta para Fahrenheit.*/

/*1*/
say"DIGITE SEU NOME"
PULL NOME
SAY "OLÁ," NOME "! SEJA BEM VINDO AO REXX"
SAY "------------------------------------"
SAY " " 
/*2*/
NUMERO = 0
SAY "DIGITE UM NUMERO PARA SABER SE É PAR OU IMPAR"
PULL NUMERO
IF NUMERO // 2 = 0 THEN
 SAY "O NUMERO:" NUMERO "É PAR"
ELSE
 SAY "O NUMERO:" NUMERO "É IMPAR"
SAY "------------------------------------"
SAY " " 
/*3*/
SAY "----------- CONTADOR ---------------"
I = 0
DO I = 1 TO 10
SAY I
END
SAY "------------------------------------"
SAY " " 
/*4*/
SAY "DIGITE UM NUMERO PARA VER SUA RESPECTIVA TABUADA"
PULL TABUADA
 DO T = 1 TO 10 
RESULTADO = TABUADA * T
SAY tabuada "x" t "=" RESULTADO
end
SAY "------------------------------------"
SAY " " 
/*5*/
SAY "DIGITE A TEMPERATURA EM CELSIUS"
PULL CELSIUS
FAHRENHEIT = (CELSIUS * 9 /5) + 32
SAY FAHRENHEIT
SAY "------------------------------------"
SAY " " 