%{
unsigned charCount = 0, wordCount = 0, lineCount = 0, mayusCount = 0, minusCount = 0, numberCount=0, fraseCount=0;
%}
mayusf    [A-ZÁÉÍÓÚÜÑ]+[.]
minusf    [a-záéíóúüñ]+[.]
numf	[0-9]+[.]
mayus    [A-ZÁÉÍÓÚÜÑ]+
minus    [a-záéíóúüñ]+
num	[0-9]+
palabraf [^ \t\n]++[.]
frase	[.]  
word [^ \t\n]+
eol \n
%%
{mayusf} {mayusCount++; charCount += yyleng; fraseCount++;}
{minusf} {minusCount++; charCount += yyleng; fraseCount++;}
{numf}	{numberCount++;charCount += yyleng;fraseCount++;}
{mayus}	{mayusCount++;charCount += yyleng;}
{minus} {minusCount++;charCount += yyleng;}
{num}	{numberCount++;charCount += yyleng;}
{palabraf} {charCount += yyleng;wordCount++; fraseCount++;}
{frase} {fraseCount++;}
{word}	{wordCount++; charCount += yyleng;}
{eol}	{ lineCount++; }

%%
main()
{
	yylex();
	printf("lineCount %d wordCount %d charCount %d mayusCount %d minusCount %d numberCount %d fraseCount %d\n", lineCount, (wordCount+mayusCount+minusCount+numberCount), charCount, mayusCount, minusCount,numberCount, fraseCount);
}
