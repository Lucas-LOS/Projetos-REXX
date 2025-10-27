/*....REXX....*/
/* --- LOS--- */
/* EXEMPLO DE LEAVE */

DO I = 1 TO 10
    SAY "VALOR DE I:" I

    IF I = 5 THEN do
        SAY "SAINDO DO LOOP PORQUE I CHEGOU A 5"
        leave
    end
end
SAY "LOPP FINALIZADO"