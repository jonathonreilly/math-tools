---
name: Exchange of auxiliary shifts in an open circuit
does: Two bulk tensors and two boundary identities intertwine entire discrete transfer steps in either of two update orders.
use_when: A local divergence telescopes only infinitesimally and needs a finite-step replacement.
kind: algebraic
field: Stochastic lattice systems
status: proved
checked: CHECKED by Codex by tracking both endpoint parities and sequential order. Model-specific inverses were not checked.
source: https://arxiv.org/pdf/2612.41359 §II, pp. 2–3, (4)–(12)
found: 2026-12-26
---

## Statement

PROVED. Let \(N\ge2\). Write \(L_i^\pm\) for matrices on a common auxiliary space with operator entries on physical site \(i\). Products contract in site order between a row \(w\) and column \(v\). Require all products to exist (finite matrices suffice). Give each nearest-neighbor gate \(B_i\), left gate \(A\) and right gate \(C\) a counterpart with a tilde, on the same physical sites. Suppose
\[
 B_i L_i^+ L_{i+1}^- = L_i^- L_{i+1}^+\widetilde B_i,\quad
 w A L_1^- = w L_1^+\widetilde A,\quad
 C L_N^+v=L_N^-v\widetilde C.
\]
Then \(UG=G\widetilde U\) in both conventions below. The tilde step uses identical order.

* For \(U=C B_{N-1}\cdots B_1 A\), use \(G=w L_1^-\cdots L_N^- v\).
* For the odd bonds first, even bonds second, add \(A\) on the second layer and \(C\) in whichever layer leaves site \(N\) free. Use \(G=w L_1^+ L_2^- L_3^+\cdots L_N^{(-1)^{N+1}}v\), interpreting \(+1,-1\) as signs.

## Why it works

CHECKED. In a sweep the left gate creates one plus, each bond advances it by one, and the right gate removes it. In parallel updates the first layer flips the alternating word, including the final plus when \(N\) is odd. The second layer restores it, using the right conversion for even \(N\). Each passed physical gate commutes with all remaining tensors on disjoint sites. The auxiliary matrices are never reordered.

## Limits

The identities are sufficient. Even the zero operator intertwines. Similarity requires invertibility on the intended space. For infinite auxiliary spaces also justify domains and contractions. The paper's explicit solution for one exclusion process (§III) uses additional algebra.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. Try to pass alternating factors across a cut of a periodic transfer trace with the auxiliary ends contracted. First require both shift identities on overlapping plaquettes after singlet projection and check the map keeps every relevant representation. A singular map can discard slow states. Similarity alone preserves the original unknown spectrum, and an exchange valid equally for commuting labels supplies no gap. No such Wilson identity supplied.
