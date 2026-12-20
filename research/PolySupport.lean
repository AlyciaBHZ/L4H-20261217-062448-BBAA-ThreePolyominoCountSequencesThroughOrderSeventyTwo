import Mathlib.Data.Finset.Union
import Mathlib.Data.Finset.Image
import Mathlib.Data.Finset.Card

/- Future neighbors of each processed component. A trace ends at the last
occupied cell. Empty masks remain in the model to represent dead states. -/
namespace PolySupport

variable {V : Type} [DecidableEq V]

abbrev Masks (V : Type) := List (Finset V)

structure Step (V : Type) where
  cell : V
  take : Bool
  later : Finset V

def advance (L : Masks V) (s : Step V) : Masks V :=
  if s.take then
    (s.later ∪ (L.toFinset.biUnion fun M => if s.cell ∈ M then M.erase s.cell else ∅)) ::
      L.filter (fun M => decide (s.cell ∉ M))
  else L.map fun M => M.erase s.cell

def accept (L : Masks V) (steps : List (Step V)) (last : V) : Prop :=
  match steps with
  | [] => ∀ M ∈ L, last ∈ M
  | s :: ss => accept (advance L s) ss last

theorem step_support {L K : Masks V} (h : L.toFinset = K.toFinset) (s : Step V) :
    (advance L s).toFinset = (advance K s).toFinset := by
  have e (M : Finset V) : M ∈ L ↔ M ∈ K := by
    simpa only [List.mem_toFinset] using
      (show M ∈ L.toFinset ↔ M ∈ K.toFinset by rw [h])
  unfold advance
  rw [h]
  split
  · ext M
    simp only [List.mem_toFinset,List.mem_cons,List.mem_filter,e M]
  · ext M
    simp only [List.mem_toFinset,List.mem_map]
    exact exists_congr fun A => and_congr (e A) Iff.rfl

theorem trace_support {L K : Masks V} (h : L.toFinset = K.toFinset)
    (steps : List (Step V)) (last : V) : accept L steps last ↔ accept K steps last := by
  induction steps generalizing L K with
  | nil =>
    simp only [accept, ← List.mem_toFinset, h]
  | cons s ss ih => exact ih (step_support h s)

theorem dead (L : Masks V) (h : ∅ ∈ L) (steps : List (Step V)) (last : V) :
    ¬ accept L steps last := by
  induction steps generalizing L with
  | nil =>
    intro a
    exact Finset.notMem_empty last (a ∅ h)
  | cons s ss ih =>
    apply ih (advance L s)
    unfold advance
    split
    · exact List.mem_cons_of_mem _ (by simp [h])
    · exact List.mem_map.mpr ⟨∅,h,by simp⟩

def compressed (L : Masks V) (steps : List (Step V)) (last : V) : Prop :=
  match steps with
  | [] => ∀ M ∈ L, last ∈ M
  | s :: ss => compressed (advance L s).dedup ss last

theorem compression (L : Masks V) (steps : List (Step V)) (last : V) :
    compressed L steps last ↔ accept L steps last := by
  induction steps generalizing L with
  | nil => rfl
  | cons s ss ih =>
    rw [compressed,accept,ih]
    apply trace_support
    ext M
    simp

#print axioms compression
#print axioms dead
end PolySupport
