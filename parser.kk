module parser

import ast

import std/text/parse

fun pliteral(): parse expr
  Literal(many1(alpha-num).string)

fun psexpr(): <parse, div> expr
  char('(')
  val e = pexprs()
  char(')')
  SExpr(e)

fun pexpr(): <parse, div> expr
  pliteral || psexpr

fun pexprs()
  sep-by1(pexpr, whitespace)

fun pprogram()
  Program(pexprs())

fun main()
  println(maybe(parse("(2 2)".slice, pprogram)))
