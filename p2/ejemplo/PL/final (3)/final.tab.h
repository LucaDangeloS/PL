/* A Bison parser, made by GNU Bison 3.0.4.  */

/* Bison interface for Yacc-like parsers in C

   Copyright (C) 1984, 1989-1990, 2000-2015 Free Software Foundation, Inc.

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <http://www.gnu.org/licenses/>.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.

   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */

#ifndef YY_YY_FINAL_TAB_H_INCLUDED
# define YY_YY_FINAL_TAB_H_INCLUDED
/* Debug traces.  */
#ifndef YYDEBUG
# define YYDEBUG 0
#endif
#if YYDEBUG
extern int yydebug;
#endif

/* Token type.  */
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
  enum yytokentype
  {
    NUMERO = 258,
    CONJUNCION = 259,
    INGREDIENTES = 260,
    UTENSILIOS = 261,
    TENGO = 262,
    QUIERO = 263,
    PALABRA = 264,
    NEGACION = 265,
    TIEMPO = 266,
    MINUTOS = 267,
    HORAS = 268,
    POCACANTIDAD = 269,
    MUCHACANTIDAD = 270,
    BASTANTECANTIDAD = 271,
    DEMASIADACANTIDAD = 272,
    DIFICULTAD = 273,
    DIFICULTADBAJA = 274,
    DIFICULTADMEDIA = 275,
    DIFICULTADALTA = 276,
    EOL = 277
  };
#endif
/* Tokens.  */
#define NUMERO 258
#define CONJUNCION 259
#define INGREDIENTES 260
#define UTENSILIOS 261
#define TENGO 262
#define QUIERO 263
#define PALABRA 264
#define NEGACION 265
#define TIEMPO 266
#define MINUTOS 267
#define HORAS 268
#define POCACANTIDAD 269
#define MUCHACANTIDAD 270
#define BASTANTECANTIDAD 271
#define DEMASIADACANTIDAD 272
#define DIFICULTAD 273
#define DIFICULTADBAJA 274
#define DIFICULTADMEDIA 275
#define DIFICULTADALTA 276
#define EOL 277

/* Value type.  */
#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED

union YYSTYPE
{
#line 35 "final.y" /* yacc.c:1909  */

    int valInt;
	char *valString;

#line 103 "final.tab.h" /* yacc.c:1909  */
};

typedef union YYSTYPE YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define YYSTYPE_IS_DECLARED 1
#endif


extern YYSTYPE yylval;

int yyparse (void);

#endif /* !YY_YY_FINAL_TAB_H_INCLUDED  */
