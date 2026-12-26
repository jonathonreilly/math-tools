---
name: Triangular inversion for weighted Legendre sums
does: Classify polynomial endpoint formulas and construct the unique certificate with minimal prefactor.
use_when: The recurrence is symmetric after centering the index at a half-integer.
kind: algebraic
field: Orthogonal polynomials
status: proved
checked: Codex checked the boundary difference, triangular coefficient and necessity
source: https://hexagonmath.org/2612.08025v1 §§2–3, The integral triangular operator and Polynomial weights and their boundary factors
found: 2026-12-26
---

## Statement

**PROVED** Write \(t=1-x,\ z_n=2n+1,\ u_n=z_n^2\), and \(P_n\) for the Legendre polynomials normalized by \(P_n(1)=1\). For nonzero \(b,W\in\mathbb Q[X]\) there exists \(Q\in\mathbb Q[y,t]\) satisfying for every \(N\ge1\)
\[
 b(t)\sum_{n<N,\ n\ge0}W(z_n)P_n(x)
 = B_N(Q):=N[Q(u_N,t)P_{N-1}(x)-Q(u_{N-1},t)P_N(x)]
\]
if and only if \(W(z)=zF(z^2),\ d=\deg F,\ t^{d+1}\mid b(t)\).
The unique solution is \(Q=(b/t^{d+1})\sum_{i=0}^d t^iT^{d-i}F\), with
\[
 (Tf)(z^2)=\frac{2zf(z^2)-(z+1)f((z+2)^2)-(z-1)f((z-2)^2)}{2z}.
\]

## Why it works

**CHECKED** Odd-part extraction shows integrality and \(T(y^d)=-8d^2 y^{d-1}+\cdots\) for \(d>0,\ T1=0\). The three-term recurrence yields \(B_{n+1}-B_n=z_n[(t-T)Q](u_n,t)P_n\), including \(B_0=0\). Infinitely many \(z_n\) force oddness and \((t-T)Q=bF\). Sending \(\sum t^ih_i\) to \(\sum T^ih_i\) kills the left side. The different degrees of the nonzero iterates force the first \(d+1\) coefficients of \(b\) to vanish. The displayed series telescopes and the leading \(t\)-degree proves uniqueness.

## Limits

The classification concerns the specified common polynomial at the two endpoints. In characteristic \(p\), the lowering coefficient can vanish. I did not check the modular variants.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). SU(2) characters have a different three-term recurrence. Reject this direct formula at \(n=1\) by comparing \(P_1(x)=x\) with the character \(2x\). No useful estimate yet.
