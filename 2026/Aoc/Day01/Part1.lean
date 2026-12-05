module

namespace Aoc.Day01.Part1

public def go (input : System.FilePath) : IO UInt32 := do
  let x ← IO.FS.readFile input
  IO.println x
  pure 0
