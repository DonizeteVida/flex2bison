%%
"frechada"  { printf("flechada"); }
"táubua"    { printf("tábua"); }
"álvaro"    { printf("alvo"); }
"automóver" { printf("automóvel"); }
"revórver"  { printf("revólver"); }
.|\n        { ECHO; }
%%

int main(int argc, char **argv)
{
 yylex();
}
