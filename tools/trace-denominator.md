---
name: Denominator correction for a fiber trace average
does: Detect a constant-size bias when replacing a volume by the actual number of parameters.
use_when: The centered average stays bounded but the term being subtracted grows like a square root.
kind: counterexample
field: Arithmetic geometry
status: proved
checked: Codex · expanded the reciprocal and checked the constant elliptic family
source: https://hexagonmath.org/2612.09408v1 §5, dividing by the number of parameters and the lost-section example
found: 2026-12-29
---

## Statement

PROVED · Let $\mathcal X\to Y$ be proper flat surjective between smooth projective geometrically integral varieties over a number field, with geometrically integral generic fiber $X$, $m=\dim Y\ge1$, $\dim X\ge1$. Use good finite places, residue field size $q$, and geometric Frobenius trace $a$ on first étale cohomology. Put $B$ equal to the constant trace of $\mathrm{Pic}^0(X)$ and $J$ the Albanese variety of $Y$. Sum $a(\mathcal X_y)$ over all rational base points, including singular fibers. Divide this sum by $q^m$ to get $A$, or by the number of points to get $A'$. Then
$$a(B)-A'=a(B)-A-a(J)a(B)/q+O(q^{-1/2}).$$

## Why it works

CITED · Point counting gives $D=\#Y/q^m=1-a(J)/q+O(q^{-1})$ and both traces are $O(\sqrt q)$. PROVED · §§2–4 separate the two fiber traces inside twisted second cohomology and obtain $a(B)-A=O(1)$. CHECKED · Substitute $A'=A/D$. The error from replacing $A$ by $a(B)$ in the cross term is only $O(q^{-1/2})$.

For $E\times E\to E$ over the rationals every fiber is $E$. Hence $a(E)-A'=0$ identically but $a(E)-A=(a(E)^2-a(E))/q$. The identity section varies with the parameter and survives modulo constants.

## Limits

The scalar mean correction is the negative rank of $\mathrm{Hom}(J,B)$ over the base field under the paper's CITED prime estimates. I did not verify the imported comparison or analytic theorems. A denominator tending to one alone provides no error rate for the centered quantity.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) Useful as a normalization check only. Multiplying each link weight by a common constant cancels in the two-box difference by the volume factor. For a box-dependent change first retain the exact difference of the two log corrections. No decay estimate follows.
