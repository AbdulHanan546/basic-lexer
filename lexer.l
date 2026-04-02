%{
#include <stdio.h>
%}

/* Definitions: Named Regular Expressions */
digit       [0-9]
letter      [a-zA-Z]
id          {letter}({letter}|{digit})*
num         {digit}+(\.{digit}+)?
ws          [ \t\n]+

%%

"if"        { printf("KEYWORD: if\n"); }
"else"      { printf("KEYWORD: else\n"); }
"int"       { printf("KEYWORD: int\n"); }
"float"     { printf("KEYWORD: float\n"); }
"return"    { printf("KEYWORD: return\n"); }

{id}        { printf("IDENTIFIER: %s\n", yytext); }
{num}       { printf("NUMBER: %s\n", yytext); }

"+"         { printf("OPERATOR: PLUS\n"); }
"-"         { printf("OPERATOR: MINUS\n"); }
"*"         { printf("OPERATOR: MULTIPLY\n"); }
"/"         { printf("OPERATOR: DIVIDE\n"); }
"="         { printf("OPERATOR: ASSIGN\n"); }
";"         { printf("PUNCTUATION: SEMICOLON\n"); }
"("         { printf("PUNCTUATION: LPAREN\n"); }
")"         { printf("PUNCTUATION: RPAREN\n"); }

{ws}        { /* Ignore whitespace */ }
.           { printf("UNKNOWN CHARACTER: %s\n", yytext); }

%%

int main() {
    printf("Enter code to analyze (Ctrl+D to end):\n");
    yylex();
    return 0;
}

int yywrap() {
    return 1;
}
