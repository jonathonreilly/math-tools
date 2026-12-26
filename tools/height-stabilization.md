---
name: Lowering denominators after rank stabilization
does: Converts a bounded rational combination of earlier witnesses into a single integral witness at a lower height modulo a rational error space.
use_when: An accumulated path of rational shifts has the right value but its denominator and coefficient size exceed the earlier search budget.
kind: algebraic
field: Harmonic analysis and lattice arithmetic
status: proved
checked: Codex by hand, quotient divisibility and explicit size loss from rounding in a short spanning set
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Triple-ergodic-averages-with-distinct-integer-slopes-October-4-2026/triple-ergodic-distinct-slopes.pdf §5, common gauge and rational shifts, height stabilization lemma
found: 2026-12-22
---

## Statement

**PROVED (algebraic step isolated).** Let \(U\subseteq\mathbb Q^d\) be a rational subspace spanned by integral vectors of sup norm at most \(H\). Let \(m,m_j\in\mathbb Z^d\), \(\|m_j\|_\infty\le E\), \(1\le j\le r\). Suppose for integers \(D\ge2,\ R\ge\Delta\ge0\),
\[
 m-D^R\sum_{j=1}^r\beta_j m_j\in U,
\]
where \(\beta_j\in\mathbb Q,\ |\beta_j|\le C\), with a positive common denominator at most \(C\ge1\), and \(R-\Delta\ge\lceil\log_2 C\rceil\). Then there is an integral \(m'\) such that
\[
 m-D^\Delta m'\in U,\qquad
 \|m'\|_\infty\le D^{R-\Delta}rCE+dH.
\]
In particular \(m/D^h\) can be replaced modulo \(U\) by \(m'/D^{h-\Delta}\) for \(h\ge\Delta\).

## Why it works

**CHECKED.** The subgroup \(U\cap\mathbb Z^d\) is saturated, so the quotient of \(\mathbb Z^d\) is free. In its integer coordinates \(a[m]=D^R z\) for \(1\le a\le C\), \(z\) integral. Each \(p\mid D\) gives divisibility by \(p^{\Delta v_p(D)}\), since \(v_p(a)\le\log_2 C\). Lift the quotient after division. The difference of this lift from \(D^{R-\Delta}\sum\beta_jm_j\) lies in \(U\). Expand the difference in an independent sublist of the short spanning vectors, round its coefficients to integers, and subtract the rounded combination. This costs at most \(dH\), even when the spanning vectors generate a proper sublattice.

**PROVED.** In the application take increasing rational spans of admissible relations and of bounded integer errors. If their dimensions sum to at most \(s\), at most \(sR\) windows \([h-R,h]\) contain a strict increase after the left endpoint. Away from these and the initial \(R\) heights, Cramer's rule expresses a current relation in the earlier basis, and the cleared discrepancy lies in the earlier error space. This is the displayed hypothesis. Choosing the search radii to dominate the displayed bound converts paths in a coarser frequency graph into direct edges at the earlier height.

## Limits

**CHECKED.** Working modulo an unsaturated integer span can introduce torsion. With \(U=0,D=2,R=\Delta=1,m=m_1=1,\beta_1=1/2\), divisibility fails when the spare height is removed. Controlling denominators alone does not supply short error generators. I did not check the external analytic frequency-gap construction.

## Tried on

- **ARGUED • Yang–Mills (2026-12-22, no direct use).** This removes denominators in a fixed rational relation space. It gives no control of noncommutative holonomy or the weights of representation channels. First test whether the proposed error quotient is torsion-free before applying it to flux constraints.
