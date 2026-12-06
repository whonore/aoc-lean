module

import Std.Data.HashMap

namespace Aoc.Day02.Part1

structure Robot where
  position : Nat

def Robot.new : Robot := { position := 0 }

def Robot.stepTo (r : Robot) (target : Char) : Robot :=
  let waypoints := "roygbv"
  let curIdx := r.position % waypoints.length
  let targetIdx := waypoints.chars.toList.idxOf? target
  let step := if h : targetIdx.isSome
    then
      let targetIdx := targetIdx.get h
      if curIdx < targetIdx
        then targetIdx - curIdx
        else targetIdx + waypoints.length - curIdx
    else
      0
  { position := r.position + step }

def Robot.run (r : Robot) (prog : String) : Robot :=
  prog.foldl Robot.stepTo r

public def go (input : String) : Nat :=
  let r := Robot.new.run input
  r.position

example : go "roygbv" = 11 := by cbv; simp; cbv
example : go "vbgyor" = 30 := by cbv; simp; cbv
example : go "vvvvvv" = 35 := by cbv; simp; cbv
