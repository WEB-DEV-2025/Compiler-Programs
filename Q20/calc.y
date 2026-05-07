%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
void yyerror(char *s);
%}

%token NUMBER
%left '+' '-'
%left '*' '/'

%%
line: 
    | line expr '\n' { printf("Result: %d\n\n", $2); }
    | line '\n'
    ;

expr: NUMBER          { $$ = $1; }
    | expr '+' expr   { $$ = $1 + $3; }
    | expr '-' expr   { $$ = $1 - $3; }
    | expr '*' expr   { $$ = $1 * $3; }
    | expr '/' expr   { 
                        if ($3 == 0) {
                            yyerror("Divide by zero error");
                            $$ = 0;
                        } else {
                            $$ = $1 / $3;
                        }
                      }
    | '(' expr ')'    { $$ = $2; }
    ;
%%

void yyerror(char *s) {
    fprintf(stderr, "%s\n", s);
}

int main() {
    printf("Enter expressions : ");
    yyparse();
    return 0;
}