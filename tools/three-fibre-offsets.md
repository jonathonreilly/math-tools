---
name: Choosing offsets with no nonlinear three-fibre map
does: Make a finite set of rational points support only degree-one maps with zeros, poles and ones in any prescribed small subset.
use_when: A power sieve fails if a rational function and its complement use the same short divisor list.
kind: rigidity
field: Arithmetic geometry
status: proved
checked: Codex by hand, the collision specialization and tame bound
source: https://hexagonmath.org/2612.08144v1 §10 lemma between lower bound and sharpness theorem
found: 2026-12-26
---

## Statement

PROVED. Given $k\ge r\ge2$, effectively choose distinct increasing nonnegative integers $h_1,\dots,h_k$. For every $r$-subset $I$, a nonconstant rational function on the geometric projective line whose complete fibres over $0,1,\infty$ lie in $\{-h_i:i\in I\}\cup\{\infty\}$ has degree 1. This holds in characteristic zero and outside a computable finite set of primes in characteristic $p$ for degree $<p$.

## Why it works

CHECKED. Riemann–Hurwitz gives at least $d+2$ points, so enumerate disjoint supports and multiplicities only for $2\le d\le r-1$. For each assignment the corresponding degree-$d$ binary products must be linearly dependent. Collapse the points within each fibre to a different point per fibre, using infinity for its own group. Now the forms become equivalent to $X^d,Y^d,(X+Y)^d$, independent. Some minor is a nonzero polynomial even on the finite chart by multihomogeneity. Avoid all these finitely many zero sets by enumeration. Discard primes dividing the chosen minors or pairwise differences.

## Limits

Degree one survives. The positive-characteristic bound avoids inseparability. I did not check the downstream prime-counting constants.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The exclusions are algebraic and give no quantitative distance from degeneracy.
