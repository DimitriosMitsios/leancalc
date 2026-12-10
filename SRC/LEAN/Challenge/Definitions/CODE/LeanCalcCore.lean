import Init.Data.Rat
import Challenge.Definitions.CODE.SparseGrid

-- copied from "CODE/LeanCalcCore.lean:7-7"
section
open Lean
def rowCount : Nat := 100
end

-- copied from "CODE/LeanCalcCore.lean:8-8"
section
open Lean
def colCount : Nat := 26
end

-- copied from "CODE/LeanCalcCore.lean:9-9"
section
open Lean
def emptySheet : Sheet := Sheet.blank (rowCount * colCount)
end
