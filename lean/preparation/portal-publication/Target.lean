import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (p : ℕ) [Fact p.Prime], p ≠ 2 →
    ∀ g : GaloisField p 4, IsPrimitiveRoot g (p ^ 4 - 1) →
    ∀ I : Finset ℕ, I ⊆ Finset.range (p + 1) → 0 ∈ I → I.card = (p + 1) / 2 →
      let connection : Set (GaloisField p 4) :=
        {z | ∃ j ∈ I, ∃ m : ℕ, z = g ^ (j + (p + 1) * m)}
      let graph : SimpleGraph (GaloisField p 4) :=
        SimpleGraph.fromRel (fun x y => y - x ∈ connection)
      IsGreatest
          {n : ℕ | ∃ A : Set (GaloisField p 4), graph.IsClique A ∧ A.ncard = n}
          (p ^ 2) →
        ∀ A : Set (GaloisField p 4),
          graph.IsClique A → A.ncard = p ^ 2 → 0 ∈ A → 1 ∈ A →
            ∃ k : ℤ,
              let a : GaloisField p 4 := g ^ (((p : ℤ) + 1) * k)
              Odd k ∧
                a ∉ Submodule.span (ZMod p) ({1} : Set (GaloisField p 4)) ∧
                A = (Submodule.span (ZMod p) ({1, a} : Set (GaloisField p 4)) :
                  Set (GaloisField p 4))
