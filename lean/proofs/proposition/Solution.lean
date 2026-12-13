-- trureturing-ref: 8bc8976c21b9082884d37b6e3758f9cc2ad76812
import Target
import D5.S3.StatisticalMechanics.CellularAutomata.Rule201Rows

theorem wishpool_solution : wishpool_target_prop := by
  have cell_eq : ∀ n x,
      Rule201RowsTarget.cell n x =
        D5.S3.StatisticalMechanics.CellularAutomata.Rule201Rows.cell n x := by
    intro n
    induction n with
    | zero => intro x; rfl
    | succ n ih =>
      intro x
      simp only [Rule201RowsTarget.cell,
        D5.S3.StatisticalMechanics.CellularAutomata.Rule201Rows.cell]
      rw [ih, ih, ih]
      rfl
  have window_eq (b n : ℕ) :
      Rule201RowsTarget.windowValue b n =
        D5.S3.StatisticalMechanics.CellularAutomata.Rule201Rows.windowValue b n := by
    simp only [Rule201RowsTarget.windowValue,
      D5.S3.StatisticalMechanics.CellularAutomata.Rule201Rows.windowValue, cell_eq]
  have decimal_eq (n : ℕ) :
      Rule201RowsTarget.decimalRepresentation n =
        D5.S3.StatisticalMechanics.CellularAutomata.Rule201Rows.decimalRepresentation n := by
    simpa only [Rule201RowsTarget.decimalRepresentation,
      D5.S3.StatisticalMechanics.CellularAutomata.Rule201Rows.decimalRepresentation]
      using window_eq 2 n
  have binary_eq (n : ℕ) :
      Rule201RowsTarget.binaryRepresentation n =
        D5.S3.StatisticalMechanics.CellularAutomata.Rule201Rows.binaryRepresentation n := by
    simpa only [Rule201RowsTarget.binaryRepresentation,
      D5.S3.StatisticalMechanics.CellularAutomata.Rule201Rows.binaryRepresentation]
      using window_eq 10 n
  simpa only [wishpool_target_prop, decimal_eq, binary_eq,
    D5.S3.StatisticalMechanics.CellularAutomata.Rule201Rows.claim]
    using D5.S3.StatisticalMechanics.CellularAutomata.Rule201Rows.result
