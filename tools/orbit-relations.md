---
name: Separating a point from every orbit component
does: Finds one bounded-degree relation vanishing at a point but nonzero on each prescribed orbit closure.
use_when: A point ideal and generators are available but the component equations are expensive.
kind: algebraic
field: Period theory
status: proved
checked: Codex checked termination, translate order and simultaneous avoidance
source: https://hexagonmath.org/2612.05845v1 §3.3, Proposition 3.3 (10–11)
found: 2026-12-22
---

## Statement

PROVED · In the finite-dimensional part of the argument take an infinite coefficient field \(F\), a matrix \(c\) over an extension, and the known space \(J_0\) of homogeneous degree \(d\) forms over \(F\) vanishing at \(c\). Let \(\Gamma\subset GL_n(F)\) have a finite symmetric generating set \(A\), and specify finitely many translates \(c\Gamma\gamma_j\) with \(\gamma_j\in GL_n(F)\). Put \(\rho(g)f(X)=f(Xg)\). Iterate
\[
 J_{i+1}=J_i\cap\bigcap_{g\in A}\rho(g)^{-1}J_i.
\]
At equality call the result \(J_*\). A single form in \(J_0\) nonzero somewhere on **each** translated orbit exists iff every \(J_0\cap\rho(\gamma_j)^{-1}J_*\) is proper in \(J_0\). Zariski closures give the same test.

## Why it works

CHECKED · Step \(i\) tests precisely all words of length at most \(i\). Equality makes the subspace invariant, after at most \(\dim J_0\) strict drops. Translating last evaluates \(f(cg\gamma_j)\). A finite union of proper subspaces cannot exhaust a vector space over an infinite field. Search a basis with coefficients \(1,t,\ldots,t^{b-1}\) and avoid finitely many roots.

## Limits

This does not supply the point ideal or guarantee a degree. For periods the paper uses a finite-index monodromy subgroup, geometric orbit identification and bounded invariant tensors. CITED · The point period theorem and tensor recognition are additional inputs. I did not verify these or the claimed effective Hodge algorithm.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No clear use for the pressure bound. A fixed-degree invariant test could only exclude candidate degeneracies visible at that degree. Test first for distinct holonomies with identical truncated data.
