---
name: From simple discriminant roots to bounded-degree finiteness
does: Convert a modular branch count on a degree-n cover into a strict cutoff for primitive closed points.
use_when: A specialized equation is tractable but a complete ramification calculation is unavailable.
kind: algebraic
field: Arithmetic geometry
status: conditional
checked: Codex checked the degree-drop example, simple-root lift argument and strict threshold. The large symbolic computations and cited height theorem were not replayed.
source: https://doi.org/10.5281/zenodo.25643494 §§1–4, pp. 2–5, Proposition 1 and threshold comparison
found: 2026-12-28
---

## Statement

**CHECKED** deduction using a **CITED** finiteness criterion. Let a smooth projective geometrically irreducible curve $X$ over $\mathbb Q$ map to $\mathbb P^1$ by $t$ with degree $n\ge2$. Suppose the generic fiber is given by a separable binary form $F(t;Y,Z)$ of degree $n$ in $(Y,Z)$ with integral polynomial coefficients. If the fixed-degree binary discriminant has at least $r$ simple geometric roots in the affine $t$-line modulo a prime of nonzero reduction, then
$$2g(X)-2\ge r-2n.$$
Consequently, assuming the Vojta criterion quoted in the paper, for any integer $d\ge1$ with $2nd<r$, there are finitely many closed points $x$ of degree at most $d$ satisfying $\mathbb Q(x)=\mathbb Q(t(x))$. The same argument works counting only simple rational residue roots as a lower bound.

## Why it works

**CHECKED.** Compute the discriminant as a polynomial in $t$ of degree at most $(2n-2)D$ for coefficient degree bound $D$. For interpolation via ordinary univariate discriminants skip nodes where the leading coefficient vanishes and use more than the degree bound in distinct valid nodes. In $tY^5+Y^4Z+Z^5$ at $t=0$ the root at infinity is simple. The binary discriminant there is $256$ by the product rule for $Z(Y^4+Z^4)$, so inserting zero is incorrect.

Each simple root lifts separately over a finite unramified extension by Hensel's lemma. At the lifted simple zero, a projective change can move infinity away from the fiber. The polynomial order has discriminant valuation one. The square of the index between that order and the integral closure divides its discriminant, so normalization cannot erase this branch. Riemann–Hurwitz gives the bound. **CITED** the finiteness criterion needs $n(d-1)<g-1$, giving the stated strict test. For $n=5$ and $r=112$ it permits $d=11$. A stronger genus input $g=61$ would permit $12$.

## Limits

**CHECKED.** Use the largest certified lower bound, never add counts from different primes. An irreducibility witness after specialization does not by itself guarantee geometric irreducibility. Check the hypotheses separately. The paper imports the stronger ramification profile. Its individual lines do not cover its parameter surface.

## Tried on

- **ARGUED · Irrationality measures for π (2026-12-28), limited.** Screen one-parameter rational weight searches for exceptional loci. Finiteness supplies neither an effective list nor an improved approximation exponent.
- **ARGUED · Yang–Mills (2026-12-28), no use seen.** A general physical coupling is not a primitive algebraic point of bounded degree.
