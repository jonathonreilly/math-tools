---
name: Uniqueness of an algebraic variational multiplier
does: Reduce a family of jet multipliers to one line by differentiating at twice a maximal jet index.
use_when: A cyclic identity reduces to Euler equations and a multiplier algebraic over a single leading symbol.
kind: rigidity
field: Free algebra and variational calculus
status: proved
checked: I checked the highest jet isolation and the Laurent-order argument.
source: https://arxiv.org/pdf/2612.35832v1 §5, pp. 17–21, Lemmas 5.2–5.4 and Proposition 5.1
found: 2026-12-26
---

## Statement

**PROVED** (commutative step of Lemmas 5.3–5.4). Let \(J=\mathbb C(u_{i,\alpha}:1\le i\le m,\alpha\in\mathbb N^2)\) with independent variables, \(D_j u_{i,\alpha}=u_{i,\alpha+e_j}\). Fix nonconstant \(\rho\in J\). Among \(y\in J\) algebraic over \(\mathbb C(\rho)\), solutions of
\[
 \sum_\beta(-D)^\beta(y\,\partial_{u_{i,\beta}}\rho)=0\qquad(1\le i\le m)
\]
span at most one complex dimension. Only finitely many jets occur in each rational expression.

## Why it works

**CHECKED.** Relative algebraic closedness of a rational field in a purely transcendental extension puts \(y\) in the variables of \(\rho\). If the largest order \(k\) is zero, the equations force \(y=0\). Otherwise choose an \(i\) at order \(k\) and its lexicographically largest index \(\alpha\) there. Write \(\xi=u_{i,\alpha}\). Differentiate equation \(i\) in \(u_{i,2\alpha}\). All \(k\) derivatives must hit one order-\(k\) jet of species \(i\). Both indices are at most \(\alpha\) in lexicographic order and sum to \(2\alpha\). Only \(\partial_\xi(y\partial_\xi\rho)=0\) remains up to sign. The ratio of two nonzero solutions is independent of \(\xi\). A nonconstant such ratio algebraic over \(\mathbb C(\rho)\) would make \(\rho\) algebraic over a field omitting \(\xi\), impossible.

**PROVED · source bridge.** In the associative product \(a\star b=\sum_{j\ge0}\hbar^j(D_1^ja)(D_2^jb)/j!\), integration by parts makes cyclic permutations legal modulo total derivatives. Extract a leading conormal symbol against a free variation to get the displayed equations. Scaling \(u_{i,(a,b)}\) by \(\lambda^a\) grades each Laurent coefficient by its order. Proportional leading terms must have equal order. Subtracting them cannot give a nonzero solution of higher order.

## Limits

**ARGUED.** Algebraicity and independent jets do real work. For lifting, the embedding must be injective and the scaling must fix the original expressions. Neither follows from the Euler equations.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** Test only for identities among local counterterms. Bianchi identities already violate free jet independence in curvature variables. No direct quantitative gap use.
