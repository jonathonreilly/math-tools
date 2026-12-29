---
name: Detecting fiber degree by a single orbit of lines
does: Recovers a polynomial degree filtration on a homogeneous affine bundle from growth along translated curves.
use_when: A nilpotent flow produces affine lines and one direction has a dense stabilizer orbit.
kind: algebraic
field: Representation theory
status: proved
checked: CHECKED by Codex the translated top coefficient and descent through degrees, assuming the dense orbit.
source: https://arxiv.org/pdf/2612.41094v1 §§3–6, Prop. 3.5, Thm. 4.6, Lemmas 5.2 and 6.1, pp. 9–14
found: 2026-12-26
---

## Statement

**PROVED** in the short-root setting. **CHECKED** abstract version. Let $G$ be a complex algebraic group, $B$ a closed subgroup acting affinely on $A=x+N$ with linear part $\rho$ on a finite dimensional vector space $N$. On $G\times^B A\to G/B$ take a section of a bundle pulled back from $G/B$, polynomial on fibers with a common finite degree bound. Suppose $\{\rho(b)v:b\in B\}$ is Zariski dense in $N$. The fiber degrees are all at most $p\ge0$ iff the section has degree at most $p$ on $t\mapsto[g,x+tv]$ for every $g\in G$, in a fixed trivialization of the value space over each base point.

## Why it works

**CHECKED.** Hold $gB$ fixed and use representatives $gb$. This gives the lines $bx+t\rho(b)v$ in the same affine chart. For candidate top degree $q>p$, the coefficient of $t^q$ is the top homogeneous part evaluated at $\rho(b)v$. The varying shifts disappear. Vanishing on the orbit kills that polynomial, so descend in $q$. A fixed change of trivialization of the target preserves the degree. In the paper surjectivity of the infinitesimal orbit map gives density, using a root-by-root spanning check.

## Limits

Without density a top symbol vanishing on all tested directions can survive, for example $Y^2$ on horizontal lines. Equality of filtrations does not ensure every symbol lifts. The paper uses a separate cohomology vanishing input for that. I did not verify all four root calculations or the vanishing theorem.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — No direct gap use. On local field polynomials one could first check whether a gauge orbit detects all top symbols. Even the adjoint orbit of one nonzero SU(2) element has a fixed quadratic invariant, so the required affine density generally fails. Orbit dimension must be checked on the actual symbol space.
