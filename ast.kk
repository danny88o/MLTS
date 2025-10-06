module ast

pub type expr
  Literal(s:string)
  SExpr(exprs:list<expr>)

pub struct program {exprs: list<expr>}


fun join(l:list<a>, sep:string, ?show: a -> e string): e string
  match l
    Nil -> ""
    Cons(x, Nil) -> x.show
    Cons(x, xs)  -> x.show ++ sep ++ xs.join(sep)

pub fun expr/show(l:expr): div string
  match l
    Literal(s)   ->  s
    SExpr(exprs:list<expr>) -> "(" ++ exprs.join(" ") ++ ")"

pub fun program/show(p:program)
  p.exprs.show
