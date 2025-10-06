module lexer

pub type token
  LBRACKET
  RBRACKET
  INT(int:int)
  OPERATOR(op:string)
  ID(id:string)

pub effect lex<a>
  fun lex(c:a): ()

pub effect ctl parse(t:token): ()

pub fun tokenizer(action: ()-> <lex<char>, lex<string>|e> a): <lex<string>|e> a
  var current := ""
  fun flush()
    val temp = current
    current := ""
    if temp == "" then () else lex(temp)

  with fun lex(c)
    match c
      ' '  -> flush()
      '\n' -> flush()
      _    ->
        if c.is-alpha-num() then
          current := current ++ c.string
        else
          flush()
          lex(c.string)
  action()


pub fun unwrap(x: maybe<a>): exn a
  match x
    Just(x) -> x

pub fun lexer(action: () -> <lex<string>, parse, exn|e> a): <parse, exn|e> a
  with fun lex(str: string)
    match str
      "(" -> parse(LBRACKET)
      ")" -> parse(RBRACKET)
      "*" -> parse(OPERATOR("*"))
      "+" -> parse(OPERATOR("+"))
      "-" -> parse(OPERATOR("-"))
      _   ->
        val cs = str.list
        if      cs.all(is-alpha) then parse(ID(str))
        else if cs.all(is-digit) then parse(INT(str.parse-int.unwrap))
        else throw-exn(Exception("unable to parse token", ExnError))
  action()
