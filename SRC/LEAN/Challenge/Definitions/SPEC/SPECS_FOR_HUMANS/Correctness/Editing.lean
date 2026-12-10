import Challenge.Definitions.CODE.Phase2

-- copied from "SPEC/SPECS_FOR_HUMANS/Correctness/Editing.lean:16-26"
section
namespace LeanCalcSpec
/--PRIMARY SPEC
Changing an existing cell stores exactly the supplied contents. Changing any cell leaves
every other cell’s stored contents and the sheet’s size unchanged. This concerns stored
entries, not the displayed results of formulas that depend on them. -/
abbrev cell_write_integrity : Prop :=
  (∀ (s : Sheet) (i : Nat) (v : String) (h : i < s.size),
      (s.setIfInBounds i v).get i = v) ∧
  (∀ (s : Sheet) (i j : Nat) (v : String) (h : j ≠ i),
      (s.setIfInBounds i v).get j = s.get j) ∧
  (∀ (s : Sheet) (i : Nat) (v : String),
      (s.setIfInBounds i v).size = s.size)
end LeanCalcSpec
end

-- copied from "SPEC/SPECS_FOR_HUMANS/Correctness/Editing.lean:28-38"
section
namespace LeanCalcSpec
/--PRIMARY SPEC
If an undo is available, Undo followed immediately by Redo restores the workbook and
active sheet. Likewise, an available Redo followed immediately by Undo restores them. This
concerns the workbook and active sheet, not every editing or screen setting. -/
abbrev undo_redo_restore : Prop :=
  (∀ (m : Phase2.Model) (s : Phase2.Snapshot)
      (rest : List Phase2.Snapshot) (h : m.undo = s::rest),
      (Phase2.redoModel (Phase2.undoModel m)).toSnapshot = m.toSnapshot) ∧
  (∀ (m : Phase2.Model) (s : Phase2.Snapshot)
      (rest : List Phase2.Snapshot) (h : m.redo = s::rest),
      (Phase2.undoModel (Phase2.redoModel m)).toSnapshot = m.toSnapshot)
end LeanCalcSpec
end

-- copied from "SPEC/SPECS_FOR_HUMANS/Correctness/Editing.lean:40-46"
section
namespace LeanCalcSpec
/--PRIMARY SPEC
Changing the workbook clears the previous Redo choices, so previously undone edits cannot
be reapplied through Redo. -/
abbrev changed_edit_clears_redo : Prop :=
  ∀ (m : Phase2.Model) (b : Phase2.Book) (active : Nat)
    (h : (b == m.book) = false),
    (Phase2.updateBook m b active).redo = []
end LeanCalcSpec
end

-- copied from "SPEC/SPECS_FOR_HUMANS/Correctness/Editing.lean:48-55"
section
namespace LeanCalcSpec
/--PRIMARY SPEC
If there is nothing to undo, Undo changes nothing in the stored workbook or editing state.
The same applies to Redo when there is nothing to redo. -/
abbrev empty_undo_redo : Prop :=
  (∀ (m : Phase2.Model) (h : m.undo = []),
      Phase2.undoModel m = m) ∧
  (∀ (m : Phase2.Model) (h : m.redo = []),
      Phase2.redoModel m = m)
end LeanCalcSpec
end

-- copied from "SPEC/SPECS_FOR_HUMANS/Correctness/Editing.lean:57-61"
section
namespace LeanCalcSpec
/--PRIMARY SPEC
Every cell read from a newly created blank sheet returns empty text. -/
abbrev blank_read : Prop :=
  ∀ (size i : Nat),
    (Sheet.blank size).get i = ""
end LeanCalcSpec
end

-- copied from "SPEC/SPECS_FOR_HUMANS/Correctness/Editing.lean:63-68"
section
namespace LeanCalcSpec
/--PRIMARY SPEC
When the app expands its compact sheet storage into a list with an entry for every cell,
the number of cells stays unchanged. -/
abbrev dense_size : Prop :=
  ∀ (s : Sheet),
    s.toArray.size = s.size
end LeanCalcSpec
end
