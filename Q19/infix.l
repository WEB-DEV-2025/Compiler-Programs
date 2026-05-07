%{
#include <string.h>
#include "y.tab.h"
%}

%%
[0-9]+      { 
                yylval.str = strdup(yytext); 
                return NUMBER; 
            }
[ \t]+      {  }
\n          { return '\n'; }
.           { return yytext[0]; }
%%

int yywrap() { return 1; }