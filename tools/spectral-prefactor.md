---
name: Removing observable-dependent prefactors by spectral support
does: Turns a common asymptotic decay rate on a total set into a norm bound with constant one.
use_when: Each fixed insertion has a controlled rate but its prefactor deteriorates without bound as the resolution increases.
kind: decay-and-gaps
field: Constructive quantum field theory
status: proved
checked: Codex checked the spectral proof by hand. No Lean rebuild.
source: https://github.com/marikgoldstein/qed3-mass-gap/tree/9157b41/polyakov, Goldstein and Guevara, Corollary 3.5 and Proposition 3.6, pp. 23–24.
found: 2026-12-28
---

## Statement

Let $H\ge0$ be self-adjoint, $\Omega$ a unit vector with $H\Omega=0$, $P$ the orthogonal projection onto its span. Suppose a total set of vectors $v$ in $\Omega^\perp$ satisfies
$\langle v,e^{-jH}v\rangle\le C_v e^{-mj}$ for an unbounded sequence of positive integers $j$ for each $v$, with finite $C_v$ and common $m>0$. Then the vacuum is simple and $\|e^{-tH}-P\|\le e^{-mt}$ for every real $t\ge0$.

## Why it works

For $0\le r<m$ the spectral weight in $[0,r]$ is at most $C_v e^{-j(m-r)}$ by positivity. Thus the whole total set lies in the closed spectral subspace for $[m,\infty)$. Apply spectral calculus.

## Limits

The bound must reach arbitrarily late times for each vector in the same theory. A family of finite tori with maximum times and divergent prefactors does not do this automatically. The paper first takes limits for fixed tests.

## Tried on

- Continuum flux (2026-12-28). Worked in reverse in astra63-polyakov.md §4.3. Uniform reflected norms of the normalized tests make persistent correlations incompatible with a gap. Open for an unobservable dual field.

The file astra63-polyakov.md is at https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-polyakov.md
