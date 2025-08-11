%option noyywrap
%option nounput
%option noinput

%{
#include "parser.hpp"
#include <cstdlib>
#include <cstring>
%}

INTEGER   [0-9]+
REAL      [0-9]+"."[0-9]*|("."[0-9]+)

%%
[ \t\r\n]+             ;
"+"                    return '+';
"-"                    return '-';
"*"                    return '*';
"/"                    return '/';
"("                    return '(';
")"                    return ')';

{REAL}                 { yylval.dval = atof(yytext); return T_REAL; }
{INTEGER}              { yylval.dval = atof(yytext); return T_REAL; }

.                      { return yytext[0]; }
%%
