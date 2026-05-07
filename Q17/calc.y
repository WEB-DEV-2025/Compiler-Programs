%{
#include <stdio.h>
#include <stdlib.h>
int yylex();
%}

%token NUMBER
%left '+' '-'
%left '*' '/'

%%
statement: expression '\n' { printf("Valid arithmetic expression\n"); exit(0); };

expression: expression '+' expression
          | expression '-' expression
          | expression '*' expression
          | expression '/' expression
          | '(' expression ')'
          | NUMBER
          ;
%%

int main() {
    printf("Enter the expression: ");
    yyparse();
    return 0;
}

int yyerror(char *s) {
    printf("Invalid arithmetic expression\n");
    exit(0);
}