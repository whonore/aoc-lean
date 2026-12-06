module

import Std.Data.HashMap

namespace Aoc.Day02.Part2

structure Robot where
  position : Nat

def waypoints := "roygbv".chars.toList

def Robot.new : Robot := { position := 0 }

def Robot.stepTo (r : Robot) (target : Char) : Robot :=
  let curIdx := r.position % waypoints.length
  let targetIdx := waypoints.idxOf? target
  let step := if h : targetIdx.isSome
    then
      let targetIdx := targetIdx.get h
      if curIdx < targetIdx
        then targetIdx - curIdx
        else targetIdx + waypoints.length - curIdx
    else
      0
  { position := r.position + step }

def Robot.run (r : Robot) (prog : List Char) : Robot :=
  prog.foldl Robot.stepTo r

def dist (c1 c2 : Char) : Nat :=
  let idx1 := waypoints.idxOf c1
  let idx2 := waypoints.idxOf c2
  if idx1 < idx2 then idx2 - idx1 else idx2 + waypoints.length - idx1

def reorder' (prog : List Char) (newProg : List Char) (cur : Char) : List Char :=
  if hempty : prog == []
    then newProg.reverse
    else
      let next := prog.maxIdxOn (dist cur) (by grind)
      have : next < prog.length := by apply List.maxIdxOn_lt_length
      let prog' := prog.eraseIdx next
      have : prog'.length < prog.length := by grind
      reorder' prog' (prog[next] :: newProg) prog[next]
  termination_by prog.length

def reorder (prog : List Char) : List Char :=
  reorder' prog [] 'r'

public def go (input : String) : Nat :=
  let prog := input.trimAscii.chars.toList
  let prog := reorder prog
  let r := Robot.new.run prog
  r.position

/-- info: ['r', 'v', 'v', 'v', 'b', 'g'] -/
#guard_msgs in #eval reorder "vrvbvg".toList

/-- info: 33 -/
#guard_msgs in #eval go "vrvbvg"

/-- info: 55 -/
#guard_msgs in #eval go "groovyyoyo"

/-- info: 103 -/
#guard_msgs in #eval go "roygbvroygbvroygbv"

theorem reorder'_permutation : List.Perm (prog ++ prog') (reorder' prog prog' cur) := by
  fun_induction (reorder' prog prog' cur) with
  | case1 => grind
  | case2 prog _ _ _ next _ _ _ _ =>
    suffices prog = prog.take next ++ prog[next] :: prog.drop (next + 1) by grind
    simp [List.take_append_drop, List.getElem_cons_drop]

theorem reorder_permutation : List.Perm prog (reorder prog) := by
  suffices _ : List.Perm (prog ++ []) (reorder prog) by grind
  apply reorder'_permutation
