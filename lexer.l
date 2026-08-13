%{
#include "parser.tab.h"
#include <string.h>
%}

%%

"inicio" { return PROGRAMA; }
"fim" { return FIM; }
"inteiro" { return TIPO_INT; }
"imprimir" { return IMPRIMIR; }

"=" { return ATRIBUICAO; }
"+" { return SOMA; }
";" { return PONTO_VIRGULA; }
"(" { return ABRE_PAR; }
")" { return FECHA_PAR; }
[a-zA-Z_][a-zA-Z0-9_]* {
    strcpy(yylval.texto, yytext);
    return IDENTIFICADOR;
}

[0-9]+ {
    strcpy(yylval.texto, yytext);
    return NUMERO;
}

[ \t\r\n]+ {
    /* Ignora espaços, tabs e quebras de linha */
}

. {
    printf("Erro lexico %s\n", yytext);
}

%%

int yywrap() {
    return 1;
}
