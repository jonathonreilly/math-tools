---
name: Freezing eigenvalues of normalized translations
does: Find a multiplicative state inside a compact convex family preserved by normalized multiplication.
use_when: An additive separating functional must keep all contextual inequalities when upgraded to a character.
kind: algebraic
field: Ordered semirings
status: proved
checked: CHECKED by Codex — checked invariant convex slices and the amplification with only one copy of the multiplicative catalyst. The fixed point theorem is imported.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Matrix-Multiplication-Nine-Fourths-October-2-2026/paper.pdf Appendix A, multiplicativity lemma and detecting-character proof
found: 2026-12-26
---

## Statement

**PROVED.** Let \(S\) be the commutative semiring of finite complex trilinear tensors modulo mutual restriction, with full direct sum and tensor product. A state is a nonnegative additive map with value 1 at the scalar unit, monotone under legwise linear restrictions. Let \(K\) be a nonempty convex set of states compact for pointwise convergence. Suppose for each nonzero \(z\) and \(\lambda\in K\),
\[
 (P_z\lambda)(x)=\lambda(zx)/\lambda(z)\in\mathbb R,\qquad P_z\lambda\in K .
\]
Then \(K\) contains a multiplicative state. **CHECKED** the same proof needs only a commutative semiring, positive values on every nonzero element and the stated compactness, convexity, normalization and invariance.

## Why it works

**CITED** Schauder–Tychonoff gives a fixed point \(\mu\) for the continuous \(P_z\). In the tensor case every nonzero \(z\) restricts to 1. **CHECKED.** Freeze \(c=\mu(z)\) and impose \(\lambda(zx)=c\lambda(x)\) for every \(x\). This is a closed convex nonempty slice of fixed points. Commutativity keeps the slice invariant under all \(P_w\). Iterate for any finite set of elements, then use compactness of the original family and the closed fixed sets.

**PROVED application.** For the matrix product tensor \(T_d=\sum_{i,j,k\le d}x_{ij}y_{jk}z_{ki}\), let \(\nu=\inf_{d\ge2}\log_d\operatorname{rank}T_d\). Impose \(\lambda(T_ds)\ge k\lambda(s)\) for all \(s\), with integer \(0\le k<d^\nu\). Nonemptiness is substantive. A finite inconsistent subsystem would separate by a rational cone certificate. Clearing denominators and adding a common direct summand to interpret formal differences gives \(D+ks\ge D+m+T_ds\), with \(m>0\) scalar copies and \(s\ne0\) by flattening rank. Here \(\ge\) means restriction. Reuse \(D\) additively \(n\) times. Since \((\operatorname{rank}D)s\ge D\), this gives \(Ls\ge nT_ds\) with \(L=nk+\operatorname{rank}D\). Iterate by substituting for \(Ls\), keeping just one \(s\), to get \(L^js\ge n^jT_{d^j}s\). For fixed \(\epsilon>0\) choose \(u\) with rank at most \(u^{\nu+\epsilon}\), then \(n^j\) can supply \(T_{u^{\lfloor j\log_u(n)/(\nu+\epsilon)\rfloor}}\). Multiply matrix sizes. Taking roots first in \(j\), then \(\epsilon\downarrow0\), gives \(L\ge nd^\nu\), impossible as \(n\to\infty\).

## Limits

The full fixed set of a normalized translation need not be convex. Only the slice with its eigenvalue fixed is used. An inequality at the unit alone supplies no invariance.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), failed for unrestricted tensor order.** Even a scalar can be enlarged by restriction. A positive normalized Wilson amplitude is not monotone for that order. Restricting admissible operations would require a new invariant, nonempty family.
- **ARGUED — Asymptotic tensor comparison (2026-12-26), worked in the source.** For simultaneous lower constraints look for a single finite inconsistency certificate before invoking compactness.
