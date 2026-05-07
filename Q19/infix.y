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
    | calc expr '\n' { printf("Enter Infix expression: "); }
    ;

expr: NUMBER          { printf("%d ", $1); } 
    | expr '+' expr   { printf("+ "); }
    | expr '-' expr   { printf("- "); }
    | expr '*' expr   { printf("* "); }
    | expr '/' expr   { printf("/ "); }
    | '(' expr ')'    
    ;
%%

void yyerror(char *s) { printf("Error: %s\n", s); }

int main() {
    printf("Enter Infix expression: ");
    yyparse();
    return 0;
}