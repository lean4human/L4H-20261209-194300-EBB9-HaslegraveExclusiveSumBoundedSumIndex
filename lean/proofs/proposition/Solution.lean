-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import all D5.S3.Combinatorics.EdgeLabeling.HaslegraveIndexCore
import all D5.S3.Combinatorics.EdgeLabeling.HaslegraveExclusiveSums

open D5.S3.Combinatorics.EdgeLabeling

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  classical
  intro h
  apply HaslegraveExclusiveSums.result
  obtain ⟨K, hK⟩ := h
  refine ⟨K, ?_⟩
  intro N
  obtain ⟨n, G, ⟨f, hf, hcard⟩, hlarge⟩ := hK N
  refine ⟨n, G, ?_, ?_⟩
  · change (HaslegraveIndexCore.edgeSums G f).card ≤ K at hcard
    exact (HaslegraveIndexCore.sumIndex_le_card G hf).trans hcard
  · have hw : ∃ g : Fin n ⊕ Fin (HaslegraveExclusiveSums.exclusiveSumNumber G) → ℤ,
        HaslegraveExclusiveSums.ExclusiveLabelling G
          (HaslegraveExclusiveSums.exclusiveSumNumber G) g := by
      unfold HaslegraveExclusiveSums.exclusiveSumNumber
      exact Nat.find_spec _
    obtain ⟨g, hg⟩ := hw
    exact hlarge _ g hg
