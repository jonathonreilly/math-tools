---
name: Descending formal solutions by correcting the first foreign coefficient
does: Descend a filtered nonlinear solution across a field extension when its homogeneous discrepancies integrate to symmetries.
use_when: A coefficient retraction is additive only and each finite jet has to extend to a genuine solution.
kind: algebraic
field: Lie series and the Kashiwara–Vergne problem
status: proved
checked: CHECKED by Codex against the descent-step source and by the filtered calculation below. The symmetry integration theorem was not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/bar-natan-dancso-kv.html §6, AZ 4.27 and AZ 4.29, KV.exists_descent_step
found: 2026-12-28
---

## Statement

**CITED** AZ 4.27 descends symmetric generalized Kashiwara–Vergne solutions. **CHECKED** sufficient abstract form. Let \(K\subset L\) have characteristic zero. Work with tuples \(\prod_{j\ge1} L^{d_j}\) in the degree topology. Take an additive retraction \(\rho:L\to K\) fixing \(K\). Suppose the nonempty set \(S_L\) of exact solutions is closed, and any member with coefficients in \(K\) solves the desired equations over \(K\). Assume, whenever \(w\in S_L\) has coefficients through \(n-1\) in \(K\),

1. its degree \(n\) part satisfies \(A_n w_n=b_n\) with \(b_n\) over \(K\), \(A_n\) rational (or commuting with coefficient retraction), and
2. for every \(c\in\ker A_n\) one can replace \(w\) by an **exact** member of \(S_L\) agreeing below \(n\), with degree \(n\) equal to \(w_n+c\).

Then a solution over \(K\) exists. It is enough that the second hypothesis hold for the particular correction below.

## Why it works

**CHECKED**. Additivity in characteristic zero implies rational linearity. Therefore \(c=\rho(w_n)-w_n\) is in the kernel. Make the replacement and continue. Each jet stabilizes and closedness gives the result. In a positively graded Lie algebra, composing by a symmetry of order \(n\) through the Baker–Campbell–Hausdorff formula changes that order additively because every mixed bracket has higher degree.

The [actual correction step](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/library/Canon/Lemmas/KashiwaraVergne/Descent.lean#L100-L204) uses the homogeneous discrepancy between an approximation and a moving solution. It proves the correction kills \(x+y\), has closed divergence in cyclic words, and is swap symmetric. A symmetry lemma then permits the composition. The small-field approximation and the large-field witness both move.

## Limits

Componentwise projection of an entire nonlinear solution is invalid. For \(L=\mathbb C,K=\mathbb R\), real part sends \(i^2\) to \(-1\) and \(i\) to zero. A formal tangent vector need not integrate. Even in the paper the original relation with the complex associator is lost. There is no norm estimate on accumulated higher-order changes.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** Consider a scheme change aligning perturbative descriptions. First check whether every discrepancy lies in a symmetry preserving the required observables. Even successful jet descent misses terms flat in the coupling, so this cannot give the nonperturbative scale on its own.
