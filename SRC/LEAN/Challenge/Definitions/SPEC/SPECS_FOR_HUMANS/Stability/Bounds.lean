import Challenge.Definitions.CODE.LeanCalc

-- copied from "SPEC/SPECS_FOR_HUMANS/Stability/Bounds.lean:16-22"
section
namespace LeanCalcSpec
/--PRIMARY SPEC
On a sheet made of complete 26-column rows, moving from a cell inside the sheet always
leaves the selection inside the sheet. -/
abbrev navigation_bounded : Prop :=
  ∀ (i size : Nat) (direction : String)
    (hi : i < size) (hrows : size % 26 = 0),
    moveCell i direction size < size
end LeanCalcSpec
end

-- copied from "SPEC/SPECS_FOR_HUMANS/Stability/Bounds.lean:24-30"
section
namespace LeanCalcSpec
/--PRIMARY SPEC
Whenever a cell reference is successfully located, both its sheet and its cell exist in
the workbook. -/
abbrev resolved_indices_bounded : Prop :=
  ∀ (b : Phase2.Book) (context si i : Nat) (r : Phase2.Ref)
    (h : Phase2.resolve b context r = .ok (si,i)),
    si < b.size ∧ i < b[si]!.cells.size
end LeanCalcSpec
end

-- copied from "SPEC/SPECS_FOR_HUMANS/Stability/Bounds.lean:32-36"
section
namespace LeanCalcSpec
/--PRIMARY SPEC
An attempt to change a cell beyond the sheet’s last cell leaves the sheet unchanged. -/
abbrev write_outside : Prop :=
  ∀ (s : Sheet) (i : Nat) (v : String) (h : s.size ≤ i),
    s.setIfInBounds i v = s
end LeanCalcSpec
end

-- copied from "SPEC/SPECS_FOR_HUMANS/Stability/Bounds.lean:38-47"
section
namespace LeanCalcSpec
/--PRIMARY SPEC
Taking a section of a sheet produces no more cells than either the original sheet or the
requested section allows. If the section’s end is at or before its start, the result has
no cells. -/
abbrev extraction_bounds : Prop :=
  (∀ (s : Sheet) (first last : Nat),
      (s.extract first last).size ≤ s.size ∧
      (s.extract first last).size ≤ last-first) ∧
  (∀ (s : Sheet) (first last : Nat) (h : last ≤ first),
      (s.extract first last).size = 0)
end LeanCalcSpec
end

-- copied from "SPEC/SPECS_FOR_HUMANS/Stability/Bounds.lean:49-54"
section
namespace LeanCalcSpec
/--PRIMARY SPEC
The cell-text check accepts text exactly when it has at most 4,096 characters and contains
no null character (an invisible character used by some software to mark the end of text). -/
abbrev valid_cell_contract : Prop :=
  ∀ (s : String),
    Phase2.validCell s = true ↔ s.length ≤ 4096 ∧ s.contains '\u0000' = false
end LeanCalcSpec
end

-- copied from "SPEC/SPECS_FOR_HUMANS/Stability/Bounds.lean:56-61"
section
namespace LeanCalcSpec
/--PRIMARY SPEC
After a change to the workbook, Undo stores at most 100 earlier workbook states. -/
abbrev changed_edit_history_bound : Prop :=
  ∀ (m : Phase2.Model) (b : Phase2.Book) (active : Nat)
    (h : (b == m.book) = false),
    (Phase2.updateBook m b active).undo.length ≤ 100
end LeanCalcSpec
end
