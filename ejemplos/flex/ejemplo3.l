%{
unsigned charCount = 0, wordCount = 0, lineCount = 0;
%}
word [^ \t\n]+
eol \n
%%
{word}	{wordCount++; charCount += yyleng;}
{eol}	{charCount++; lineCount++; }
.	{charCount++;}
%%
int main()
{
	yylex();
	printf("lines=%d words=%d chars=%d\n", lineCount, wordCount, charCount);
	return 0;
}
