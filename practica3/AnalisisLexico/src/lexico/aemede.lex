/* Fichero: ejemplo.lex */
package lexico;
import java.io.InputStreamReader;
import java.lang.System;
%%
%char
%public
%standalone
%full
DIGITO = [0-9]
UO=((u|U)(o|O))
DIGITOSUO=({DIGITO}{DIGITO}{DIGITO}{DIGITO}{DIGITO}?{DIGITO}?)
UOS=({UO}{DIGITOSUO})
%%
{UOS} {System.out.print(" OK");}
; {System.out.print(" FinSentencia");}
\+ {System.out.print(" Mas");}
\- {System.out.print(" Menos");}
imprime {System.out.print(" Palabra_reservada(imprime)");}
" " { }
\n {System.out.print(yytext());}
. {System.out.print(" ERROR_Lexico");}
