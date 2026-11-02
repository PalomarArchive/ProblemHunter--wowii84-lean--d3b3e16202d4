module

public import Mathlib

/-!
# Challenge: Written on the Wall II, Conjecture 84

**Conjecture (WOWII #84, Graffiti.pc).** If `G` is a simple connected graph, then
`tree(G) ≥ 2 rad(G) / δ(G)`, where `tree(G)` is the number of vertices of a largest induced
subtree of `G`, `rad(G)` is the radius and `δ(G)` is the minimum degree.

Source: E. DeLaViña, *Written on the Wall II (Conjectures of Graffiti.pc)*,
<http://cms.uhd.edu/faculty/delavinae/research/wowII/all.html#conj84>.

The statement below is copied verbatim from google-deepmind/formal-conjectures,
`FormalConjectures/WrittenOnTheWallII/GraphConjecture84.lean` (theorem `conjecture84`), and the
definition of `largestInducedTreeSize` verbatim from
`FormalConjecturesForMathlib/Combinatorics/SimpleGraph/LargestInducedTree.lean`, both at commit
d995ef5d306637c0a2e489c7e579647168d7df2f. `radius`, `minDegree`, `Connected` and `IsTree` are
Mathlib's.

The hypothesis `0 < G.minDegree` follows from connectedness on a nontrivial vertex set; it is
stated so that the real division has no `x / 0` corner case.

The proof (in `Solution.lean` / `Wowii84/Main.lean`) formalizes J. J. Gebendorfer,
*Induced trees in graphs with a cut vertex: A proof of Written on the Wall II, Conjecture 84*
(manuscript, 28 October 2026).
-/

@[expose] public section

namespace SimpleGraph

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- `largestInducedTreeSize G` is the number of vertices in a largest induced subtree of `G`.
A tree is a connected acyclic graph; an induced tree is an induced subgraph that is a tree. -/
noncomputable def largestInducedTreeSize (G : SimpleGraph α) : ℕ :=
  sSup { n | ∃ s : Finset α, s.card = n ∧ (G.induce (s : Set α)).IsTree }

end SimpleGraph

namespace WrittenOnTheWallII.GraphConjecture84

open SimpleGraph

variable {α : Type*} [Fintype α] [DecidableEq α] [Nontrivial α]

/-- **WOWII Conjecture 84.** For a finite simple connected graph `G` with positive minimum
degree, `tree(G) ≥ 2 · rad(G) / δ(G)`. -/
theorem conjecture84 (G : SimpleGraph α) [DecidableRel G.Adj]
    (h : G.Connected) (hδ : 0 < G.minDegree) :
    2 * (G.radius.toNat : ℝ) / (G.minDegree : ℝ) ≤ (largestInducedTreeSize G : ℝ) := by
  sorry

end WrittenOnTheWallII.GraphConjecture84
