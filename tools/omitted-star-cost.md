---
name: Factorial cost of observing an omitted lattice star
does: Constructs unit states with factorially small overlaps against bounded path observations.
use_when: Density of retained observables is being used as if it gave a stable inverse.
kind: counterexample
field: Lattice gauge theory and approximation theory
status: proved
checked: Codex checked the Chebyshev and orthogonality estimates and their SU(2) analogue by hand. No proof replay.
source: https://doi.org/10.5281/zenodo.25655678 Theorem 1.2, §4
found: 2026-12-26
---

## Statement

**PROVED.** On $\mathbb Z\times\mathbb Z^3$ take a gauge-invariant Wilson SU(3) Gibbs measure, symmetric and positive under reflection in time zero, with Haar reference and plaquette weight $\exp[-\beta(1-\operatorname{ReTr}U/3)]$, $\beta>0$. At each spatial root in a set with pairwise $\ell^1$ distances at least four omit the six incident spatial links and outgoing time link at every time. For $k\ge1$ available roots, $1\le m\le3$ integral, and $n\ge1$ integral there is a gauge-invariant local time-zero physical unit vector $[f]$ such that every $g$ in the path $L^2$ closure of retained nonnegative-time gauge-invariant observations with $\|[g]-[f]\|\le\epsilon<1$ satisfies
$$
 \|g\|_{L^2}\ge(1-\epsilon)e^{-12\beta k}\left(\frac{n!}{2(3\beta/4)^n}\right)^{2mk}.
$$
Brackets denote the site-reflected Hilbert quotient.

## Why it works

**CHECKED.** Take $m$ squares per root using distinct spokes, multiply the characters of type $(n,0)$ and divide by all touching spatial weights before normalizing. Condition on the exterior except the time-zero stars and adjacent root time links. After cancellation, each used spoke has two time factors with combined exponent $-2\beta+t$, $t\in[-\beta,2\beta]$. Interpolation of degree $n-1$ costs at most $2(3\beta/4)^n/n!$. Every polynomial part dies by tensor degree. Multiply errors, use center invariance and Jensen for the conditional normalization, then pair with $g$.

## Limits

**CHECKED.** The error is in the physical norm and the price in the original path norm. No upper energy bound is imposed on the hard targets. Arbitrarily costly approximation is consistent with dense range.

## Tried on

- Yang–Mills mass gap (2026-12-26). **CHECKED · worked for the obstruction.** SU(2) with normalized trace has $t\in[-2\beta,2\beta]$. Spin $n/2$ needs $n$ factors. Replacing $3\beta/4$ by $\beta$ gives the same lower bound by the center sign argument. **ARGUED · open at low energy.** Vanishing projection of these states onto the low band kills this use.
