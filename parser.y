%{
#include <stdio.h>
#include <stdlib.h>
extern int yylex();
extern char* yytext;
void yyerror(const char* s) { printf("Erro sintático: %s\n", s); }
%}
%union {
char texto[50];
}
%token PROGRAMA FIM TIPO_INT IMPRIMIR ATRIBUICAO SOMA PONTO_VIRGULA
ABRE_PAR FECHA_PAR
%token <texto> IDENTIFICADOR NUMERO

%%
sistema:
PROGRAMA { printf("#include <stdio.h>\n\nint main() {\n"); }
comandos
FIM { printf(" return 0;\n}\n"); }
;
comandos:
comando comandos
| /* vazio */
;
comando:
TIPO_INT IDENTIFICADOR ATRIBUICAO NUMERO PONTO_VIRGULA {
printf(" int %s = %s;\n", $2, $4);
}
| IMPRIMIR ABRE_PAR IDENTIFICADOR SOMA IDENTIFICADOR FECHA_PAR
PONTO_VIRGULA {
printf(" printf(\"%%d\\n\", %s + %s);\n", $3, $5);
}
;
%%
int main() {
yyparse();
return 0;
}