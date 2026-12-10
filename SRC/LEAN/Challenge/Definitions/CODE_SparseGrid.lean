import Std

-- copied from "CODE/SparseGrid.lean:3-6"
section
open Lean
structure Sheet where
  size : Nat
  entries : Std.TreeMap Nat String := {}
  deriving Inhabited
end

-- copied from "CODE/SparseGrid.lean:8-8"
section
open Lean
namespace Sheet
def blank (size : Nat) : Sheet := {size:=size}
end Sheet
end

-- copied from "CODE/SparseGrid.lean:11-11"
section
open Lean
namespace Sheet
def get (s : Sheet) (i : Nat) := s.entries[i]?.getD ""
end Sheet
end

-- copied from "CODE/SparseGrid.lean:13-14"
section
open Lean
namespace Sheet
def setIfInBounds (s : Sheet) (i : Nat) (v : String) : Sheet :=
  if i >= s.size then s else {s with entries:=if v == "" then s.entries.erase i else s.entries.insert i v}
end Sheet
end

-- copied from "CODE/SparseGrid.lean:16-16"
section
open Lean
namespace Sheet
def toList (s : Sheet) := (List.range s.size).map s.get
end Sheet
end

-- copied from "CODE/SparseGrid.lean:17-17"
section
open Lean
namespace Sheet
def toArray (s : Sheet) := s.toList.toArray
end Sheet
end

-- copied from "CODE/SparseGrid.lean:18-19"
section
open Lean
namespace Sheet
def all (s : Sheet) (f : String → Bool) :=
  (f "" || s.entries.size == s.size) && s.entries.toList.all (fun (_,v) => f v)
end Sheet
end

-- copied from "CODE/SparseGrid.lean:24-25"
section
open Lean
namespace Sheet
def extract (s : Sheet) (start stop : Nat) : Sheet :=
  {size:=min stop s.size-start,entries:=Std.TreeMap.ofList (s.entries.toList.filterMap fun (i,v) => if i >= start && i < stop then some (i-start,v) else none)}
end Sheet
end

-- copied from "CODE/SparseGrid.lean:31-31"
section
open Lean
namespace Sheet
instance : BEq Sheet := ⟨fun a b => a.size == b.size && a.entries.toList == b.entries.toList⟩
end Sheet
end
