---
name: Splitting monomial relations along a recurrence
does: Bounds the number of exceptional exponents permitting cancellation across nonproportional groups independently of the common denominator.
use_when: Exponents are integer specializations of an expanding rational recurrence and relation coefficients vary with the index.
kind: algebraic
field: Exponential polynomials
status: proved
checked: Codex checked the residue separation, determinant recursion and order count, taking the recurrence zero theorem as cited
source: https://arxiv.org/pdf/2612.36826v1 §3.3, Lemma 3.7, pp. 13–15
found: 2026-12-28
---

## Statement

PROVED. Let \(P\) be monic rational of degree \(s\ge1\) with nonzero roots generating a torsion-free multiplicative group, and at least one root of modulus greater than 1 in each irreducible factor. Define \(t_r(n)\) by \(X^n\bmod P=\sum_{r<s}t_r(n)X^r\). In the function field of an irreducible complex variety take \(z_{ir}\ne0\), \(1\le i\le m,0\le r<s\). Group indices whose coordinatewise ratios are all constant. For each integer \(Q>0\), except for at most \(R(m,s)\) indices \(n\ge0\) with all \(Qt_r(n)\) integral, every complex linear relation among \(\prod_r z_{ir}^{Qt_r(n)}\) holds separately in each group. The exceptional set may depend on \(Q\).

## Why it works

Keep one representative per group. Encode \(t_r\) as a formal exponential polynomial \(T_r=\sum p_\beta(Y)[\beta]\) in the group ring, weighting by maximum \(\log|\beta|\). The ring is a domain, weights add, and a coefficient derivation cannot increase weight. Every nonzero rational combination of the \(T_r\)'s has positive weight by the first \(s\) values and Galois invariance.

Choose a derivation so \(L_i=Q\sum T_r\partial z_{ir}/z_{ir}\) have pairwise differences of positive weight. For one pair differentiate in a nonconstant ratio included in a transcendence basis. Field trace and residue at zero extract the integer orders of the norms of all ratios, with the chosen one contributing the extension degree. No new base can appear. Avoid finitely many proper linear subspaces to handle all pairs.

CHECKED. In the determinant with rows \(B_j(L_i)\), \(B_0=1,\ B_{j+1}=(\partial+L)B_j\), subtract \(L_1\) from all arguments by triangular row operations. Expand at the resulting zero argument. Factor \(D_i=L_i-L_1\) out of each remaining column. The smaller determinant has arguments \(D_i+\partial D_i/D_i\), whose differences still have positive weight. Induct. Evaluation gives a Wronskian divided by the monomials. With \(M=\binom m2\), at most \(M\) root factors occur per term and coefficient degree is at most \(M(s-1)\). Specialize at a common regular point preserving nonzero coefficients.

## Limits

CITED Schmidt's uniform zero bound for nondegenerate recurrences, here of order at most \(\binom{s+M}{s}(1+M(s-1))\). Torsion would allow periodic zeros. I did not check that external theorem or quantitative constants. The determinant tests constant-coefficient relations at each index, not relations over the function field.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No use seen. The running coupling and interacting transfer spectra do not give a fixed finite-order rational recurrence.
