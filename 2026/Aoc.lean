module

import Aoc.Day01

namespace Aoc

public def go (day : String) (part : String) (input : String) : IO UInt32 :=
  match day with
  | "1" => Aoc.Day01.go part input
  | _ => do
    IO.eprintln s!"Unrecognized day: {day}"
    pure 1
