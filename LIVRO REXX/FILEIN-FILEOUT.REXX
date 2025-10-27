/*....REXX....*/
/* --- LOS--- */
/* EXEMPLO DE FILEIN/FILEOUT POR LINHA */

PARSE ARG FILEIN FILEOUT /* Lê os nomes dos arquivos de entrada e saída */

DO WHILE LINES(FILEIN) >0
    INPUT_LINE = LINEIN(FILEIN) /* Lê uma linha do arquivo de entrada */
    IF POS("PAGAMENTO ATRASADO",INPUT_LINE) >= 1 then
        CALL LINEOUT FILEOUT,INPUT_LINE  /* Escreve a linha no arquivo de saída */
END
CALL LINEOUT FILEOUT /* Fecha o arquivo de saída */
