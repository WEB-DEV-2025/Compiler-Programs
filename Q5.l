%{
#include <stdio.h>
int total_tokens =0;
%}


KEYWORD     int|float|char|double|return|if|else|for|while
IDENTIFIER  [a-zA-Z_][a-zA-Z0-9_]*
NUMBER      [0-9]+
OPERATOR    [=+\-*/]
SEPARATOR   [;,(){}]

%%

{KEYWORD}      { printf("%s is a keyword.\n", yytext); total_tokens++;}
{IDENTIFIER}   { printf("%s is an identifier.\n", yytext); total_tokens++;}
{NUMBER}       { printf("%s is a constant.\n", yytext); total_tokens++;}
{OPERATOR}     { printf("%s is an operator.\n", yytext); total_tokens++;}
{SEPARATOR}    { printf("%s is a separator.\n", yytext); total_tokens++;}
[ \t\n]
.

%%

int main()
{
    yylex();
    printf("Total number of tokens: %d\n", total_tokens);
    return 0;
}

int yywrap()
{
    return 1;
}
