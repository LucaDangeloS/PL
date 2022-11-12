/* A Bison parser, made by GNU Bison 3.0.4.  */

/* Bison implementation for Yacc-like parsers in C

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

/* C LALR(1) parser skeleton written by Richard Stallman, by
   simplifying the original so-called "semantic" parser.  */

/* All symbols defined below should begin with yy or YY, to avoid
   infringing on user name space.  This should be done even for local
   variables, as they might otherwise be expanded by user macros.
   There are some unavoidable exceptions within include files to
   define necessary library symbols; they are noted "INFRINGES ON
   USER NAME SPACE" below.  */

/* Identify Bison output.  */
#define YYBISON 1

/* Bison version.  */
#define YYBISON_VERSION "3.0.4"

/* Skeleton name.  */
#define YYSKELETON_NAME "yacc.c"

/* Pure parsers.  */
#define YYPURE 0

/* Push parsers.  */
#define YYPUSH 0

/* Pull parsers.  */
#define YYPULL 1




/* Copy the first part of user declarations.  */
#line 1 "final.y" /* yacc.c:339  */

#include <stdio.h>
#include <string.h>
#include <stdlib.h>

int yylex();
void insertFirst(int key, char * data,int list);
struct node* createList(char* name);
struct node* pop(int list);
void printList(int list);
char* getWhereLists(int list);
char* getWhere();
int isEmpty(int list);
int* getLists();
char* appendString(char* output,char* cpyString);
void yyerror (char const *s);

struct node {
   char * data;
   int key;
   struct node *next;
};


#line 91 "final.tab.c" /* yacc.c:339  */

# ifndef YY_NULLPTR
#  if defined __cplusplus && 201103L <= __cplusplus
#   define YY_NULLPTR nullptr
#  else
#   define YY_NULLPTR 0
#  endif
# endif

/* Enabling verbose error messages.  */
#ifdef YYERROR_VERBOSE
# undef YYERROR_VERBOSE
# define YYERROR_VERBOSE 1
#else
# define YYERROR_VERBOSE 1
#endif

/* In a future release of Bison, this section will be replaced
   by #include "final.tab.h".  */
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
    TIEMPO = 265,
    CANTIDAD = 266,
    DIFICULTAD = 267,
    NEGACION = 268,
    EOL = 269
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
#define TIEMPO 265
#define CANTIDAD 266
#define DIFICULTAD 267
#define NEGACION 268
#define EOL 269

/* Value type.  */
#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED

union YYSTYPE
{
#line 26 "final.y" /* yacc.c:355  */

    int valInt;
	char *valString;

#line 164 "final.tab.c" /* yacc.c:355  */
};

typedef union YYSTYPE YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define YYSTYPE_IS_DECLARED 1
#endif


extern YYSTYPE yylval;

int yyparse (void);

#endif /* !YY_YY_FINAL_TAB_H_INCLUDED  */

/* Copy the second part of user declarations.  */

#line 181 "final.tab.c" /* yacc.c:358  */

#ifdef short
# undef short
#endif

#ifdef YYTYPE_UINT8
typedef YYTYPE_UINT8 yytype_uint8;
#else
typedef unsigned char yytype_uint8;
#endif

#ifdef YYTYPE_INT8
typedef YYTYPE_INT8 yytype_int8;
#else
typedef signed char yytype_int8;
#endif

#ifdef YYTYPE_UINT16
typedef YYTYPE_UINT16 yytype_uint16;
#else
typedef unsigned short int yytype_uint16;
#endif

#ifdef YYTYPE_INT16
typedef YYTYPE_INT16 yytype_int16;
#else
typedef short int yytype_int16;
#endif

#ifndef YYSIZE_T
# ifdef __SIZE_TYPE__
#  define YYSIZE_T __SIZE_TYPE__
# elif defined size_t
#  define YYSIZE_T size_t
# elif ! defined YYSIZE_T
#  include <stddef.h> /* INFRINGES ON USER NAME SPACE */
#  define YYSIZE_T size_t
# else
#  define YYSIZE_T unsigned int
# endif
#endif

#define YYSIZE_MAXIMUM ((YYSIZE_T) -1)

#ifndef YY_
# if defined YYENABLE_NLS && YYENABLE_NLS
#  if ENABLE_NLS
#   include <libintl.h> /* INFRINGES ON USER NAME SPACE */
#   define YY_(Msgid) dgettext ("bison-runtime", Msgid)
#  endif
# endif
# ifndef YY_
#  define YY_(Msgid) Msgid
# endif
#endif

#ifndef YY_ATTRIBUTE
# if (defined __GNUC__                                               \
      && (2 < __GNUC__ || (__GNUC__ == 2 && 96 <= __GNUC_MINOR__)))  \
     || defined __SUNPRO_C && 0x5110 <= __SUNPRO_C
#  define YY_ATTRIBUTE(Spec) __attribute__(Spec)
# else
#  define YY_ATTRIBUTE(Spec) /* empty */
# endif
#endif

#ifndef YY_ATTRIBUTE_PURE
# define YY_ATTRIBUTE_PURE   YY_ATTRIBUTE ((__pure__))
#endif

#ifndef YY_ATTRIBUTE_UNUSED
# define YY_ATTRIBUTE_UNUSED YY_ATTRIBUTE ((__unused__))
#endif

#if !defined _Noreturn \
     && (!defined __STDC_VERSION__ || __STDC_VERSION__ < 201112)
# if defined _MSC_VER && 1200 <= _MSC_VER
#  define _Noreturn __declspec (noreturn)
# else
#  define _Noreturn YY_ATTRIBUTE ((__noreturn__))
# endif
#endif

/* Suppress unused-variable warnings by "using" E.  */
#if ! defined lint || defined __GNUC__
# define YYUSE(E) ((void) (E))
#else
# define YYUSE(E) /* empty */
#endif

#if defined __GNUC__ && 407 <= __GNUC__ * 100 + __GNUC_MINOR__
/* Suppress an incorrect diagnostic about yylval being uninitialized.  */
# define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN \
    _Pragma ("GCC diagnostic push") \
    _Pragma ("GCC diagnostic ignored \"-Wuninitialized\"")\
    _Pragma ("GCC diagnostic ignored \"-Wmaybe-uninitialized\"")
# define YY_IGNORE_MAYBE_UNINITIALIZED_END \
    _Pragma ("GCC diagnostic pop")
#else
# define YY_INITIAL_VALUE(Value) Value
#endif
#ifndef YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
# define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
# define YY_IGNORE_MAYBE_UNINITIALIZED_END
#endif
#ifndef YY_INITIAL_VALUE
# define YY_INITIAL_VALUE(Value) /* Nothing. */
#endif


#if ! defined yyoverflow || YYERROR_VERBOSE

/* The parser invokes alloca or malloc; define the necessary symbols.  */

# ifdef YYSTACK_USE_ALLOCA
#  if YYSTACK_USE_ALLOCA
#   ifdef __GNUC__
#    define YYSTACK_ALLOC __builtin_alloca
#   elif defined __BUILTIN_VA_ARG_INCR
#    include <alloca.h> /* INFRINGES ON USER NAME SPACE */
#   elif defined _AIX
#    define YYSTACK_ALLOC __alloca
#   elif defined _MSC_VER
#    include <malloc.h> /* INFRINGES ON USER NAME SPACE */
#    define alloca _alloca
#   else
#    define YYSTACK_ALLOC alloca
#    if ! defined _ALLOCA_H && ! defined EXIT_SUCCESS
#     include <stdlib.h> /* INFRINGES ON USER NAME SPACE */
      /* Use EXIT_SUCCESS as a witness for stdlib.h.  */
#     ifndef EXIT_SUCCESS
#      define EXIT_SUCCESS 0
#     endif
#    endif
#   endif
#  endif
# endif

# ifdef YYSTACK_ALLOC
   /* Pacify GCC's 'empty if-body' warning.  */
#  define YYSTACK_FREE(Ptr) do { /* empty */; } while (0)
#  ifndef YYSTACK_ALLOC_MAXIMUM
    /* The OS might guarantee only one guard page at the bottom of the stack,
       and a page size can be as small as 4096 bytes.  So we cannot safely
       invoke alloca (N) if N exceeds 4096.  Use a slightly smaller number
       to allow for a few compiler-allocated temporary stack slots.  */
#   define YYSTACK_ALLOC_MAXIMUM 4032 /* reasonable circa 2006 */
#  endif
# else
#  define YYSTACK_ALLOC YYMALLOC
#  define YYSTACK_FREE YYFREE
#  ifndef YYSTACK_ALLOC_MAXIMUM
#   define YYSTACK_ALLOC_MAXIMUM YYSIZE_MAXIMUM
#  endif
#  if (defined __cplusplus && ! defined EXIT_SUCCESS \
       && ! ((defined YYMALLOC || defined malloc) \
             && (defined YYFREE || defined free)))
#   include <stdlib.h> /* INFRINGES ON USER NAME SPACE */
#   ifndef EXIT_SUCCESS
#    define EXIT_SUCCESS 0
#   endif
#  endif
#  ifndef YYMALLOC
#   define YYMALLOC malloc
#   if ! defined malloc && ! defined EXIT_SUCCESS
void *malloc (YYSIZE_T); /* INFRINGES ON USER NAME SPACE */
#   endif
#  endif
#  ifndef YYFREE
#   define YYFREE free
#   if ! defined free && ! defined EXIT_SUCCESS
void free (void *); /* INFRINGES ON USER NAME SPACE */
#   endif
#  endif
# endif
#endif /* ! defined yyoverflow || YYERROR_VERBOSE */


#if (! defined yyoverflow \
     && (! defined __cplusplus \
         || (defined YYSTYPE_IS_TRIVIAL && YYSTYPE_IS_TRIVIAL)))

/* A type that is properly aligned for any stack member.  */
union yyalloc
{
  yytype_int16 yyss_alloc;
  YYSTYPE yyvs_alloc;
};

/* The size of the maximum gap between one aligned stack and the next.  */
# define YYSTACK_GAP_MAXIMUM (sizeof (union yyalloc) - 1)

/* The size of an array large to enough to hold all stacks, each with
   N elements.  */
# define YYSTACK_BYTES(N) \
     ((N) * (sizeof (yytype_int16) + sizeof (YYSTYPE)) \
      + YYSTACK_GAP_MAXIMUM)

# define YYCOPY_NEEDED 1

/* Relocate STACK from its old location to the new one.  The
   local variables YYSIZE and YYSTACKSIZE give the old and new number of
   elements in the stack, and YYPTR gives the new location of the
   stack.  Advance YYPTR to a properly aligned location for the next
   stack.  */
# define YYSTACK_RELOCATE(Stack_alloc, Stack)                           \
    do                                                                  \
      {                                                                 \
        YYSIZE_T yynewbytes;                                            \
        YYCOPY (&yyptr->Stack_alloc, Stack, yysize);                    \
        Stack = &yyptr->Stack_alloc;                                    \
        yynewbytes = yystacksize * sizeof (*Stack) + YYSTACK_GAP_MAXIMUM; \
        yyptr += yynewbytes / sizeof (*yyptr);                          \
      }                                                                 \
    while (0)

#endif

#if defined YYCOPY_NEEDED && YYCOPY_NEEDED
/* Copy COUNT objects from SRC to DST.  The source and destination do
   not overlap.  */
# ifndef YYCOPY
#  if defined __GNUC__ && 1 < __GNUC__
#   define YYCOPY(Dst, Src, Count) \
      __builtin_memcpy (Dst, Src, (Count) * sizeof (*(Src)))
#  else
#   define YYCOPY(Dst, Src, Count)              \
      do                                        \
        {                                       \
          YYSIZE_T yyi;                         \
          for (yyi = 0; yyi < (Count); yyi++)   \
            (Dst)[yyi] = (Src)[yyi];            \
        }                                       \
      while (0)
#  endif
# endif
#endif /* !YYCOPY_NEEDED */

/* YYFINAL -- State number of the termination state.  */
#define YYFINAL  3
/* YYLAST -- Last index in YYTABLE.  */
#define YYLAST   61

/* YYNTOKENS -- Number of terminals.  */
#define YYNTOKENS  15
/* YYNNTS -- Number of nonterminals.  */
#define YYNNTS  18
/* YYNRULES -- Number of rules.  */
#define YYNRULES  56
/* YYNSTATES -- Number of states.  */
#define YYNSTATES  77

/* YYTRANSLATE[YYX] -- Symbol number corresponding to YYX as returned
   by yylex, with out-of-bounds checking.  */
#define YYUNDEFTOK  2
#define YYMAXUTOK   269

#define YYTRANSLATE(YYX)                                                \
  ((unsigned int) (YYX) <= YYMAXUTOK ? yytranslate[YYX] : YYUNDEFTOK)

/* YYTRANSLATE[TOKEN-NUM] -- Symbol number corresponding to TOKEN-NUM
   as returned by yylex, without out-of-bounds checking.  */
static const yytype_uint8 yytranslate[] =
{
       0,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     1,     2,     3,     4,
       5,     6,     7,     8,     9,    10,    11,    12,    13,    14
};

#if YYDEBUG
  /* YYRLINE[YYN] -- Source line where rule number YYN was defined.  */
static const yytype_uint8 yyrline[] =
{
       0,    38,    38,    40,    41,    42,    43,    44,    45,    46,
      47,    48,    49,    50,    51,    54,    56,    58,    60,    62,
      64,    66,    67,    69,    70,    71,    74,    75,    76,    79,
      80,    81,    84,    85,    86,    89,    90,    91,    94,    95,
      96,    97,    98,   100,   101,   102,   103,   104,   105,   106,
     109,   110,   111,   112,   113,   114,   115
};
#endif

#if YYDEBUG || YYERROR_VERBOSE || 1
/* YYTNAME[SYMBOL-NUM] -- String name of the symbol SYMBOL-NUM.
   First, the terminals, then, starting at YYNTOKENS, nonterminals.  */
static const char *const yytname[] =
{
  "$end", "error", "$undefined", "NUMERO", "CONJUNCION", "INGREDIENTES",
  "UTENSILIOS", "TENGO", "QUIERO", "PALABRA", "TIEMPO", "CANTIDAD",
  "DIFICULTAD", "NEGACION", "EOL", "$accept", "S", "listado",
  "listaIngredientes", "listaUtensilios", "listaTengo", "listaNoTengo",
  "listaQuiero", "listatiempo", "listadificultad", "listaNodificultad",
  "ingredientes", "utensilios", "general", "generalNo", "tiempo",
  "dificultad", "nodificultad", YY_NULLPTR
};
#endif

# ifdef YYPRINT
/* YYTOKNUM[NUM] -- (External) token number corresponding to the
   (internal) symbol number NUM (which must be that of a token).  */
static const yytype_uint16 yytoknum[] =
{
       0,   256,   257,   258,   259,   260,   261,   262,   263,   264,
     265,   266,   267,   268,   269
};
# endif

#define YYPACT_NINF -4

#define yypact_value_is_default(Yystate) \
  (!!((Yystate) == (-4)))

#define YYTABLE_NINF -15

#define yytable_value_is_error(Yytable_value) \
  0

  /* YYPACT[STATE-NUM] -- Index in YYTABLE of the portion describing
     STATE-NUM.  */
static const yytype_int8 yypact[] =
{
      -4,     7,    -3,    -4,    29,    -4,    24,    36,    22,    10,
      35,    -4,     9,    -4,    -4,    -4,    -4,    -4,    25,    -4,
      -4,    -4,    -4,    -4,    -4,    -4,    -4,    -4,    37,    -4,
      38,    32,    12,    -4,    -4,    39,    42,    15,    -4,    -4,
      40,    -4,    26,    27,    -4,    33,    -4,    -4,    41,    46,
      -4,    25,    -4,    -4,    43,    20,    -4,    -4,    45,    -4,
      47,    -4,    48,    -4,    -4,    44,    34,    -4,    49,    -4,
      -4,    -4,    -4,    50,    -4,    -4,    -4
};

  /* YYDEFACT[STATE-NUM] -- Default reduction number in state STATE-NUM.
     Performed when YYTABLE does not specify something else to do.  Zero
     means the default is an error.  */
static const yytype_uint8 yydefact[] =
{
       3,     0,     2,     1,     0,     9,     0,     0,     0,     0,
       0,    44,    50,    10,     4,     5,     6,     7,     8,    11,
      12,    13,    20,    21,    41,    49,    23,    26,     0,    29,
       0,     0,    35,    45,    39,     0,     0,     0,    51,    22,
       0,    36,    15,    16,    42,    17,    40,    48,     0,     0,
      46,    19,    56,    32,     0,     0,    52,    37,     0,    24,
       0,    27,     0,    30,    47,    35,    18,    55,     0,    53,
      25,    28,    31,     0,    33,    54,    34
};

  /* YYPGOTO[NTERM-NUM].  */
static const yytype_int8 yypgoto[] =
{
      -4,    -4,    -4,    -4,    -4,    -4,    -4,    56,    -4,    -4,
      -4,    -4,    -4,    -4,    -4,    -4,    -4,    -4
};

  /* YYDEFGOTO[NTERM-NUM].  */
static const yytype_int8 yydefgoto[] =
{
      -1,     1,     2,    14,    15,    16,    17,    51,    19,    20,
      21,    42,    43,    45,    66,    22,    23,    39
};

  /* YYTABLE[YYPACT[STATE-NUM]] -- What to do in state STATE-NUM.  If
     positive, shift that token.  If negative, reduce the rule whose
     number is the opposite.  If YYTABLE_NINF, syntax error.  */
static const yytype_int8 yytable[] =
{
       4,     5,     6,     7,     8,     9,   -14,     3,    10,    11,
      12,    13,    35,    31,    32,    48,    36,    37,    54,    55,
      49,    38,    33,    68,    50,    28,    29,    56,    26,    40,
      58,    60,    69,    30,    41,    59,    61,    62,    73,    24,
      27,    25,    63,    74,    47,    34,    53,    44,    46,    57,
      65,    52,    49,    64,    70,    67,    71,    72,    18,    76,
       0,    75
};

static const yytype_int8 yycheck[] =
{
       3,     4,     5,     6,     7,     8,     9,     0,    11,    12,
      13,    14,     3,     3,     4,     3,     7,     8,     3,     4,
       8,    12,    12,     3,    12,     3,     4,    12,     4,     4,
       4,     4,    12,    11,     9,     9,     9,     4,     4,    10,
       4,    12,     9,     9,    12,    10,     4,    10,    10,     9,
       4,    12,     8,    12,     9,    12,     9,     9,     2,     9,
      -1,    12
};

  /* YYSTOS[STATE-NUM] -- The (internal number of the) accessing
     symbol of state STATE-NUM.  */
static const yytype_uint8 yystos[] =
{
       0,    16,    17,     0,     3,     4,     5,     6,     7,     8,
      11,    12,    13,    14,    18,    19,    20,    21,    22,    23,
      24,    25,    30,    31,    10,    12,     4,     4,     3,     4,
      11,     3,     4,    12,    10,     3,     7,     8,    12,    32,
       4,     9,    26,    27,    10,    28,    10,    12,     3,     8,
      12,    22,    12,     4,     3,     4,    12,     9,     4,     9,
       4,     9,     4,     9,    12,     4,    29,    12,     3,    12,
       9,     9,     9,     4,     9,    12,     9
};

  /* YYR1[YYN] -- Symbol number of symbol that rule YYN derives.  */
static const yytype_uint8 yyr1[] =
{
       0,    15,    16,    17,    17,    17,    17,    17,    17,    17,
      17,    17,    17,    17,    17,    18,    19,    20,    21,    22,
      23,    24,    25,    26,    26,    26,    27,    27,    27,    28,
      28,    28,    29,    29,    29,    22,    22,    22,    30,    30,
      30,    30,    30,    31,    31,    31,    31,    31,    31,    31,
      32,    32,    32,    32,    32,    32,    32
};

  /* YYR2[YYN] -- Number of symbols on the right hand side of rule YYN.  */
static const yytype_uint8 yyr2[] =
{
       0,     2,     1,     0,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     1,     3,     3,     3,     4,     3,
       1,     1,     2,     0,     2,     3,     0,     2,     3,     0,
       2,     3,     0,     2,     3,     0,     2,     3,     0,     2,
       3,     2,     3,     0,     1,     2,     3,     4,     3,     2,
       0,     1,     2,     3,     4,     3,     2
};


#define yyerrok         (yyerrstatus = 0)
#define yyclearin       (yychar = YYEMPTY)
#define YYEMPTY         (-2)
#define YYEOF           0

#define YYACCEPT        goto yyacceptlab
#define YYABORT         goto yyabortlab
#define YYERROR         goto yyerrorlab


#define YYRECOVERING()  (!!yyerrstatus)

#define YYBACKUP(Token, Value)                                  \
do                                                              \
  if (yychar == YYEMPTY)                                        \
    {                                                           \
      yychar = (Token);                                         \
      yylval = (Value);                                         \
      YYPOPSTACK (yylen);                                       \
      yystate = *yyssp;                                         \
      goto yybackup;                                            \
    }                                                           \
  else                                                          \
    {                                                           \
      yyerror (YY_("syntax error: cannot back up")); \
      YYERROR;                                                  \
    }                                                           \
while (0)

/* Error token number */
#define YYTERROR        1
#define YYERRCODE       256



/* Enable debugging if requested.  */
#if YYDEBUG

# ifndef YYFPRINTF
#  include <stdio.h> /* INFRINGES ON USER NAME SPACE */
#  define YYFPRINTF fprintf
# endif

# define YYDPRINTF(Args)                        \
do {                                            \
  if (yydebug)                                  \
    YYFPRINTF Args;                             \
} while (0)

/* This macro is provided for backward compatibility. */
#ifndef YY_LOCATION_PRINT
# define YY_LOCATION_PRINT(File, Loc) ((void) 0)
#endif


# define YY_SYMBOL_PRINT(Title, Type, Value, Location)                    \
do {                                                                      \
  if (yydebug)                                                            \
    {                                                                     \
      YYFPRINTF (stderr, "%s ", Title);                                   \
      yy_symbol_print (stderr,                                            \
                  Type, Value); \
      YYFPRINTF (stderr, "\n");                                           \
    }                                                                     \
} while (0)


/*----------------------------------------.
| Print this symbol's value on YYOUTPUT.  |
`----------------------------------------*/

static void
yy_symbol_value_print (FILE *yyoutput, int yytype, YYSTYPE const * const yyvaluep)
{
  FILE *yyo = yyoutput;
  YYUSE (yyo);
  if (!yyvaluep)
    return;
# ifdef YYPRINT
  if (yytype < YYNTOKENS)
    YYPRINT (yyoutput, yytoknum[yytype], *yyvaluep);
# endif
  YYUSE (yytype);
}


/*--------------------------------.
| Print this symbol on YYOUTPUT.  |
`--------------------------------*/

static void
yy_symbol_print (FILE *yyoutput, int yytype, YYSTYPE const * const yyvaluep)
{
  YYFPRINTF (yyoutput, "%s %s (",
             yytype < YYNTOKENS ? "token" : "nterm", yytname[yytype]);

  yy_symbol_value_print (yyoutput, yytype, yyvaluep);
  YYFPRINTF (yyoutput, ")");
}

/*------------------------------------------------------------------.
| yy_stack_print -- Print the state stack from its BOTTOM up to its |
| TOP (included).                                                   |
`------------------------------------------------------------------*/

static void
yy_stack_print (yytype_int16 *yybottom, yytype_int16 *yytop)
{
  YYFPRINTF (stderr, "Stack now");
  for (; yybottom <= yytop; yybottom++)
    {
      int yybot = *yybottom;
      YYFPRINTF (stderr, " %d", yybot);
    }
  YYFPRINTF (stderr, "\n");
}

# define YY_STACK_PRINT(Bottom, Top)                            \
do {                                                            \
  if (yydebug)                                                  \
    yy_stack_print ((Bottom), (Top));                           \
} while (0)


/*------------------------------------------------.
| Report that the YYRULE is going to be reduced.  |
`------------------------------------------------*/

static void
yy_reduce_print (yytype_int16 *yyssp, YYSTYPE *yyvsp, int yyrule)
{
  unsigned long int yylno = yyrline[yyrule];
  int yynrhs = yyr2[yyrule];
  int yyi;
  YYFPRINTF (stderr, "Reducing stack by rule %d (line %lu):\n",
             yyrule - 1, yylno);
  /* The symbols being reduced.  */
  for (yyi = 0; yyi < yynrhs; yyi++)
    {
      YYFPRINTF (stderr, "   $%d = ", yyi + 1);
      yy_symbol_print (stderr,
                       yystos[yyssp[yyi + 1 - yynrhs]],
                       &(yyvsp[(yyi + 1) - (yynrhs)])
                                              );
      YYFPRINTF (stderr, "\n");
    }
}

# define YY_REDUCE_PRINT(Rule)          \
do {                                    \
  if (yydebug)                          \
    yy_reduce_print (yyssp, yyvsp, Rule); \
} while (0)

/* Nonzero means print parse trace.  It is left uninitialized so that
   multiple parsers can coexist.  */
int yydebug;
#else /* !YYDEBUG */
# define YYDPRINTF(Args)
# define YY_SYMBOL_PRINT(Title, Type, Value, Location)
# define YY_STACK_PRINT(Bottom, Top)
# define YY_REDUCE_PRINT(Rule)
#endif /* !YYDEBUG */


/* YYINITDEPTH -- initial size of the parser's stacks.  */
#ifndef YYINITDEPTH
# define YYINITDEPTH 200
#endif

/* YYMAXDEPTH -- maximum size the stacks can grow to (effective only
   if the built-in stack extension method is used).

   Do not make this value too large; the results are undefined if
   YYSTACK_ALLOC_MAXIMUM < YYSTACK_BYTES (YYMAXDEPTH)
   evaluated with infinite-precision integer arithmetic.  */

#ifndef YYMAXDEPTH
# define YYMAXDEPTH 10000
#endif


#if YYERROR_VERBOSE

# ifndef yystrlen
#  if defined __GLIBC__ && defined _STRING_H
#   define yystrlen strlen
#  else
/* Return the length of YYSTR.  */
static YYSIZE_T
yystrlen (const char *yystr)
{
  YYSIZE_T yylen;
  for (yylen = 0; yystr[yylen]; yylen++)
    continue;
  return yylen;
}
#  endif
# endif

# ifndef yystpcpy
#  if defined __GLIBC__ && defined _STRING_H && defined _GNU_SOURCE
#   define yystpcpy stpcpy
#  else
/* Copy YYSRC to YYDEST, returning the address of the terminating '\0' in
   YYDEST.  */
static char *
yystpcpy (char *yydest, const char *yysrc)
{
  char *yyd = yydest;
  const char *yys = yysrc;

  while ((*yyd++ = *yys++) != '\0')
    continue;

  return yyd - 1;
}
#  endif
# endif

# ifndef yytnamerr
/* Copy to YYRES the contents of YYSTR after stripping away unnecessary
   quotes and backslashes, so that it's suitable for yyerror.  The
   heuristic is that double-quoting is unnecessary unless the string
   contains an apostrophe, a comma, or backslash (other than
   backslash-backslash).  YYSTR is taken from yytname.  If YYRES is
   null, do not copy; instead, return the length of what the result
   would have been.  */
static YYSIZE_T
yytnamerr (char *yyres, const char *yystr)
{
  if (*yystr == '"')
    {
      YYSIZE_T yyn = 0;
      char const *yyp = yystr;

      for (;;)
        switch (*++yyp)
          {
          case '\'':
          case ',':
            goto do_not_strip_quotes;

          case '\\':
            if (*++yyp != '\\')
              goto do_not_strip_quotes;
            /* Fall through.  */
          default:
            if (yyres)
              yyres[yyn] = *yyp;
            yyn++;
            break;

          case '"':
            if (yyres)
              yyres[yyn] = '\0';
            return yyn;
          }
    do_not_strip_quotes: ;
    }

  if (! yyres)
    return yystrlen (yystr);

  return yystpcpy (yyres, yystr) - yyres;
}
# endif

/* Copy into *YYMSG, which is of size *YYMSG_ALLOC, an error message
   about the unexpected token YYTOKEN for the state stack whose top is
   YYSSP.

   Return 0 if *YYMSG was successfully written.  Return 1 if *YYMSG is
   not large enough to hold the message.  In that case, also set
   *YYMSG_ALLOC to the required number of bytes.  Return 2 if the
   required number of bytes is too large to store.  */
static int
yysyntax_error (YYSIZE_T *yymsg_alloc, char **yymsg,
                yytype_int16 *yyssp, int yytoken)
{
  YYSIZE_T yysize0 = yytnamerr (YY_NULLPTR, yytname[yytoken]);
  YYSIZE_T yysize = yysize0;
  enum { YYERROR_VERBOSE_ARGS_MAXIMUM = 5 };
  /* Internationalized format string. */
  const char *yyformat = YY_NULLPTR;
  /* Arguments of yyformat. */
  char const *yyarg[YYERROR_VERBOSE_ARGS_MAXIMUM];
  /* Number of reported tokens (one for the "unexpected", one per
     "expected"). */
  int yycount = 0;

  /* There are many possibilities here to consider:
     - If this state is a consistent state with a default action, then
       the only way this function was invoked is if the default action
       is an error action.  In that case, don't check for expected
       tokens because there are none.
     - The only way there can be no lookahead present (in yychar) is if
       this state is a consistent state with a default action.  Thus,
       detecting the absence of a lookahead is sufficient to determine
       that there is no unexpected or expected token to report.  In that
       case, just report a simple "syntax error".
     - Don't assume there isn't a lookahead just because this state is a
       consistent state with a default action.  There might have been a
       previous inconsistent state, consistent state with a non-default
       action, or user semantic action that manipulated yychar.
     - Of course, the expected token list depends on states to have
       correct lookahead information, and it depends on the parser not
       to perform extra reductions after fetching a lookahead from the
       scanner and before detecting a syntax error.  Thus, state merging
       (from LALR or IELR) and default reductions corrupt the expected
       token list.  However, the list is correct for canonical LR with
       one exception: it will still contain any token that will not be
       accepted due to an error action in a later state.
  */
  if (yytoken != YYEMPTY)
    {
      int yyn = yypact[*yyssp];
      yyarg[yycount++] = yytname[yytoken];
      if (!yypact_value_is_default (yyn))
        {
          /* Start YYX at -YYN if negative to avoid negative indexes in
             YYCHECK.  In other words, skip the first -YYN actions for
             this state because they are default actions.  */
          int yyxbegin = yyn < 0 ? -yyn : 0;
          /* Stay within bounds of both yycheck and yytname.  */
          int yychecklim = YYLAST - yyn + 1;
          int yyxend = yychecklim < YYNTOKENS ? yychecklim : YYNTOKENS;
          int yyx;

          for (yyx = yyxbegin; yyx < yyxend; ++yyx)
            if (yycheck[yyx + yyn] == yyx && yyx != YYTERROR
                && !yytable_value_is_error (yytable[yyx + yyn]))
              {
                if (yycount == YYERROR_VERBOSE_ARGS_MAXIMUM)
                  {
                    yycount = 1;
                    yysize = yysize0;
                    break;
                  }
                yyarg[yycount++] = yytname[yyx];
                {
                  YYSIZE_T yysize1 = yysize + yytnamerr (YY_NULLPTR, yytname[yyx]);
                  if (! (yysize <= yysize1
                         && yysize1 <= YYSTACK_ALLOC_MAXIMUM))
                    return 2;
                  yysize = yysize1;
                }
              }
        }
    }

  switch (yycount)
    {
# define YYCASE_(N, S)                      \
      case N:                               \
        yyformat = S;                       \
      break
      YYCASE_(0, YY_("syntax error"));
      YYCASE_(1, YY_("syntax error, unexpected %s"));
      YYCASE_(2, YY_("syntax error, unexpected %s, expecting %s"));
      YYCASE_(3, YY_("syntax error, unexpected %s, expecting %s or %s"));
      YYCASE_(4, YY_("syntax error, unexpected %s, expecting %s or %s or %s"));
      YYCASE_(5, YY_("syntax error, unexpected %s, expecting %s or %s or %s or %s"));
# undef YYCASE_
    }

  {
    YYSIZE_T yysize1 = yysize + yystrlen (yyformat);
    if (! (yysize <= yysize1 && yysize1 <= YYSTACK_ALLOC_MAXIMUM))
      return 2;
    yysize = yysize1;
  }

  if (*yymsg_alloc < yysize)
    {
      *yymsg_alloc = 2 * yysize;
      if (! (yysize <= *yymsg_alloc
             && *yymsg_alloc <= YYSTACK_ALLOC_MAXIMUM))
        *yymsg_alloc = YYSTACK_ALLOC_MAXIMUM;
      return 1;
    }

  /* Avoid sprintf, as that infringes on the user's name space.
     Don't have undefined behavior even if the translation
     produced a string with the wrong number of "%s"s.  */
  {
    char *yyp = *yymsg;
    int yyi = 0;
    while ((*yyp = *yyformat) != '\0')
      if (*yyp == '%' && yyformat[1] == 's' && yyi < yycount)
        {
          yyp += yytnamerr (yyp, yyarg[yyi++]);
          yyformat += 2;
        }
      else
        {
          yyp++;
          yyformat++;
        }
  }
  return 0;
}
#endif /* YYERROR_VERBOSE */

/*-----------------------------------------------.
| Release the memory associated to this symbol.  |
`-----------------------------------------------*/

static void
yydestruct (const char *yymsg, int yytype, YYSTYPE *yyvaluep)
{
  YYUSE (yyvaluep);
  if (!yymsg)
    yymsg = "Deleting";
  YY_SYMBOL_PRINT (yymsg, yytype, yyvaluep, yylocationp);

  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  YYUSE (yytype);
  YY_IGNORE_MAYBE_UNINITIALIZED_END
}




/* The lookahead symbol.  */
int yychar;

/* The semantic value of the lookahead symbol.  */
YYSTYPE yylval;
/* Number of syntax errors so far.  */
int yynerrs;


/*----------.
| yyparse.  |
`----------*/

int
yyparse (void)
{
    int yystate;
    /* Number of tokens to shift before error messages enabled.  */
    int yyerrstatus;

    /* The stacks and their tools:
       'yyss': related to states.
       'yyvs': related to semantic values.

       Refer to the stacks through separate pointers, to allow yyoverflow
       to reallocate them elsewhere.  */

    /* The state stack.  */
    yytype_int16 yyssa[YYINITDEPTH];
    yytype_int16 *yyss;
    yytype_int16 *yyssp;

    /* The semantic value stack.  */
    YYSTYPE yyvsa[YYINITDEPTH];
    YYSTYPE *yyvs;
    YYSTYPE *yyvsp;

    YYSIZE_T yystacksize;

  int yyn;
  int yyresult;
  /* Lookahead token as an internal (translated) token number.  */
  int yytoken = 0;
  /* The variables used to return semantic value and location from the
     action routines.  */
  YYSTYPE yyval;

#if YYERROR_VERBOSE
  /* Buffer for error messages, and its allocated size.  */
  char yymsgbuf[128];
  char *yymsg = yymsgbuf;
  YYSIZE_T yymsg_alloc = sizeof yymsgbuf;
#endif

#define YYPOPSTACK(N)   (yyvsp -= (N), yyssp -= (N))

  /* The number of symbols on the RHS of the reduced rule.
     Keep to zero when no symbol should be popped.  */
  int yylen = 0;

  yyssp = yyss = yyssa;
  yyvsp = yyvs = yyvsa;
  yystacksize = YYINITDEPTH;

  YYDPRINTF ((stderr, "Starting parse\n"));

  yystate = 0;
  yyerrstatus = 0;
  yynerrs = 0;
  yychar = YYEMPTY; /* Cause a token to be read.  */
  goto yysetstate;

/*------------------------------------------------------------.
| yynewstate -- Push a new state, which is found in yystate.  |
`------------------------------------------------------------*/
 yynewstate:
  /* In all cases, when you get here, the value and location stacks
     have just been pushed.  So pushing a state here evens the stacks.  */
  yyssp++;

 yysetstate:
  *yyssp = yystate;

  if (yyss + yystacksize - 1 <= yyssp)
    {
      /* Get the current used size of the three stacks, in elements.  */
      YYSIZE_T yysize = yyssp - yyss + 1;

#ifdef yyoverflow
      {
        /* Give user a chance to reallocate the stack.  Use copies of
           these so that the &'s don't force the real ones into
           memory.  */
        YYSTYPE *yyvs1 = yyvs;
        yytype_int16 *yyss1 = yyss;

        /* Each stack pointer address is followed by the size of the
           data in use in that stack, in bytes.  This used to be a
           conditional around just the two extra args, but that might
           be undefined if yyoverflow is a macro.  */
        yyoverflow (YY_("memory exhausted"),
                    &yyss1, yysize * sizeof (*yyssp),
                    &yyvs1, yysize * sizeof (*yyvsp),
                    &yystacksize);

        yyss = yyss1;
        yyvs = yyvs1;
      }
#else /* no yyoverflow */
# ifndef YYSTACK_RELOCATE
      goto yyexhaustedlab;
# else
      /* Extend the stack our own way.  */
      if (YYMAXDEPTH <= yystacksize)
        goto yyexhaustedlab;
      yystacksize *= 2;
      if (YYMAXDEPTH < yystacksize)
        yystacksize = YYMAXDEPTH;

      {
        yytype_int16 *yyss1 = yyss;
        union yyalloc *yyptr =
          (union yyalloc *) YYSTACK_ALLOC (YYSTACK_BYTES (yystacksize));
        if (! yyptr)
          goto yyexhaustedlab;
        YYSTACK_RELOCATE (yyss_alloc, yyss);
        YYSTACK_RELOCATE (yyvs_alloc, yyvs);
#  undef YYSTACK_RELOCATE
        if (yyss1 != yyssa)
          YYSTACK_FREE (yyss1);
      }
# endif
#endif /* no yyoverflow */

      yyssp = yyss + yysize - 1;
      yyvsp = yyvs + yysize - 1;

      YYDPRINTF ((stderr, "Stack size increased to %lu\n",
                  (unsigned long int) yystacksize));

      if (yyss + yystacksize - 1 <= yyssp)
        YYABORT;
    }

  YYDPRINTF ((stderr, "Entering state %d\n", yystate));

  if (yystate == YYFINAL)
    YYACCEPT;

  goto yybackup;

/*-----------.
| yybackup.  |
`-----------*/
yybackup:

  /* Do appropriate processing given the current state.  Read a
     lookahead token if we need one and don't already have one.  */

  /* First try to decide what to do without reference to lookahead token.  */
  yyn = yypact[yystate];
  if (yypact_value_is_default (yyn))
    goto yydefault;

  /* Not known => get a lookahead token if don't already have one.  */

  /* YYCHAR is either YYEMPTY or YYEOF or a valid lookahead symbol.  */
  if (yychar == YYEMPTY)
    {
      YYDPRINTF ((stderr, "Reading a token: "));
      yychar = yylex ();
    }

  if (yychar <= YYEOF)
    {
      yychar = yytoken = YYEOF;
      YYDPRINTF ((stderr, "Now at end of input.\n"));
    }
  else
    {
      yytoken = YYTRANSLATE (yychar);
      YY_SYMBOL_PRINT ("Next token is", yytoken, &yylval, &yylloc);
    }

  /* If the proper action on seeing token YYTOKEN is to reduce or to
     detect an error, take that action.  */
  yyn += yytoken;
  if (yyn < 0 || YYLAST < yyn || yycheck[yyn] != yytoken)
    goto yydefault;
  yyn = yytable[yyn];
  if (yyn <= 0)
    {
      if (yytable_value_is_error (yyn))
        goto yyerrlab;
      yyn = -yyn;
      goto yyreduce;
    }

  /* Count tokens shifted since error; after three, turn off error
     status.  */
  if (yyerrstatus)
    yyerrstatus--;

  /* Shift the lookahead token.  */
  YY_SYMBOL_PRINT ("Shifting", yytoken, &yylval, &yylloc);

  /* Discard the shifted token.  */
  yychar = YYEMPTY;

  yystate = yyn;
  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  *++yyvsp = yylval;
  YY_IGNORE_MAYBE_UNINITIALIZED_END

  goto yynewstate;


/*-----------------------------------------------------------.
| yydefault -- do the default action for the current state.  |
`-----------------------------------------------------------*/
yydefault:
  yyn = yydefact[yystate];
  if (yyn == 0)
    goto yyerrlab;
  goto yyreduce;


/*-----------------------------.
| yyreduce -- Do a reduction.  |
`-----------------------------*/
yyreduce:
  /* yyn is the number of a rule to reduce with.  */
  yylen = yyr2[yyn];

  /* If YYLEN is nonzero, implement the default value of the action:
     '$$ = $1'.

     Otherwise, the following line sets YYVAL to garbage.
     This behavior is undocumented and Bison
     users should not rely upon it.  Assigning to YYVAL
     unconditionally makes the parser a bit smaller, and it avoids a
     GCC warning that YYVAL may be used uninitialized.  */
  yyval = yyvsp[1-yylen];


  YY_REDUCE_PRINT (yyn);
  switch (yyn)
    {
        case 24:
#line 70 "final.y" /* yacc.c:1646  */
    {insertFirst(1,(yyvsp[-1].valString),0);}
#line 1303 "final.tab.c" /* yacc.c:1646  */
    break;

  case 25:
#line 71 "final.y" /* yacc.c:1646  */
    {insertFirst(2,(yyvsp[0].valString),0);}
#line 1309 "final.tab.c" /* yacc.c:1646  */
    break;

  case 27:
#line 75 "final.y" /* yacc.c:1646  */
    {insertFirst(1,(yyvsp[0].valString),1);}
#line 1315 "final.tab.c" /* yacc.c:1646  */
    break;

  case 28:
#line 76 "final.y" /* yacc.c:1646  */
    {insertFirst(2,(yyvsp[0].valString),1);}
#line 1321 "final.tab.c" /* yacc.c:1646  */
    break;

  case 30:
#line 80 "final.y" /* yacc.c:1646  */
    {insertFirst(1,(yyvsp[0].valString),2);}
#line 1327 "final.tab.c" /* yacc.c:1646  */
    break;

  case 31:
#line 81 "final.y" /* yacc.c:1646  */
    {insertFirst(2,(yyvsp[0].valString),2);}
#line 1333 "final.tab.c" /* yacc.c:1646  */
    break;

  case 33:
#line 85 "final.y" /* yacc.c:1646  */
    {insertFirst(1,(yyvsp[0].valString),3);}
#line 1339 "final.tab.c" /* yacc.c:1646  */
    break;

  case 34:
#line 86 "final.y" /* yacc.c:1646  */
    {insertFirst(2,(yyvsp[0].valString),3);}
#line 1345 "final.tab.c" /* yacc.c:1646  */
    break;

  case 36:
#line 90 "final.y" /* yacc.c:1646  */
    {insertFirst(1, (yyvsp[0].valString),4);}
#line 1351 "final.tab.c" /* yacc.c:1646  */
    break;

  case 37:
#line 91 "final.y" /* yacc.c:1646  */
    {insertFirst(2,(yyvsp[0].valString),4);}
#line 1357 "final.tab.c" /* yacc.c:1646  */
    break;

  case 39:
#line 95 "final.y" /* yacc.c:1646  */
    {insertnumero(1,cantidadtonumero((yyvsp[-1].valString)),4);}
#line 1363 "final.tab.c" /* yacc.c:1646  */
    break;

  case 40:
#line 96 "final.y" /* yacc.c:1646  */
    {insertnumero(1,cantidadtonumero((yyvsp[-1].valString)),4);}
#line 1369 "final.tab.c" /* yacc.c:1646  */
    break;

  case 41:
#line 97 "final.y" /* yacc.c:1646  */
    {insertnumero(1,(yyvsp[-1].valInt),4);}
#line 1375 "final.tab.c" /* yacc.c:1646  */
    break;

  case 42:
#line 98 "final.y" /* yacc.c:1646  */
    {insertnumero(1,(yyvsp[-1].valInt),4);}
#line 1381 "final.tab.c" /* yacc.c:1646  */
    break;

  case 44:
#line 101 "final.y" /* yacc.c:1646  */
    {insertnumero(1,dificultadtonumero((yyvsp[0].valString)),4);}
#line 1387 "final.tab.c" /* yacc.c:1646  */
    break;

  case 45:
#line 102 "final.y" /* yacc.c:1646  */
    {insertnumero(1,dificultadtonumero((yyvsp[0].valString)),4);}
#line 1393 "final.tab.c" /* yacc.c:1646  */
    break;

  case 46:
#line 103 "final.y" /* yacc.c:1646  */
    {insertnumero(1,dificultadtonumero((yyvsp[0].valString)),4);}
#line 1399 "final.tab.c" /* yacc.c:1646  */
    break;

  case 47:
#line 104 "final.y" /* yacc.c:1646  */
    {insertnumero(1,(yyvsp[-1].valInt),4);}
#line 1405 "final.tab.c" /* yacc.c:1646  */
    break;

  case 48:
#line 105 "final.y" /* yacc.c:1646  */
    {insertnumero(1,(yyvsp[-1].valInt),4);}
#line 1411 "final.tab.c" /* yacc.c:1646  */
    break;

  case 49:
#line 106 "final.y" /* yacc.c:1646  */
    {insertnumero(1,(yyvsp[-1].valInt),4);}
#line 1417 "final.tab.c" /* yacc.c:1646  */
    break;

  case 51:
#line 110 "final.y" /* yacc.c:1646  */
    {insertnumero(1,dificultadtonumero((yyvsp[0].valString)),4);}
#line 1423 "final.tab.c" /* yacc.c:1646  */
    break;

  case 52:
#line 111 "final.y" /* yacc.c:1646  */
    {insertnumero(1,dificultadtonumero((yyvsp[0].valString)),4);}
#line 1429 "final.tab.c" /* yacc.c:1646  */
    break;

  case 53:
#line 112 "final.y" /* yacc.c:1646  */
    {insertnumero(1,dificultadtonumero((yyvsp[0].valString)),4);}
#line 1435 "final.tab.c" /* yacc.c:1646  */
    break;

  case 54:
#line 113 "final.y" /* yacc.c:1646  */
    {insertnumero(1,(yyvsp[-1].valInt),4);}
#line 1441 "final.tab.c" /* yacc.c:1646  */
    break;

  case 55:
#line 114 "final.y" /* yacc.c:1646  */
    {insertnumero(1,(yyvsp[-1].valInt),4);}
#line 1447 "final.tab.c" /* yacc.c:1646  */
    break;

  case 56:
#line 115 "final.y" /* yacc.c:1646  */
    {insertnumero(1,(yyvsp[-1].valInt),4);}
#line 1453 "final.tab.c" /* yacc.c:1646  */
    break;


#line 1457 "final.tab.c" /* yacc.c:1646  */
      default: break;
    }
  /* User semantic actions sometimes alter yychar, and that requires
     that yytoken be updated with the new translation.  We take the
     approach of translating immediately before every use of yytoken.
     One alternative is translating here after every semantic action,
     but that translation would be missed if the semantic action invokes
     YYABORT, YYACCEPT, or YYERROR immediately after altering yychar or
     if it invokes YYBACKUP.  In the case of YYABORT or YYACCEPT, an
     incorrect destructor might then be invoked immediately.  In the
     case of YYERROR or YYBACKUP, subsequent parser actions might lead
     to an incorrect destructor call or verbose syntax error message
     before the lookahead is translated.  */
  YY_SYMBOL_PRINT ("-> $$ =", yyr1[yyn], &yyval, &yyloc);

  YYPOPSTACK (yylen);
  yylen = 0;
  YY_STACK_PRINT (yyss, yyssp);

  *++yyvsp = yyval;

  /* Now 'shift' the result of the reduction.  Determine what state
     that goes to, based on the state we popped back to and the rule
     number reduced by.  */

  yyn = yyr1[yyn];

  yystate = yypgoto[yyn - YYNTOKENS] + *yyssp;
  if (0 <= yystate && yystate <= YYLAST && yycheck[yystate] == *yyssp)
    yystate = yytable[yystate];
  else
    yystate = yydefgoto[yyn - YYNTOKENS];

  goto yynewstate;


/*--------------------------------------.
| yyerrlab -- here on detecting error.  |
`--------------------------------------*/
yyerrlab:
  /* Make sure we have latest lookahead translation.  See comments at
     user semantic actions for why this is necessary.  */
  yytoken = yychar == YYEMPTY ? YYEMPTY : YYTRANSLATE (yychar);

  /* If not already recovering from an error, report this error.  */
  if (!yyerrstatus)
    {
      ++yynerrs;
#if ! YYERROR_VERBOSE
      yyerror (YY_("syntax error"));
#else
# define YYSYNTAX_ERROR yysyntax_error (&yymsg_alloc, &yymsg, \
                                        yyssp, yytoken)
      {
        char const *yymsgp = YY_("syntax error");
        int yysyntax_error_status;
        yysyntax_error_status = YYSYNTAX_ERROR;
        if (yysyntax_error_status == 0)
          yymsgp = yymsg;
        else if (yysyntax_error_status == 1)
          {
            if (yymsg != yymsgbuf)
              YYSTACK_FREE (yymsg);
            yymsg = (char *) YYSTACK_ALLOC (yymsg_alloc);
            if (!yymsg)
              {
                yymsg = yymsgbuf;
                yymsg_alloc = sizeof yymsgbuf;
                yysyntax_error_status = 2;
              }
            else
              {
                yysyntax_error_status = YYSYNTAX_ERROR;
                yymsgp = yymsg;
              }
          }
        yyerror (yymsgp);
        if (yysyntax_error_status == 2)
          goto yyexhaustedlab;
      }
# undef YYSYNTAX_ERROR
#endif
    }



  if (yyerrstatus == 3)
    {
      /* If just tried and failed to reuse lookahead token after an
         error, discard it.  */

      if (yychar <= YYEOF)
        {
          /* Return failure if at end of input.  */
          if (yychar == YYEOF)
            YYABORT;
        }
      else
        {
          yydestruct ("Error: discarding",
                      yytoken, &yylval);
          yychar = YYEMPTY;
        }
    }

  /* Else will try to reuse lookahead token after shifting the error
     token.  */
  goto yyerrlab1;


/*---------------------------------------------------.
| yyerrorlab -- error raised explicitly by YYERROR.  |
`---------------------------------------------------*/
yyerrorlab:

  /* Pacify compilers like GCC when the user code never invokes
     YYERROR and the label yyerrorlab therefore never appears in user
     code.  */
  if (/*CONSTCOND*/ 0)
     goto yyerrorlab;

  /* Do not reclaim the symbols of the rule whose action triggered
     this YYERROR.  */
  YYPOPSTACK (yylen);
  yylen = 0;
  YY_STACK_PRINT (yyss, yyssp);
  yystate = *yyssp;
  goto yyerrlab1;


/*-------------------------------------------------------------.
| yyerrlab1 -- common code for both syntax error and YYERROR.  |
`-------------------------------------------------------------*/
yyerrlab1:
  yyerrstatus = 3;      /* Each real token shifted decrements this.  */

  for (;;)
    {
      yyn = yypact[yystate];
      if (!yypact_value_is_default (yyn))
        {
          yyn += YYTERROR;
          if (0 <= yyn && yyn <= YYLAST && yycheck[yyn] == YYTERROR)
            {
              yyn = yytable[yyn];
              if (0 < yyn)
                break;
            }
        }

      /* Pop the current state because it cannot handle the error token.  */
      if (yyssp == yyss)
        YYABORT;


      yydestruct ("Error: popping",
                  yystos[yystate], yyvsp);
      YYPOPSTACK (1);
      yystate = *yyssp;
      YY_STACK_PRINT (yyss, yyssp);
    }

  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  *++yyvsp = yylval;
  YY_IGNORE_MAYBE_UNINITIALIZED_END


  /* Shift the error token.  */
  YY_SYMBOL_PRINT ("Shifting", yystos[yyn], yyvsp, yylsp);

  yystate = yyn;
  goto yynewstate;


/*-------------------------------------.
| yyacceptlab -- YYACCEPT comes here.  |
`-------------------------------------*/
yyacceptlab:
  yyresult = 0;
  goto yyreturn;

/*-----------------------------------.
| yyabortlab -- YYABORT comes here.  |
`-----------------------------------*/
yyabortlab:
  yyresult = 1;
  goto yyreturn;

#if !defined yyoverflow || YYERROR_VERBOSE
/*-------------------------------------------------.
| yyexhaustedlab -- memory exhaustion comes here.  |
`-------------------------------------------------*/
yyexhaustedlab:
  yyerror (YY_("memory exhausted"));
  yyresult = 2;
  /* Fall through.  */
#endif

yyreturn:
  if (yychar != YYEMPTY)
    {
      /* Make sure we have latest lookahead translation.  See comments at
         user semantic actions for why this is necessary.  */
      yytoken = YYTRANSLATE (yychar);
      yydestruct ("Cleanup: discarding lookahead",
                  yytoken, &yylval);
    }
  /* Do not reclaim the symbols of the rule whose action triggered
     this YYABORT or YYACCEPT.  */
  YYPOPSTACK (yylen);
  YY_STACK_PRINT (yyss, yyssp);
  while (yyssp != yyss)
    {
      yydestruct ("Cleanup: popping",
                  yystos[*yyssp], yyvsp);
      YYPOPSTACK (1);
    }
#ifndef yyoverflow
  if (yyss != yyssa)
    YYSTACK_FREE (yyss);
#endif
#if YYERROR_VERBOSE
  if (yymsg != yymsgbuf)
    YYSTACK_FREE (yymsg);
#endif
  return yyresult;
}
#line 118 "final.y" /* yacc.c:1906  */


int main(int argc, char *argv[]) {
    extern FILE *yyin;

    switch (argc) {
        case 1:	yyin=stdin;
                yyparse();
                break;
        case 2: yyin = fopen(argv[1], "r");
                if (yyin == NULL) {
                    printf("ERROR: No se ha podido abrir el fichero.\n");
                }
                else {
                    yyparse();
                    fclose(yyin);
                }
                break;
        default: printf("ERROR: Demasiados argumentos.\nSintaxis: %s [fichero_entrada]\n\n", argv[0]);
    }
    printf("%s\n",getWhere());
    return 0;
}

void yyerror (char const *s) {
    fprintf (stderr, "%s\n", s);
}

int numLists = 10;

struct node *headIngredients = NULL;
struct node *currentIngredients = NULL;

struct node *headUtensils = NULL;
struct node *currentUtensils = NULL;

struct node *headGeneral = NULL;
struct node *currentGeneral = NULL;

struct node *headGeneralNo = NULL;
struct node *currentGeneralNo = NULL;

struct node *headQuiero = NULL;
struct node *currentQuiero = NULL;

struct node* createList(char* name){ printf("%s\n",name);}

int cantidadtonumero(char* ctiempo){

	if (!strcmp(ctiempo,"poco"))	return 15;
	if (!strcmp(ctiempo,"medio"))	return 30;
	if (!strcmp(ctiempo,"mucho"))	return 45;
	if (!strcmp(ctiempo,"bastante"))return 60;
	return 0;

		
}

int dificultadtonumero(char* cdificultad){
	
	if (!strcmp(cdificultad,"sencillo"))	return 1;
	if (!strcmp(cdificultad,"fácil"))	return 3;
	if (!strcmp(cdificultad,"medio"))	return 5;
	if (!strcmp(cdificultad,"difícil"))	return 7;
	if (!strcmp(cdificultad,"complicado"))	return 9;
	if (!strcmp(cdificultad,"gournet"))	return 10;
	return 0;

		
}

void insertnumero (int key, int data, int list){
char* text=(char *)malloc( sizeof(data));

sprintf(text, "%d",data);
insertFirst(key,text,list);
}
void printList(int list) {
    struct node *ptr = NULL;
    switch(list){
        case 0: ptr = headIngredients; break;
        case 1: ptr = headUtensils; break;
        case 2: ptr = headGeneral; break;
        case 3: ptr = headGeneralNo; break;
        case 4: ptr = headQuiero; break;
    }
    printf("\n[ ");

    while(ptr != NULL) {
        printf("(%s) ",ptr->data);
        ptr = ptr->next;
    }

    printf(" ]\n");
}

char* appendString(char* output,char* cpyString){
    char * newString = (char *)malloc( strlen(output)  + strlen(cpyString) + 1);
    strcpy(newString,output);
    strcat(newString,cpyString);
    return newString;
}

char* appendLists(char* output,char* inputList){
    int extraLen = 1;
    if(strlen(output)){
        extraLen+=2;
    }
    char * newList = (char *)malloc( strlen(output)  + strlen(inputList) + extraLen);
    strcpy(newList,output);
    if(strlen(output)){
        strcat(newList, ", ");
    }
    strcat(newList,inputList);
    return newList;
}


char* getWhereLists(int list) {
    struct node *ptr = NULL;
    char* output = "";
    switch(list){
        case 0: ptr = headIngredients; break;
        case 1: ptr = headUtensils; break;
        case 2: ptr = headGeneral; break;
        case 3: ptr = headGeneralNo; break;
        case 4: ptr = headQuiero; break;
    }
    while(ptr != NULL) {
        output = appendString(output,"\"");
        output = appendString(output,ptr->data);
        output = appendString(output,"\", ");
        ptr = ptr->next;
    }
    char * trueoutput = (char *) malloc(strlen(output));
    strcpy(trueoutput,output);
    trueoutput[strlen(output)-2]=0;
    //printf("Lists: %s\n",trueoutput);
    return trueoutput;
}

int* getLists(){
    int *arr=malloc(numLists);
    for(int i=0;i<numLists;i++){
        arr[i]=isEmpty(i)^1;
    }
    return arr;
}

char* appendQuery(char* output,char* input, char* op, char* column1, char* column2 ){
    int written = strlen(output);
    if(strlen(input)){
        if(!written){
            if(!strcmp(op,"AND")){
                output = appendString(output,"WHERE \"");
            }else{
                output = appendString(output,"WHERE ( (\"");
            }
            output = appendString(output, column1);
            if(!strcmp(op,"NOR")){
                output = appendString(output, "\" NOT IN (");
            }else{
                output = appendString(output, "\" IN (");
            }
        }else{
            if(!strcmp(op,"AND")){
                output = appendString(output," AND \"");
            }else{
                output = appendString(output," AND ( (\"");
            }
            output = appendString(output, column1);
            if(!strcmp(op,"NOR")){
                output = appendString(output, "\" NOT IN (");
            }else{
                output = appendString(output, "\" IN (");
            }
        }

        output = appendString(output,input);
        if(!strcmp(op,"AND")){
            output = appendString(output, ")");
        }else{
            if(!strcmp(op,"OR")){
                output = appendString(output, ") ) OR (\"");
                output = appendString(output, column2);
                output = appendString(output, "\" IN (");
            }else{
                output = appendString(output, "\" NOT IN (");
                output = appendString(output, column2);
                output = appendString(output, "\" NOT IN (");
            }
            output = appendString(output,input);
            output = appendString(output, ") ) )");
        }
    }
    return output;
}

/*
char* appendAND(char* output,char* input, char* column){
    int written = strlen(output);
    if(strlen(input)){
        if(!written){
            output = appendString(output,"WHERE \"");
            output = appendString(output, column);
            output = appendString(output, "\" IN (");
        }else{
            output = appendString(output," AND \"");
            output = appendString(output, column);
            output = appendString(output, "\" IN (");
        }

        output = appendString(output,input);
        output = appendString(output, ")");
    }
    return output;
}

char* appendOR(char* output,char* input, char* column1, char* column2){
    int written = strlen(output);
    if(strlen(input)){
        if(!written){
            output = appendString(output,"WHERE ( (\"");
            output = appendString(output, column1);
            output = appendString(output, "\" IN (");
        }else{
            output = appendString(output," AND ( (\"");
            output = appendString(output, column1);
            output = appendString(output, "\" IN (");
        }

        output = appendString(output,input);
        output = appendString(output, ") ) OR (\"");
        output = appendString(output, column2);
        output = appendString(output, "\" IN (");
        output = appendString(output,input);
        output = appendString(output, ") ) )");
    }
    return output;
}

char* appendNOR(char* output,char* input, char* column1, char* column2){
    int written = strlen(output);
    if(strlen(input)){
        if(!written){
            output = appendString(output,"WHERE ( (\"");
            output = appendString(output, column1);
            output = appendString(output, "\" NOT IN (");
        }else{
            output = appendString(output," AND ( (\"");
            output = appendString(output, column1);
            output = appendString(output, "\" NOT IN (");
        }

        output = appendString(output,input);
        output = appendString(output, ") ) AND (\"");
        output = appendString(output, column2);
        output = appendString(output, "\" NOT IN (");
        output = appendString(output,input);
        output = appendString(output, ") ) )");
    }
    return output;
}
*/

char* getWhere() {
    char* output = "";
    int* lists = getLists();
    char* listIngredients = "";
    char* listUtensils = "";
    char* listIngredientsOR = "";
    char* listIngredientsNOR = "";
    char* listQuiero = "";
    for(int i = 0;i<numLists;i++){
        if(lists[i]){
            char* whereClause = NULL;
            char* tmp = NULL;
            switch(i){
                case 0: listIngredients = appendLists(listIngredients,getWhereLists(0));
                        break;
                case 1: listUtensils = appendLists(listUtensils,getWhereLists(1));
                        break;
                case 2: listIngredientsOR = appendLists(listIngredientsOR,getWhereLists(2));
                        break;
                case 3: listIngredientsNOR = appendLists(listIngredientsNOR,getWhereLists(3));
                        break;
                case 4: listQuiero = appendLists(listQuiero,getWhereLists(4));
                        break;
            }
        }
    }
    int written = 0;
/*
        output = appendAND(output,listIngredients,"INGREDIENT");
        output = appendAND(output,listUtensils,"UTENSIL");
        output = appendOR(output,listIngredientsOR,"INGREDIENT","UTENSIL");
        output = appendNOR(output,listIngredientsNOR,"INGREDIENT","UTENSIL");
*/
    output = appendQuery(output,listIngredients,"AND","INGREDIENT",NULL);
    output = appendQuery(output,listUtensils,"AND","UTENSIL",NULL);
    output = appendQuery(output,listIngredientsOR,"OR","INGREDIENT","UTENSIL");
    output = appendQuery(output,listIngredientsNOR,"NOR","INGREDIENT","UTENSIL");
    output = appendQuery(output,listQuiero,"AND","RESULTADO",NULL);

    return output;
}

void insertFirst(int key, char * data, int list) {
    struct node *link = (struct node*) malloc(sizeof(struct node));
    char * inputData = NULL;
    if(key==1){
        struct node* element = pop(list);
        if(element==NULL){
            inputData = (char *) malloc(1 + strlen(data));
            strcpy(inputData, data);
        }else{
            inputData = (char *) malloc(1 + strlen(element->data)+ strlen(data) + 1);
            strcpy(inputData, element->data);
            strcat(inputData, " ");
            strcat(inputData, data);
        }
    }else{
        inputData = (char *) malloc(1 + strlen(data));
        strcpy(inputData, data);
    }
    link->key = key;
    link->data = inputData;

    switch(list){
        case 0: link->next = headIngredients; headIngredients = link; break;
        case 1: link->next = headUtensils; headUtensils = link; break;
        case 2: link->next = headGeneral; headGeneral = link; break;
        case 3: link->next = headGeneralNo; headGeneralNo = link; break;
        case 4: link->next = headQuiero; headQuiero = link; break;
    }
}

int isEmpty(int list) {
    switch(list){
        case 0: return headIngredients == NULL; break;
        case 1: return headUtensils == NULL; break;
        case 2: return headGeneral == NULL; break;
        case 3: return headGeneralNo == NULL; break;
        case 4: return headQuiero == NULL; break;
    }
}

int getLength(int list) {
    struct node *ptr = NULL;
    int length = 0;
    switch(list){
        case 0: ptr = headIngredients; break;
        case 1: ptr = headUtensils; break;
        case 2: ptr = headGeneral; break;
        case 3: ptr = headGeneralNo; break;
        case 4: ptr = headQuiero; break;
    }
    while(ptr != NULL) { length++; ptr = ptr->next;}
    return length;
}

struct node* pop(int list){
    struct node* current = NULL;

    switch(list){
        case 0: current = headIngredients; if (current == NULL){ return NULL;} else {headIngredients = headIngredients->next; return current;} break;
        case 1: current = headUtensils; if (current == NULL){ return NULL;} else {headUtensils = headUtensils->next; return current;} break;
        case 2: current = headGeneral; if (current == NULL){ return NULL;} else {headGeneral = headGeneral->next; return current;} break;
        case 3: current = headGeneralNo; if (current == NULL){ return NULL;} else {headGeneralNo = headGeneralNo->next; return current;} break;
        case 4: current = headQuiero; if (current == NULL){ return NULL;} else {headQuiero = headQuiero->next; return current;} break;
    }
}
