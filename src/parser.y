%code requires {
// Shared result for the simplest end-to-end demo
#include <memory>
extern std::shared_ptr<void> g_root;
}

%{
#include <cstdio>
#include <cstdlib>
#include <memory>

// yylex is provided by Flex
int yylex(void);
void yyerror(const char* s);
std::shared_ptr<void> g_root;
%}

%define api.value.type {union}
%define parse.error verbose

%token T_REAL
%type <dval> expr
%union {
  double dval;
}

// Precedence
%left '+' '-'
%left '*' '/'

%%
input:
    /* empty */
  | input expr '\n'   { g_root = std::make_shared<double>($2); }
  | input expr        { g_root = std::make_shared<double>($2); }
  ;

expr:
    T_REAL            { $$ = $1; }
  | expr '+' expr     { $$ = $1 + $3; }
  | expr '-' expr     { $$ = $1 - $3; }
  | expr '*' expr     { $$ = $1 * $3; }
  | expr '/' expr     { $$ = $1 / $3; }
  | '(' expr ')'      { $$ = $2; }
  ;

%%
void yyerror(const char* s) {
  std::fprintf(stderr, "Parse error: %s\n", s);
}
