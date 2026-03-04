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
LETRAMIN=[a-z]
ALFANUM= ({DIGITO}|{LETRA})
UO=((u|U)(o|O))
DIGITOSUO=({DIGITO}{4,6})
UOS=({UO}{DIGITOSUO})
PUNTOUSUARIO = (\.{ALFANUM}|{ALFANUM})
GUIONVARIABLE=((_|{ALFANUM})*{ALFANUM}+)*
USUARIO=({LETRA}{ALFANUM}*{PUNTOUSUARIO}*)
DIRECCIONUSU = ({USUARIO}(@)(uniovi.es|uniovi.com))
VARIABLE=({LETRAMIN}+{GUIONVARIABLE})
CADENA = ((\"{SIMBOLO}*\")|('{SIMBOLO}*'))
REALES=(""|\+|\-)({DIGITO}+)(\.)({DIGITO}+)
ENTEROS=(""|\+|\-)({DIGITO}+)
SIMBOLO=({ALFANUM}|\+|\-|\*|\/|\(|\)|" ")
LINEA={SIMBOLO}+
DOBLEBARRA=(\/\/)
BLANCO = (" "|\t)
COMENTARIO={DOBLEBARRA}{LINEA}
CABEZADIRECCION=("192.168.")
DIRECCMAX=25[0-5]|2[0-4][0-9]|[01]?[0-9]{1,2}
CUERPODIRECCION=({DIRECCMAX}\.{DIRECCMAX})
DIRECCION={CABEZADIRECCION}{CUERPODIRECCION}
SIMBPYTHON=[^;:\n\r#\-]
COMENTARIOPYTHON=\#{SIMBPYTHON}*
EXPREAL=(E|e)(\-|\+|""){DIGITO}+
REALSINEXP=({DIGITO}+\.)|(\.{DIGITO}+)|({DIGITO}+\.{DIGITO}+)
REALCONEXP={DIGITO}+\.?{DIGITO}*
REALEXP={REALSINEXP}|{REALCONEXP}{EXPREAL}

%%
{REALEXP} {System.out.print(" Real con exponente");}
{COMENTARIOPYTHON} {System.out.print(" ComentarioPython");}
{DIRECCION} {System.out.print(" DireccionIP");}
inicio {System.out.print(" Palabra_reservada(inicio)");}
fin {System.out.print(" Palabra_reservada(fin)");}
{COMENTARIO} {System.out.print(" Comentario");}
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
{BLANCO} {System.out.print(yytext());}
\n {System.out.print(yytext());}
. {System.out.print(" ERROR_Lexico");}
