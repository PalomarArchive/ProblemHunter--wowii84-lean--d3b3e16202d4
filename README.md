# Written on the Wall II, Conjecture 84 in Lean 4

A complete, sorry-free Lean 4 / Mathlib proof of Conjecture 84 of E. DeLaViña's
*Written on the Wall II* (conjectures of Graffiti.pc):

> If G is a simple connected graph, then tree(G) ≥ 2 rad(G) / δ(G).

Here tree(G) is the number of vertices of a largest induced subtree, rad(G) the radius and
δ(G) the minimum degree.

## Statement

`Challenge.lean` contains the statement, copied verbatim from
[google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures/blob/d995ef5d306637c0a2e489c7e579647168d7df2f/FormalConjectures/WrittenOnTheWallII/GraphConjecture84.lean)
(theorem `conjecture84`, at commit `d995ef5`), together with that repository's definition of
`SimpleGraph.largestInducedTreeSize`. Everything else (`radius`, `minDegree`, `Connected`,
`IsTree`, `induce`) is Mathlib.

```lean
theorem conjecture84 {α : Type*} [Fintype α] [DecidableEq α] [Nontrivial α]
    (G : SimpleGraph α) [DecidableRel G.Adj]
    (h : G.Connected) (hδ : 0 < G.minDegree) :
    2 * (G.radius.toNat : ℝ) / (G.minDegree : ℝ) ≤ (largestInducedTreeSize G : ℝ)
```

## Proof

The proof formalizes **Jonas J. Gebendorfer, *Induced trees in graphs with a cut vertex:
A proof of Written on the Wall II, Conjecture 84* (manuscript, 28 October 2026)**, posted in
[formal-conjectures issue #7663](https://github.com/google-deepmind/formal-conjectures/issues/7663).
The mathematics is Gebendorfer's. This repository only checks it in Lean.

* **δ(G) ≥ 2:** a diametral geodesic is an induced path on at least rad(G) + 1 vertices.
* **δ(G) = 1:** the neighbour of a leaf is a cut vertex, and
  `two_mul_radius_le_largestInducedTreeSize_of_cut_vertex` proves the stronger
  **tree(G) ≥ 2 rad(G) for every connected graph with a cut vertex** (Gebendorfer, Theorem 1).
  The argument takes a minimal counterexample and reduces it to a 2-connected core with pendant
  paths. Radius-drop witnesses then force all pendant paths to have the same positive length,
  and an induced path through the core, extended by its pendant paths, gives the tree.
* Chung's bound (Erdős–Saks–Sós 1986, Thm 2.2) enters through its induced-tree consequence
  tree(H) ≥ 2 rad(H) − 1 (`chung_induced_tree_bound`), which is proved here as well.

| File | Contents |
| --- | --- |
| `Challenge.lean` | statement only (Mathlib imports; deliberate `sorry`) |
| `Solution.lean` | the same theorem, proved by `conjecture84_proof` |
| `Wowii84/Main.lean` | the proof (~2,100 lines) |
| `Wowii84/LargestInducedTree.lean` | `largestInducedTreeSize` and basic lemmas, copied unchanged from formal-conjectures |
| `comparator.json` | [Comparator](https://github.com/leanprover/comparator) configuration (Challenge ↔ Solution) |
| `formalization.yaml` | provenance, process and review metadata |

## Checking

Lean `v4.35.0`, Mathlib `v4.35.0`.

```bash
lake exe cache get
lake build
```

`lake build` reports a single `sorry` warning, for the deliberate placeholder in `Challenge.lean`.
For the proof itself:

```lean
import Solution
#print axioms WrittenOnTheWallII.GraphConjecture84.conjecture84
-- 'WrittenOnTheWallII.GraphConjecture84.conjecture84' depends on axioms:
--   [propext, Classical.choice, Quot.sound]
```

## How this was produced

The Lean proof was written autonomously by the [Archon](https://github.com/frenzymath/Archon)
plan/prove/review agent loop, running OpenAI Codex. It followed an informal blueprint of
Gebendorfer's argument that the Rethlas research engine had reconstructed and checked with a
model. No human wrote proof code. Humans supervised the run and packaged the result; see
`formalization.yaml` for details. Gebendorfer's manuscript has not been peer reviewed. The Lean
kernel check does not depend on the manuscript being correct.

## License

Apache-2.0. `Wowii84/LargestInducedTree.lean` and the statement in `Challenge.lean` are from
google-deepmind/formal-conjectures (Apache-2.0).
