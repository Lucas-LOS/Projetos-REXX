/*....REXX....*/
/* --- LOS--- */
/* EXEMPLO DE ITERATE */

DO I = 1 TO 10
    IF I // 2 \= 0 then
        ITERATE /* PULA OS IMPARES*/
    SAY "NÚMERO PAR:" I
END