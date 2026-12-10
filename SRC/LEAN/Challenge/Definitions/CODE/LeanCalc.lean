import Challenge.Definitions.CODE.Phase2

-- copied from "CODE/LeanCalc.lean:396-404"
section
open Lean
def moveCell (i : Nat) (direction : String) (size : Nat := 2600) : Nat :=
  match direction with
  | "down" => if i+26 < size then i+26 else i
  | "up" => if i >= 26 then i-26 else i
  | "left" => if i%26 > 0 then i-1 else i
  | "right" => if i%26 < 25 then i+1 else i
  | "next" => min (size-1) (i+1)
  | "previous" => i-1
  | _ => i
end
