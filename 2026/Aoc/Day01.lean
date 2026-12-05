module

import Aoc.Day01.Part1

namespace Aoc.Day01

def root := System.mkFilePath ["Aoc", "Day01"]

public def go (part : String) (input : String) : IO UInt32 := do
  match part with
  | "1" => Aoc.Day01.Part1.go (root / input)
  | _ => do
    IO.eprintln s!"Invalid part: {part}"
    pure 1
