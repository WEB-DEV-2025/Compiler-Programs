%{
#include <stdlib.h>
#include "y.tab.h"
extern int yylval;
%}

%%
[0-9]+      { 
                yylval = atoi(yytext); 
                return NUMBER; 
            }
[ \t]       ; /* Skip whitespace */
\n          return '\n';
.           return yytext[0]; /* Pass +, -, *, /, (, ) directly */
%%

int yywrap() {
    return 1;
}