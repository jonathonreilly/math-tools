---
name: Two-axis witnesses for singular multipliers
does: Detect whether every nonzero supported multiplier is invertible and exhibit a sparse annihilator on failure.
use_when: Real skew signed permutations send the two orders of each product to the same coordinate.
kind: algebraic
field: Nonassociative algebra
status: proved
checked: Codex checked the converse witness, the mixed associator expression and the parity cover argument. The cited basis rigidity and Lean projects were not replayed.
source: https://github.com/josaum/sedenion-pg32/blob/f90cdb13ac5dcb10476cbd81b9c2315aa8576128/preprints/Free-Supports-Cayley-Dickson/FreeSupports.pdf §§1–2 and 5, pp. 2–3, 6
found: 2026-12-28
---

## Statement

**PROVED.** Start with $\mathbb A_0=\mathbb R$ with trivial conjugation and double by
$(a,b)(c,d)=(ac-d^*b,da+bc^*)$, $(a,b)^*=(a^*,-b)$.
Index the basis by binary words, adding a high bit at each doubling. For a set $S$ of nonzero indices allow the real span of $1$ and its axes. Every nonzero allowed $x$ acts injectively on **all** of $\mathbb A_n$ on both sides iff the left basis multiplications $L_i$ satisfy $L_iL_j+L_jL_i=0$ for distinct $i,j\in S$. Then $L_x^TL_x=R_x^TR_x=\|x\|^2 I$. In dimension $8\cdot2^k$, $k\ge0$, the least number of such supports covering all imaginary indices is $2^k$ even with overlap.

## Why it works

**CHECKED.** The signed XOR shifts satisfy $L_i^T=-L_i$ and $L_i^2=-I$ for imaginary units (**CITED** basis alternativity). Anticommutation kills the mixed terms, and conjugation gives the right-hand result. If the anticommutator is nonzero on $e_t$, both orders have the same sign there. Then $(L_i-L_j)e_t\ne0$ is killed by $L_i+L_j$.

**PROVED** in Lemma 2 within either half the old test persists. The new generator is free to add. A mixed pair with nonzero tails $a,b$ tests the associator $(ay)b-a(yb)$ on all $y$, vanishing precisely for equal basis tails from the octonions up (**CITED** rigidity, with a witness construction sketched). Thus partition by the $k$ high bits. Conversely take $8u+1+\operatorname{parity}(u)$ for each high word $u$. Strip common leading bits. At the first disagreement the tails differ either in a remaining high bit or in the parity label. No class can contain two witnesses.

## Limits

The annihilator need not be supported on $S$. The converse uses coincidence of underlying shifts. Nonsingular real pencils in general need not obey these identities. A cover need not be disjoint, but summing the Gram identities without multiplicity correction needs a partition.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED.** No direct use. Quaternion multiplication is already norm preserving and this gives no contraction of a transfer spectrum.
- Restricted clique covers (2026-12-28) · **PROVED** in §§6–7 the packing bound can miss the optimum on a subdemand. See [heptagon stability](heptagon-stability.md) for a controlled case.
