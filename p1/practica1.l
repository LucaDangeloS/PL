%{
unsigned charCount = 0, wordCount = 0, upperCaseCount = 0, lowerCaseCount = 0, numericCount = 0, sentenceCount = 0;
%}
punctuation [,':;(){}\[\]-_+]
ending-punctuation [\.!?]
exclude-empty-parenthesis [\[({][\]})]
whitespace [ \t]+
dots [\.]+
upper-case ([A-Z]|{punctuation})
lower-case ([a-z]|{punctuation})
mixed ({upper-case}|{lower-case}|{numeric}|{punctuation})
numeric [0-9]
sentence [^\.]+
eol \n
%%
{whitespace}                    	{}
{punctuation}+                  	{charCount += yyleng;}
{lower-case}+						{wordCount++; lowerCaseCount++; charCount += yyleng;}
{upper-case}+						{wordCount++; upperCaseCount++; charCount += yyleng;}
{numeric}+      					{wordCount++; numericCount++; charCount += yyleng;}
{mixed}+                        	{wordCount++; charCount += yyleng;}
{upper-case}+{ending-punctuation}+	{sentenceCount++; wordCount++; upperCaseCount++; charCount += yyleng;}
{lower-case}+{ending-punctuation}+	{sentenceCount++; wordCount++; lowerCaseCount++; charCount += yyleng;}
{numeric}+{ending-punctuation}+     {sentenceCount++; wordCount++; numericCount++; charCount += yyleng;}
{mixed}+{ending-punctuation}+		{sentenceCount++; wordCount++; charCount += yyleng;}
{dots}                          	{charCount += yyleng;}
{eol}	                        	{}
.	                            	{charCount++;}
%%
int main()
{
	yylex();
	printf("characters=%d \nwords=%d \nupper-case words=%d \nlower-case words=%d \nnumbers=%d \nsentences=%d\n", 
        charCount, wordCount, upperCaseCount, lowerCaseCount, numericCount, sentenceCount);
	return 0;
}
