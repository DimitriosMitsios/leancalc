import Std.Data.TreeMap.Lemmas
import Init.Data.String.Lemmas
import Challenge.Definitions.CODE.LeanCalc
import Challenge.Definitions.CODE.Phase2
import Challenge.Definitions.SPEC.SPECS_FOR_HUMANS.Correctness.Editing
import Challenge.Definitions.SPEC.SPECS_FOR_HUMANS.Stability.Bounds

-- statement from "PROOF/LeanCalcProofs.lean:365-369"
section
namespace LeanCalcProofs
open LeanCalcSpec
/-- After a change to the workbook, Undo stores at most 100 earlier workbook states. -/
theorem changed_edit_history_bound : LeanCalcSpec.changed_edit_history_bound := sorry
end LeanCalcProofs
end

-- statement from "PROOF/LeanCalcProofs.lean:767-768"
section
namespace LeanCalcProofs
open LeanCalcSpec
/-- Taking a section of a sheet produces no more cells than either the original sheet or the
    requested section allows. If the section’s end is at or before its start, the result has no
    cells. -/
theorem extraction_bounds : LeanCalcSpec.extraction_bounds := sorry
end LeanCalcProofs
end

-- statement from "PROOF/LeanCalcProofs.lean:78-82"
section
namespace LeanCalcProofs
open LeanCalcSpec
/-- On a sheet made of complete 26-column rows, moving from a cell inside the sheet always
    leaves the selection inside the sheet. -/
theorem navigation_bounded : LeanCalcSpec.navigation_bounded := sorry
end LeanCalcProofs
end

-- statement from "PROOF/LeanCalcProofs.lean:317-331"
section
namespace LeanCalcProofs
open LeanCalcSpec
/-- Whenever a cell reference is successfully located, both its sheet and its cell exist in the
    workbook. -/
theorem resolved_indices_bounded : LeanCalcSpec.resolved_indices_bounded := sorry
end LeanCalcProofs
end

-- statement from "PROOF/LeanCalcProofs.lean:73-76"
section
namespace LeanCalcProofs
open LeanCalcSpec
/-- The cell-text check accepts text exactly when it has at most 4,096 characters and contains
    no null character (an invisible character used by some software to mark the end of text). -/
theorem valid_cell_contract : LeanCalcSpec.valid_cell_contract := sorry
end LeanCalcProofs
end

-- statement from "PROOF/LeanCalcProofs.lean:26-29"
section
namespace LeanCalcProofs
open LeanCalcSpec
/-- An attempt to change a cell beyond the sheet’s last cell leaves the sheet unchanged. -/
theorem write_outside : LeanCalcSpec.write_outside := sorry
end LeanCalcProofs
end
