/*
 * tlex.c -- the lexical analyzer for icont.
 */

/* #include "../h/gsupport.h" */
#undef T_Real
#undef T_String
#undef T_Cset
#include "lexdef.h"
#include "ttoken.h"
#include "tree.h"
#include "tproto.h"
#include "parserr.h"
#include "lextab.h"
#include "yylex.h"
#include "error.h"
