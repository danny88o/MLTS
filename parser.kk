module parser

import ast
import lexer


pub fun expr_producer(action: () -> <parse|e> a): e a
  var stack := Nil

  fun push(e)
    stack := (Cons(Right(e), stack))

  fun reduce()
    fun red(cur, rest)
      match rest
        Nil -> ()
        Cons(Left(Lb), rest) -> 
          stack := rest
          push(Sexpr(cur))
        Cons(a, rest) -> red(cur, rest)
        

    exprs 

  with fun parse(t)
    match t
      LBRACKET    -> push(Expr(Int(5)))
      RBRACKET    -> reduce()
      INT(x)      -> push(Expr(Int(x)))
      OPERATOR(x) -> push(Expr(Symbol(x)))
      ID(x)       -> push(Expr(Symbol(x)))

  action()
  reduce()

// pub fun parse_program(action: () -> <ast<expr>, ast<program>|e> a): <ast<program>|e> ()
//   var exprs := Nil
//   fun run()
//     with fun ast(expr: expr)
//       exprs := exprs ++ [expr]
//     action()
//   run()
//   ast(Program(exprs))

// pub fun parse_expr(action: () -> <ast<literal>, ast<expr>|e> a): <ast<expr>|e> a
//   with fun ast(lit)
//     ast(Expr(lit))
//   action()

// pub fun parse_literal(action: () -> <parse, ast<literal>|e> a): <ast<literal>|e> a
//   with ctl parse(lit)
//     match lit
//       OPERATOR(x) ->
//         ast(Symbol(x))
//         resume(())
//       ID(x)       ->
//         ast(Symbol(x))
//         resume(())
//       INT(x)  ->
//         ast(ast/Int(x))
//         resume(())
//       LBRACKET ->
//         with parse_expr()
//         resume(())
//       _ -> resume(())
//   action()


// pub fun parse_bexpr(action: () -> <parse, ast<expr>|e> a): <ast<expr>, parse|e> a
//   var exprs := Nil
//   with override fun parse(t)
//     match t
//       LBRACKET -> ()
//       other   -> parse(other)
//   action()
//   ast/Bexpr(exprs.reverse)



// fun parser(action: () -> <parse|e> a): e a
