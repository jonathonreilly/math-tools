---
name: Spend interpolation degrees only on exceptional grid entries
does: Lower-bounds the number of failures of row-dependent multiplicative coset constraints on a sum grid.
use_when: Each row has a prescribed value on most columns and simultaneous high-order interpolation is available.
kind: bound
field: Additive combinatorics
status: proved
checked: CHECKED by Codex for the independent jet count, order reduction and cleared congruence at zero. The grid separation descent and numerical constants were not audited.
source: https://doi.org/10.5281/zenodo.25652876 §§1, 3–5 pp. 1–6, Lemmas 4–5
found: 2026-12-26
---

## Statement

PROVED. Let \(A,B\subset\mathbb F_p\) be nonempty of sizes \(m,n\) for odd prime \(p\), \(H\) a proper multiplicative subgroup of size \(t\), \(c_a\ne0\). Let \(r_a\) count \(b\in B\) for which \(a+b\notin c_aH\cup\{0\}\). For integers \(1\le e<n,\ 1\le J<p,\ d\ge2\), put
\[
W_j=[z^j]\prod_{i=1}^d(T+v_i-z)^{-t},\quad
L=e^d+(J-1)(e^d-(e-1)^d).
\]
Require that no nonzero member of the \(\mathbb F_p(T)\)-span of \(v^\alpha W_j\), \(0\le\alpha_i<e,\ 0\le j<J\), agrees on \(B^d\) with a polynomial of individual degrees \(<e\) over that field. Then
\[
J\sum_a(e-r_a)_+^d\le d(t+J)e^d+dJL,\qquad
\sum_a r_a\ge(e/d)(m-dt/J-2d-d^2J/e).
\]
The paper supplies separation in particular for \(d=2,\ n\le J\le t/100,\ eJ\le n^2/600\).

## Why it works

CHECKED. Work modulo \(\Pi=\prod_a(T-a)^J\). For each row force a polynomial \(Q\) of individual grid degrees \(<e\) to vanish whenever any coordinate is exceptional. Distinct roots differ by units in each local ring. Divide out their monic product separately in each coordinate, leaving exactly \(J(e-r_a)_+^d\) parameters. Chinese remaindering makes them independent.

With \(\Psi=\prod(T+v_i-z)\), the identity \(\Psi W'=-t\Psi' W\) removes multiples of \(v_1\cdots v_d W_j\) for \(j>0\), descending first in order, then total monomial degree, since \(j\) is invertible. This leaves at most \(L\) generators. Choose \(C\equiv c_a^{dt}\) on each jet. Reduce the coefficients of \(CQ\sum_{j<J}(T-T^p)^jW_j\) in these generators modulo \(\Pi\), calling the result \(F\).

Truncate \(Q\) to \(T\)-degree below \(mJ-d(t+J)\) and the reduced coefficients below \(mJ-dJ\). Their total linear cost is the right side of the first inequality. If exceeded, a nonzero solution survives. Clear by \(\prod(T+v_i)^{t+J}\). At a good nonzero grid tuple the truncated expansion cancels \(C\) since \(T-T^p\equiv T-a\). A zero coordinate sum supplies order \(J-j\) after clearing and the shift adds \(j\). Exceptions vanish by design. The cleared difference is divisible by \(\Pi\) and has smaller degree. Thus \(F=Q\) on the grid, violating separation since \(Q\) cannot vanish there. Linearize the positive part at zero defects for the second bound.

## Limits

Separation is substantive. A negative final bound has no content. The source develops further variable-dimension estimates separately.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, no use seen. The prime-field shift and exact zero jets have no identified analogue for the Wilson integrals.
- Paley clique problem (2026-12-26), CITED, worked in the paper. Use the negative of a clique as the column set. Any extension needs separation at the proposed sizes and a positive final bracket.
