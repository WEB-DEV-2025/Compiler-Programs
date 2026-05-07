%{
#include <stdio.h>
#include <stdlib.h>
int yylex();
void yyerror(char *s);
%}

%token NUMBER

%%
calc: 
    | calc expr '\n'  { printf("Result: %d\n\n", $2); }
    ;
expr: expr '+' term   { $$ = $1 + $3; }
    | expr '-' term   { $$ = $1 - $3; }
    | term            { $$ = $1; }
    ;

term: term '*' factor { $$ = $1 * $3; }
    | term '/' factor { 
                        if($3 == 0) { yyerror("Cannot divide by zero"); exit(1); }
                        $$ = $1 / $3; 
                      }
    | factor          { $$ = $1; }
    ;

factor: '(' expr ')'  { $$ = $2; }
      | NUMBER        { $$ = $1; }
      ;
%%

void yyerror(char *s) {
    printf("Error: %s\n", s);
}

int main() {
    printf("Enter math expression (Without built-in precedence):\n");
    yyparse();
    return 0;
}