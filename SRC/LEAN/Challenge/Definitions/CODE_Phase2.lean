import Challenge.Definitions.CODE_LeanCalcCore

-- copied from "CODE/Phase2.lean:5-17"
section
open Lean
namespace Phase2
structure CellStyle where
  cell : Nat
  numberFormat : String := "general"
  bold : Bool := false
  italic : Bool := false
  underline : Bool := false
  strike : Bool := false
  foreground : String := "#202124"
  background : String := "#ffffff"
  fontFamily : String := "default"
  fontSize : Nat := 13
  textLayout : String := "clip"
  deriving Inhabited, BEq
end Phase2
end

-- copied from "CODE/Phase2.lean:28-32"
section
open Lean
namespace Phase2
structure ColumnStyle where
  column : Nat
  width : Nat := 105
  alignment : String := "w"
  deriving Inhabited, BEq
end Phase2
end

-- copied from "CODE/Phase2.lean:34-41"
section
open Lean
namespace Phase2
structure SheetObject where
  kind : String
  title : String
  first : Nat := 0
  last : Nat := 0
  options : Array String := #[]
  data : String := ""
  deriving Inhabited, BEq
end Phase2
end

-- copied from "CODE/Phase2.lean:42-48"
section
open Lean
namespace Phase2
structure NamedSheet where
  name : String := "Sheet1"
  cells : Sheet := emptySheet
  styles : Array CellStyle := #[]
  columns : Array ColumnStyle := #[]
  objects : Array SheetObject := #[]
  deriving Inhabited, BEq
end Phase2
end

-- copied from "CODE/Phase2.lean:49-49"
section
open Lean
namespace Phase2
abbrev Book := Array NamedSheet
end Phase2
end

-- copied from "CODE/Phase2.lean:50-50"
section
open Lean
namespace Phase2
def singleBook (s : Sheet := emptySheet) : Book := #[{cells:=s}]
end Phase2
end

-- copied from "CODE/Phase2.lean:51-52"
section
open Lean
namespace Phase2
def sheetIndex (b : Book) (name : String) : Option Nat :=
  (List.range b.size).find? (fun i => b[i]!.name.toLower == name.toLower)
end Phase2
end

-- copied from "CODE/Phase2.lean:60-60"
section
open Lean
namespace Phase2
def validCell (s : String) := s.length <= 4096 && !s.contains '\u0000'
end Phase2
end

-- copied from "CODE/Phase2.lean:62-68"
section
open Lean
namespace Phase2
structure Ref where
  sheet : Option String := none
  row : Nat
  col : Nat
  absRow : Bool := false
  absCol : Bool := false
  deriving Inhabited, BEq
end Phase2
end

-- copied from "CODE/Phase2.lean:221-226"
section
open Lean
namespace Phase2
def resolve (b : Book) (context : Nat) (r : Ref) : Except String (Nat × Nat) := do
  let si ← match r.sheet with
    | none => pure context
    | some name => match sheetIndex b name with | some i => pure i | none => throw "#REF!"
  if si >= b.size || r.row >= b[si]!.cells.size/26 || r.col >= 26 then throw "#REF!"
  return (si,r.row*26+r.col)
end Phase2
end

-- copied from "CODE/Phase2.lean:634-637"
section
open Lean
namespace Phase2
structure Snapshot where
  book : Book := singleBook emptySheet
  active : Nat := 0
  deriving Inhabited, BEq
end Phase2
end

-- copied from "CODE/Phase2.lean:638-641"
section
open Lean
namespace Phase2
structure Model extends Snapshot where
  undo : List Snapshot := []
  redo : List Snapshot := []
  deriving Inhabited
end Phase2
end

-- copied from "CODE/Phase2.lean:644-646"
section
open Lean
namespace Phase2
def updateBook (m : Model) (b : Book) (active : Nat) : Model :=
  if b == m.book then {m with active:=active}
  else {book:=b,active:=active,undo:=(m.toSnapshot::m.undo).take 100,redo:=[]}
end Phase2
end

-- copied from "CODE/Phase2.lean:650-652"
section
open Lean
namespace Phase2
def undoModel (m : Model) : Model := match m.undo with
  | [] => m
  | s::rest => {toSnapshot:=s,undo:=rest,redo:=m.toSnapshot::m.redo}
end Phase2
end

-- copied from "CODE/Phase2.lean:653-655"
section
open Lean
namespace Phase2
def redoModel (m : Model) : Model := match m.redo with
  | [] => m
  | s::rest => {toSnapshot:=s,undo:=(m.toSnapshot::m.undo).take 100,redo:=rest}
end Phase2
end
