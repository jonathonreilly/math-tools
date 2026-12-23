---
name: Integer trace of a repeated random word
does: A strict approximation to a positive trace-one operator forces real irreducibility.
use_when: The same random product can be run twice, and the letters need not be isometries.
kind: rigidity
field: Quantum foundations
status: proved
checked: CHECKED by contracting the flip and testing strictness on a two-dimensional projection
source: https://hexagonmath.org/2612.05825v1 §3.1–3.2, Lemmas 2–3 pp. 4–5
found: 2026-12-22
---

## Statement

PROVED. Let finitely many invertible real endomorphisms $D_i$ on a nonzero finite-dimensional space generate uniformly bounded products. Draw letters independently with fixed positive probabilities $p_i$, set $G_j=D_{i_j}\cdots D_{i_1}$, $G_0=I$, and $Z=\lim_n n^{-1}\sum_{j<n}E[G_j^2]$. For each invariant subquotient $U$ put $P=\sum p_i D_{i,U}^{\otimes2}$. Then
$$\operatorname{tr}Z_U=\dim\ker(I-P)|_{\mathrm{Sym}^2 U}-\dim\ker(I-P)|_{\wedge^2 U},$$
where each dimension is for the restricted operator. If in some Euclidean coordinates a symmetric $N>0$, $\operatorname{tr}N=1$, satisfies $\|(Z-N)v\|<\|Nv\|$ for every nonzero $v$, the trace is one and the letters are jointly irreducible over the reals.

## Why it works

The Cesàro means of $P^j$ project onto its fixed space because powers are bounded. The flip commutes with this projection and $\operatorname{tr}(\mathrm{flip}\,G^{\otimes2})=\operatorname{tr}(G^2)$. Write $Z=(I+R)N$ with $\|R\|<1$. The trace lies strictly between zero and two and the similar matrix $N^{1/2}(I+R)N^{1/2}$ has positive symmetric part. Any proper invariant splitting into subspace and quotient would give two positive integral traces.

## Limits

CHECKED strictness. For the single letter $\mathrm{diag}(1,1/2)$, $Z=\mathrm{diag}(1,0)$ has trace one and equality in the norm comparison for $N=I/2$. Independent draws for the second pass break the flip calculation. I did not check the operational reconstruction relying on external results.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. Failed as a quantitative gap test. A plane rotation through any angle other than a multiple of π is irreducible, yet its powers preserve norm. No decay rate follows.
