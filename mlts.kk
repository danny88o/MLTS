module mlts

import std/os/readline

import std/core/string

import std/num/float64
import std/num/ddouble

import std/time/chrono
import std/time/instant
import std/time/utc
import std/time/timestamp

import std/os/env
import std/os/file
import std/os/path

pub fun iter(ys:c, f: a -> e b, ?list: c -> list<a>): e ()
  ys.list.map(f)
  ()

effect fun echo(s: string): ()

effect ctl quit(): ()

effect timing
  fun toggle_time(): ()
  fun timer_on(): bool

effect fun help(): ()

// effect history
//   fun record(s: string): ()
//   fun prev(): string
//   fun next(): string


alias command_t = <help, echo> // For commands that are timable
alias command = <quit, timing, command_t>

fun handle_echo(action: () -> <echo, console|e> a): <console|e> a
  with handler
    fun echo(s: string)
      println(s)
  action()

fun handle_quit(action: () -> <quit|e> a): e ()
  with ctl quit()
    ()
  action()
  ()

fun handle_timing(action: () -> <timing, ndet, utc, console, command_t|e> a): <ndet, utc, console, command_t|e> a
  var time_on := False
  fun timeit(command)
    if time_on then
      val start_time = now().timestamp.timespan-noleap
      command()
      val end_time = now().timestamp.timespan-noleap
      val exec_time = end_time - start_time
      println("Exec Time: " ++ exec_time.show)
    else
      command()
  with handler
    fun toggle_time()
      time_on := !time_on
    fun timer_on()
      time_on
  with override fun help()
    timeit(help)
  with override fun echo(s: string)
    timeit(fn () { echo(s) })
  action()

fun handle_help(action: () -> <help, console|e> a): <console|e> a
  with fun help()
    println("Commands: \n\tquit   - exit the REPL\n\ttiming - toggle timing of commands\n\thelp   - show this help message")
  action()

fun handle_command(action: () -> <command, ndet, utc, console|e> a): <ndet, utc, console|e> ()
  with handle_quit
  with handle_echo
  with handle_help
  with handle_timing
  action()

// struct history_tracker
//   lower: list<string>
//   upper: list<string>

// fun record_history(action: () -> <history|e> a): <history|e> a
//   var hist: history_tracker := History_tracker(Nil, Nil)
//   with handler
//     fun record(s: string)
//       hist := History_tracker(Nil, s :: hist.upper ++ hist.lower)
//     fun prev()
//       match hist
//         History_tracker(l, Cons(s, u)) ->
//           hist := History_tracker(l.append([s]), u)
//           print("\rmlts> " ++ s)
//     fun next()
//       if pos < len(hist) - 1 then
//         pos := pos + 1
//       if pos < len(hist) then
//         hist[pos]
//       else
//         ""
//   action()




fun parse_line(l: string)
  match l
    "quit"   -> {echo("byee!"); quit();}
    "timing" -> toggle_time()
    "help"   -> help()
    _        -> echo(l)

fun loop()
  while {True}
    print("mlts> ")
    parse_line(readline())

pub fun main()
  match get-args()
    Nil -> // REPL mode
      with handle_command()
      loop()
    Cons("-f", Cons(name, Nil)) ->
      println("Opening: " ++ name)
      val file = read-text-file(name.path)
      println(file)
    _ ->
      println("Undefined action")
