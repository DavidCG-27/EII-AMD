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
LETRA = [a-zA-Z]
ALFANUM= ({DIGITO}|{LETRA})
UO=((u|U)(o|O))
DIGITOSUO=({DIGITO}{DIGITO}{DIGITO}{DIGITO}{DIGITO}?{DIGITO}?)
UOS=({UO}{DIGITOSUO})
USUARIO=(({LETRA})({ALFANUM}*)((\.){ALFANUM})*({ALFANUM}*))
DIRECCIONUSU = ({USUARIO}(@)(uniovi.es|uniovi.com))
VARIABLE=(({LETRA}+)((_|{ALFANUM})*)({ALFANUM}*))
CADENA = ((\")((SIMBOLO)*)(\"))|((')((SIMBOLO)*)('))
REALES=(""|\+|\-)({DIGITO}+)(\.)({DIGITO}+)
ENTEROS=(""|\+|\-)({DIGITO}+)
SIMBOLO=({ALFANUM}|\+|\-|\*|\/|\(|\)|" ")
LINEA={SIMBOLO}+
DOBLEBARRA=(\/\/)

%%
inicio {System.out.print(" Palabra_reservada(inicio)");}
fin {System.out.print(" Palabra_reservada(fin)");}
{DOBLEBARRA}{LINEA} {System.out.print(" Comentario");}
{DIRECCIONUSU} {System.out.print(" DIRECCION");}
{UOS} {System.out.print(" UO");}
{CADENA} {System.out.print(" Cadena("+yytext()+")");}
{VARIABLE} {System.out.print(" Variable("+yytext()+")");}
{ENTEROS} {System.out.print(" Entero("+yytext()+")");}
{REALES} {System.out.print(" Real("+yytext()+")");}
; {System.out.print(" FinSentencia");}
\* {System.out.print(" Por");}
\/ {System.out.print(" Entre");}
\( {System.out.print(" Abre-Par");}
\) {System.out.print(" Cierra-Par");}
\+ {System.out.print(" Mas");}
\- {System.out.print(" Menos");}
imprime {System.out.print(" Palabra_reservada(imprime)");}
(\:\=) {System.out.print(" Asigna");}
" " { }
\n {System.out.print(yytext());}
. {System.out.print(" ERROR_Lexico");}
