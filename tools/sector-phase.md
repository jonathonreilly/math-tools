---
name: Separation of two slow modes in one character
does: Bounds the second eigenvalue in a character that already has a nearly stationary eigenfunction.
use_when: The Markov chain has a gap only on group-invariant functions and eigenfunctions may be unbounded.
kind: decay-and-gaps
field: Probability and lattice gauge theory
status: proved
checked: CHECKED by hand for the Markov lemma, no Lean replay
source: https://zenodo.org/records/25865778/files/neutral-gap.pdf#page=3 · K. Rémondière, Lemma 2
found: 2027-01-01
---

## Statement

**PROVED.** Consider a sequence of reversible Markov transition kernels $P$ on probability spaces $(X,\nu)$, with nonnegative spectrum. Each commutes with a measure-preserving action of a finite abelian group. On invariant mean-zero functions its $L^2$ norm is at most the same $0\le a<1$. Let $f,g$ be orthonormal eigenfunctions transforming by the same character and having eigenvalues $\lambda,\gamma$. If $\lambda\to1$ then $\limsup\gamma\le a$. The spaces, groups and eigenfunctions may vary.

## Why it works

**PROVED.** Put $\sigma=f/|f|$, zero at zeros. Since $|f|$ is invariant, $\lambda\le a+(1-a)(\nu|f|)^2$. Thus $d=\|\sigma-f\|_2\le\sqrt{2(1-\lambda)/(1-a)}$. Under a stationary transition let $\Delta=|1-\overline{\sigma(X_0)}\sigma(X_1)|$. Then $E\Delta^2\le2(1-\lambda+2d)$. The invariant function $\bar\sigma g$ has mean at most $d$ in modulus. Comparing its quadratic form with that of $g$, and using reversibility, costs at most $E[\Delta |g(X_0)|^2]$.

If $\gamma\ge b>a$, positivity gives $b^n|g|\le P^n|g|=\nu|g|+R_n$ with $\|R_n\|_2\le a^n$. Hence $\gamma\le a+d^2+2b^{-2n}E\Delta+4(a/b)^{2n}$. First let $\lambda$ tend to one at fixed $n$, then send $n$ to infinity. This order avoids an unproved fourth moment of $g$.

## Limits

**CHECKED.** Different characters can each have a near-stationary vector. A collapsing invariant gap destroys the estimate. Taking $n$ large at the outset can amplify the phase error exponentially.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **ARGUED · Open.** Apply to the ground-state transform at one physical time. Check two modes in the same electric character. A pair approaching zero energy defeats the required neutral gap. One charged mode alone does not.
