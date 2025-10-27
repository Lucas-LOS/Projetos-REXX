/**********************************REXX*****************************************
/*%STUB CPPLEFPL*/
/*Nome......: ARTE
Objetivo..: Recupera arte para ser apresentada no console
Parametros: properties     - nome do arquivo de properties
            indicadorTeste - (S)ucesso, (F)alha, (I)nvalido
--------------------------------------------------------------------------------
Vrs Data     Acao    Responsavel     Descricao da versao
--- -------- ------- --------------- -------------------------------------------
002 13.05.15         F8676628-MOURAO AUMENTA GAMIFICACAO INCLUINDO CLASSES DE
                                     DINOSSAUROS: COMUM, RARO E LENDARIO.
001 24.03.15         F8676628-MOURAO IMPLANTACAO.
*******************************************************************************/
signal on novalue
signal on syntax
g. = '@#@#@#invalido#@#@#@'
parse source g.0os . g.0rexxname .
call bpxwdyn('info dd(SYSEXEC) inrtdsn(g.0rexxpds)')
if result \= 0 then do
   call bpxwdyn('info dd(SYSPROC) inrtdsn(g.0rexxpds)')
   if result \= 0 then g.0rexxpds = 'INDETERMINADO'
end

parse upper arg properties .

repoArte = 'DSS.RDZ.TREXX.ARTE'

/* Verifica se eh data comemorativa.*/
x = dataComemorativa()
parse var x result msg
if result = 0 then do
   arquivo = repoArte'('msg')'
   say 0 arquivo
   return 0
end

/* Decide se vai receber COMUM (90%), RARO(8%) ou LENDARIO(2%). */
semente = time('L')
parse var semente . '.' semente
n = semente // 100
select
   when n > 98 then
      membro = 'LND'
   when n > 90 then
      membro = 'RARO'
   otherwise
      membro = 'COM'
end

/* Recupera lista de arquivos. */
x = outtrap('saida.')
 "listds '"repoArte"' members"
 y = outtrap('off')

achou = 'N'
membros. = 0
j = 0
do i = 1 to saida.0
   if achou = 'S' then do
      if pos(membro, saida.i) \= 0 then do
         j = j + 1
         membros.0 = j
         membros.j = strip(saida.i)
      end
   end

   if pos('MEMBERS', saida.i) \= 0 then achou = 'S'
end

semente = time('L')
parse var semente . '.' semente

n = random(1, membros.0, semente)

arquivo = repoArte'('membros.n')'

say 0 arquivo

exit 0

dataComemorativa: procedure
dia. = ' '
hoje = right(date('S'), 4)

/* Datas comemorativas */
dia.0727 = 'MOTO' /* Dia do Motociclista */

if dia.hoje \= ' ' then
   return 0 dia.hoje
else
   return 100

encerrar:
parse arg msg

msg = 'ERROR' g.0rexxpds'('g.0rexxname')' msg 'L'sigl ,
   '('strip(sourceline(sigl))')'

say msg

exit 1

novalue:
msg = condition('c') g.0rexxpds'('g.0rexxname')' 'L'sigl 'VAR' condition('d') ,
      '('strip(sourceline(sigl))')'

say msg

exit 1

syntax:
msg = condition('c') g.0rexxpds'('g.0rexxname')' 'L'sigl errortext(rc) ,
      '('strip(sourceline(sigl))')'

say msg

exit 1

