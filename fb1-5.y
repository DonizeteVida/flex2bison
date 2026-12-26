%{
    #include <stdio.h>
    #include "fb1-5.ll.h"
    void yyerror(char *s);
%}

%token NUMBER
%token ADD SUB MUL DIV ABS
%token OP CP
%token EOL

%%
calculator: %empty
    | calculator addsub EOL { printf("= %d\n", $2); }
    ;
addsub: muldiv
    | addsub ADD muldiv { $$ = $1 + $3; }
    | addsub SUB muldiv { $$ = $1 - $3; }
    ;
muldiv: number
    | muldiv MUL number { $$ = $1 * $3; }
    | muldiv DIV number { $$ = $1 / $3; }
    ;
number: NUMBER
    | ABS number { $$ = $2 >= 0 ? $2 : -$2; }
    | OP addsub CP { $$ = $2; }
    ;
%%

int main(int argc, char **argv)
{
    yyparse();
}

void yyerror(char *s)
{
    fprintf(stderr, "error: %s\n", s);
}