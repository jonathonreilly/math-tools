---
name: Surjectivity from separable evaluations
does: Extract an onto map to a separable infinite-dimensional space from norm separability of evaluations on a dual subspace.
use_when: You know the range is separable but it may fail to be closed.
kind: construction
field: Banach space theory
status: proved
checked: Codex checked the adjoint lower bound and the dense-to-onto step.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Relative-independence-of-the-separable-quotient-problem-September-23-2026/paper.pdf §2, prefix normers and evaluation criterion, applied in §§3–4 and 9
found: 2026-12-26
---

## Statement

PROVED. For a real or complex Banach space X let $R_F x(f)=f(x)$ for $f\in F\subset X^*$. There is a bounded surjection of X onto a separable infinite-dimensional Banach space if and only if some closed infinite-dimensional F has $R_F(X)$ norm separable in $F^*$. One may require F separable. More precisely, from such F one can choose unit $f_n\in F$ with prefix projections of norm ≤ 2 on $G=[f_n]$ (closed span), so $R_G$ maps X onto the closed span Z of the coefficient functionals in $G^*$ and $\|R_G^*h\|\ge\|h\|/2$ for $h\in Z^*$, taking Z as codomain.

## Why it works

PROVED. Pull back a closed separable infinite-dimensional dual subspace from any given quotient for necessity. Conversely choose $R_F x_j$ dense in the evaluation image. Pick $f_n$ annihilating $x_1,\ldots,x_n$ and all earlier finite norming sets. Choose $D_n\subset B_X$ finite such that the supremum there is at least half the norm on the first n vectors' span. Only finite codimension is lost. Evaluating on $D_m$ kills every tail, so prefixes cost ≤ 2 and coefficient functionals $f_i^\#$ cost ≤ 4. Each $R_G x_j$ has finite expansion, hence all evaluations land in Z.

CHECKED. For $h\in Z^*$, put $v_m=\sum_{i\le m}h(f_i^\#)f_i$. On $D_m$, $R_G^*h=v_m$, so $\sup\|v_m\|\le2\|R_G^*h\|$. Every finite coefficient combination u satisfies $h(u)=u(v_m)$ eventually. Density proves the bound without convergence of the $v_m$. Hahn–Banach gives $\tfrac12 B_Z\subset\overline{R_G(B_X)}$. Repeatedly halve the residual, giving an exact lift of cost ≤ 4 times its norm.

## Limits

The original $R_F$ need not be the surjection obtained. Weak-star separability does not give the norm approximation used here. No set-theoretic hypothesis is needed for the criterion. I did not rederive the whole scalar-field transfer.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · No direct use. A separable quotient can discard precisely the modes whose gap is in question. A direct sum with invisible arbitrarily low eigenvalues defeats that inference.
