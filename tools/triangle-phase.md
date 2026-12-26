---
name: Two parity states from one entanglement triangle
does: Reuse a projective multiplication phase to prepare two copies using three leaf pairs and four central pairs.
use_when: The center can coherently reconstruct the two labels that determine a residual phase.
kind: construction
field: Quantum information
status: proved
checked: Codex checked the matrix contraction, phase conjugation and two-copy shortage
source: https://hexagonmath.org/2612.08374v1 Lemma 2, pp. 4–5 and §5.3, p. 6
found: 2026-12-26
---

## Statement

PROVED. For finite abelian $G$ of order $q\ge2$ let
$P=q^{-1}\sum_{x,y}|x,y\rangle_A|x\rangle_B|y\rangle_C|x+y\rangle_D$.
Give each edge of the triangle $BCD$ one independent maximally entangled pair of local dimension $q$. For each of two copies provide one further pair from $A$ to each of any two distinct leaves, independently chosen per copy. Deterministic local operations and classical communication produce $P^{\otimes2}$.

## Why it works

CHECKED. Write $u=(x,\chi), v=(y,\psi)\in G\times\widehat G$ and $U_u|t\rangle=\chi(t)|t+x\rangle$. At the three leaves transform the two local triangle indices by the flattened matrices $U_u,U_v,U_w^\dagger$ divided by $\sqrt q$, with cyclic row-column order. Orthogonality gives unitaries. The joint amplitude is $q^{-3}\operatorname{tr}(U_uU_vU_w^\dagger)=q^{-2}\chi(y)1_{w=u+v}$. Copy the chosen computational labels coherently into fresh registers and teleport these registers to $A$. Two of the three labels in each coordinate give the input pair by a reversible permutation. Multiply there by $\overline{\chi(y)}$ and identify the character group with $G$.

## Limits

Requires coherent correction at the center. PROVED by the paper using a CITED partition bound, a one-copy stock with exactly two spokes needs at least two leaf pairs. CHECKED. Two separately funded copies would each require two spokes and hence four leaf pairs, exceeding three. I did not independently verify every branch of the general allocation theorem.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. The exact character correction is abelian and relies on accessible labels.
- Multipartite entanglement conversion (2026-12-26) — ARGUED, test other tensor powers for a residual phase removable at a shared party. This does not convert an isolated triangle to two GHZ states.
