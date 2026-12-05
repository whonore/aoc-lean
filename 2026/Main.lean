import Aoc

def main (args : List String) : IO UInt32 :=
  match args with
  | [day, part] => Aoc.go day part "input.txt"
  | [day, part, "test"] => Aoc.go day part "test.txt"
  | _ => do
    IO.eprintln "Expected day + part"
    pure 1
