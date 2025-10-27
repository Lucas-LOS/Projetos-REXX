/*....REXX....*/
/* --- LOS--- */
/* MENU:                            */
/* ESSE PROGRAMA EXIBE UM MENU E REALIZA ATUALIZAÇÕES 
COM BASE NA TRANSAÇÃO QUE O USUARIO SELECIONA */
"clear"
TRAN_TYPE = ""
DO WHILE TRAN_TYPE \= "X"
    say
    SAY "SELECIONE A TRANSAÇÃO PELA ABREVIAÇÃO:"
    say
    SAY "    INSERT = I"
    SAY "    UPDATE = U"
    SAY "    DELETE = D"
    SAY "     EXIT  = X"
    say
    SAY "SUA ESCOLHA => "
    pull TRAN_TYPE .
    select
        WHEN TRAN_TYPE = 'I' then
            CALL INSERT_ROUTINE
        WHEN TRAN_TYPE = 'U' then
            CALL UPDATE_ROUTINE
        WHEN TRAN_TYPE = 'D'then
            CALL DELETE_ROUTINE
        WHEN TRAN_TYPE = 'X'then do
            say
            SAY "BYE! "
            end
        otherwise
            SAY 
            SAY "VOCÊ ENTROU COM UMA TRANSAÇÃO INVALIDA:" TRAN_TYPE
            SAY "APERTE <ENTER> PARA TENTAR NOVAMENTE "
            PULL .
        end
end
EXIT 0

INSERT_ROUTINE: procedure
    SAY "ROTINA INSERIDA"
    RETURN 0

UPDATE_ROUTINE: procedure
 SAY "O UPDATE FOI EXECUTADO"
 RETURN 0

DELETE_ROUTINE: procedure
    SAY "ROTINA DELETADA COM SUCESSO"
    RETURN 0
            