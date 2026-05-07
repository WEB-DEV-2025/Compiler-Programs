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
calc:
    | calc expr '\n'  { printf("Result: %d\n\n", $2); }
    ;

expr: expr '+' expr   { $$ = $1 + $3; }
    | expr '-' expr   { $$ = $1 - $3; }
    | expr '*' expr   { $$ = $1 * $3; }
    | expr '/' expr   { 
                        if($3 == 0) { yyerror("Cannot divide by zero"); exit(1); }
                        $$ = $1 / $3; 
                      }
    | '(' expr ')'    { $$ = $2; }
    | NUMBER          { $$ = $1; }
    ;
%%

void yyerror(char *s) {
    printf("Error: %s\n", s);
}

int main() {
    printf("Enter math expression (With built-in precedence):\n");
    yyparse();
    return 0;
}