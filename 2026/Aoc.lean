module

import Aoc.Day01
import Aoc.Day02

namespace Aoc

public def go (day : String) (part : String) (input : String) : IO UInt32 :=
  match day with
  | "1" => Aoc.Day01.go part input
  | "2" => Aoc.Day02.go part input
  | _ => do
    IO.eprintln s!"Unrecognized day: {day}"
    pure 1
