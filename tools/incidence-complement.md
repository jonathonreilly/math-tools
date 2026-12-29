---
name: Bounding centered incidence powers by localization on the complement
does: Obtain square-root cancellation in operator norm from smooth projective fibers and a bounded affine presentation.
use_when: Absolute walk counts lose the centering term and pointwise cancellation gives a dimension loss.
kind: bound
field: Arithmetic geometry and extremal graphs
status: proved
checked: CHECKED by Codex on shifts, weights, even trace limit and the affine-only counterexample
source: https://hexagonmath.org/2612.07457v1 §2, incidence norm theorem, and §3, smoothing lemma
found: 2026-12-28
---

## Statement

PROVED using CITED cohomological inputs. Let $X\subset\mathbb P^N$ be projective over $\mathbb F_q$ with smooth affine open $U$ of pure dimension $s$. Let $Z\subset U\times X$ be cut out by $1\le c\le s$ symmetric bilinear forms in projective coordinates. Require the second projection $g:Z\to X$ smooth of relative dimension $d=s-c$ over the whole target. Suppose $U$ has a closed affine presentation in $b_0\ge1$ coordinates with equations for $U$ and the incidence on $U\times U$ of degree at most $D_0\ge1$ defining the geometric sets. Let $A$ be the incidence matrix on $U(\mathbb F_q)$ including the diagonal, $J$ all ones. Then
\[
 \|A-q^{-c}J\|_{2\to2}\le(1+q^{-1/2})(24D_0+12)^{b_0}q^{d/2}.
\]

## Why it works

Extend an input complex by zero to $X$, pull back to $U\times X$, restrict to the complement of $Z$, then star-push to $U$ with shift $s+c-1$ and Tate twist $c$. The complement has a cover by $c$ relative affine opens. Artin vanishing makes $\max_j(j+\dim\operatorname{supp}\mathcal H^j)$ nonincreasing under this operation. Thus on iterated point inputs no positive stalk degrees survive.

Only now use localization. Smooth pullback replaces the exceptional restriction by shift $-2c$ and twist $-c$. Expand into incidence and unrestricted compact walk steps. A word of length $w$ with $v$ unrestricted steps has shift $wd+(2c-1)v$ and twist $cv$, hence weight bound $q^{wd/2-v/2}$ in surviving degrees by Deligne. Long exact sequences bound multiplicities separately by degree. The Wan–Zhang total Betti bound is $3C^{w-1}$ per fixed-endpoint walk variety, $C=(24D_0+12)^{b_0}$. Summing gives $3C^{w-1}q^{wd/2}(1+q^{-1/2})^w$. Take even trace roots at fixed $q$.

## Limits

CHECKED the lost half-power per free step. The affine-only example $x_1+y_1=0$ on $\mathbb A^s$, $s\ge2$, acts by $q^{s-1}$ times reflection on mean-zero first-coordinate functions. The fiber jumps at projective infinity. I did not rebuild the sheaf theory or the random pattern-counting argument.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. Frobenius weights for finite-field incidences supply no corresponding bound on compact Haar integrals.
- Diagonal Ramsey numbers (2026-12-28) — ARGUED, candidate host construction. Check the forbidden subgraph counts separately. A spectral estimate alone tolerates exceptional cliques.
