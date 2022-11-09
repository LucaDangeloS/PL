%{
unsigned charCount = 0, wordCount = 0, upperCaseCount = 0, lowerCaseCount = 0, numericCount = 0, sentenceCount = 0;
%}

%start NUMBER
%start ENDING_PUNCTUATION
%start UPPER_CASE_WORD
%start MIXED_WORD


whitespace [ \t\n]+
trailing ({whitespace})
punctuation [/\\,':;(){}\[\]\-_+]
dots [\.]+
ending-punctuation ([\.]|{ending-exclamation}|{ending-question})
ending-exclamation [\!]({trailing})
ending-question [\?]({trailing})
exclude-empty-parenthesis [\[({][\]})]
numeric [0-9]
punctuated-numeric ({numeric}+(\.|,){numeric}+)

upper-case ([A-ZÁÀÂÉÈÊÍÌÎÓÒÔÚÙÛÑÇ]|{punctuation})
lower-case ([a-záàâéèêíìîóòôúùûñç]|{punctuation})
mixed ({upper-case}|{lower-case}|{numeric}|{punctuation})
number ({numeric}+|{punctuated-numeric})
%%
{whitespace}                    			{}
{number}									{BEGIN ENDING_PUNCTUATION; wordCount++; numericCount++; charCount += yyleng;}
{lower-case}+								{BEGIN ENDING_PUNCTUATION; wordCount++; lowerCaseCount++; charCount += yyleng;}
{upper-case}+								{BEGIN ENDING_PUNCTUATION; wordCount++; upperCaseCount++; charCount += yyleng;}
{mixed}+                        			{BEGIN ENDING_PUNCTUATION; wordCount++; charCount += yyleng;}
<ENDING_PUNCTUATION>{ending-punctuation}	{sentenceCount++; charCount += yyleng;}
{punctuation}+                  			{charCount += yyleng;}
{ending-punctuation}+                       {charCount += yyleng;}
.	                            			{charCount++;}
%%
int main()
{
	yylex();
	printf("characters=%d \nwords=%d \nupper-case words=%d \nlower-case words=%d \nnumbers=%d \nsentences=%d\n", 
        charCount, wordCount, upperCaseCount, lowerCaseCount, numericCount, sentenceCount);
	return 0;
}
