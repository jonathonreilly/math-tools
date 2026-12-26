---
name: Fourth-order twist formulas with a common smoothing
does: Evaluate four low-order knot obstructions throughout an antiparallel twist family from a single resolution.
use_when: Lower-order invariants vanish along a parameter locus and one needs the next coefficient or a concordance test.
kind: algebraic
field: Knot theory
status: proved
checked: Codex checked finite differences and the saddle genus, with the paper’s skein convention
source: https://arxiv.org/pdf/2612.40274v1 Lemmas 3.2–3.3, Corollaries 3.4–3.5 pp. 4–7 and Lemma 6.4 pp. 18–19
found: 2026-12-26
---

## Statement

PROVED · Let \(K_n\), \(n\in\mathbb Z\), be oriented knots differing only in a two-strand antiparallel box with \(2n+\epsilon\) signed crossings, fixed \(\epsilon=0\) or \(1\), indexed so \((K_n,K_{n-1},L)\) is the positive, negative, oriented-smoothing skein triple. Suppose both components of the common resolution \(L\) are unknots. Use \(\nabla_+-\nabla_-=z\nabla_0,\ t^{-1}V_+-tV_-=(t^{1/2}-t^{-1/2})V_0\), unknot values one. Write \(a_j=[z^j]\nabla,\ j_i=[h^i]V(e^h),\ J=-j_3/3,\ \lambda=a_1(L),\ \alpha=a_2(K_0)\). With subscripts \(n\) denoting \(K_n\),
\[
\begin{aligned}
a_{2,n}&=\alpha+n\lambda,& a_{4,n}&=a_{4,0}+n a_3(L),\\
J_n&=J_0+2n\alpha+n\lambda(n+\lambda),\\
j_{4,n}&=j_{4,0}-6n(J_0+n\alpha)-3n a_3(L)\\
 &\quad-n\lambda(2n^2+3n\lambda+2\lambda^2)-n\lambda/4.
\end{aligned}
\]
Even without unknotted components the Ozsváth–Szabó invariant satisfies \(|\tau(K_m)-\tau(K_n)|\le1\) for every \(m,n\).

## Why it works

Smoothing cuts the twisted band, leaving removable kinks. CHECKED · Backward differences of the displayed polynomials are respectively \(\lambda,a_3(L),a_{2,n}+a_{2,n-1}+\lambda^2\), and
\(-3(J_n+J_{n-1})-2\lambda^3+3\lambda/4-3a_3(L)\),
as required by the paper's skein comparisons. The same resolution joins any two knots by two oriented saddles, giving a connected cobordism with Euler characteristic \(-2\) and two boundary components, hence genus one. CITED · The concordance genus bound gives the inequality. Compare to one member of known \(\tau=2\) to exclude zero throughout.

## Limits

The polynomial specialization needs unknotted resolution components, and mirror conventions affect odd terms. I did not verify each pretzel specialization, the surface diagrams or the imported surgery obstructions.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No use seen for a four-dimensional pressure. A topological skein recurrence has no supplied Wilson-weight analogue.
- Cosmetic surgery conjecture (2026-12-26) · ARGUED · Try the common resolution on other twist families. If every accessible anchor has |τ| at most one the cobordism argument cannot exclude zero. The paper reports a separate general claim whose status I did not assess.
