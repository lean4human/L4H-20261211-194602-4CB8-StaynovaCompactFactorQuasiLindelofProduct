import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (X : Type*) [TopologicalSpace X] [T2Space X]
    (Y : Type*) [TopologicalSpace Y] [T2Space Y] [CompactSpace Y],
    (∀ F : Set X, IsClosed F →
      ∀ cover : Set (Set X), (∀ U ∈ cover, IsOpen U) → F ⊆ Set.sUnion cover →
        ∃ selected : Set (Set X),
          selected ⊆ cover ∧ selected.Countable ∧ F ⊆ closure (Set.sUnion selected)) →
    ∀ F : Set (X × Y), IsClosed F →
      ∀ cover : Set (Set (X × Y)), (∀ U ∈ cover, IsOpen U) → F ⊆ Set.sUnion cover →
        ∃ selected : Set (Set (X × Y)),
          selected ⊆ cover ∧ selected.Countable ∧ F ⊆ closure (Set.sUnion selected)
