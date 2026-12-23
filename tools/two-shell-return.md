---
name: Two-shell return from a limiting decay rate
does: Transfer a known limiting exponential rate to lattice distances beyond compact-scale convergence.
use_when: Patch oscillations can be iterated but a weak tail could survive local convergence.
kind: multiscale
field: Statistical mechanics
status: conditional
checked: none
source: [Goel's massive Ising preprint](https://doi.org/10.5281/zenodo.25438018) [The two shells](https://github.com/david44hello/paper_3d-ising-massive-continuum-limit/blob/de5346b6d852a691efe39d15ae8434f05f2be5a4/paper/3d_ising_massive_continuum_limit_v1.tex#L3866-L3955) [2026-12-20 L522](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L522)
found: 2026-12-20
---

## Statement

At mesh $a$ on an Ising lattice let $R=R(a)$ in lattice steps, set $D(F,Q)=E[F\mid\sigma_Q=+]-E[F\mid\sigma_Q=-]$ for a finite pin set $Q$ and increasing $F$, and define $\xi_{\exp}^{-1}=\liminf_{n\to\infty}-n^{-1}\log E(\sigma_0\sigma_{ne_1})$ for positive two-point functions. Write $Q_a(z)$ for translates of a fixed pin patch at this mesh. Suppose for fixed $0<\rho<1/4$ and each large fixed $s$, uniformly at sufficiently small mesh, $D(F,Q_a)\le C_\rho s^6e^{-m_*s}\max_zD(F,Q_a(z))$ at every center with support beyond $2sR$, where centers move by at most $(1+2\rho)sR$. If $F=\sigma_{ne_1}$ has initial oscillation at least twice its two-point function and all oscillations at most two, then $\liminf R/\xi_{\exp}\ge m_*/(1+2\rho)$ for $m_*>0$.

## Why it works

The source gets two factors $O(s^3)$ from successive patch reveals on shells of radii $sR,(1+\rho)sR$. The first uses decaying pin oscillation, the second bounded conditional odds. Choose $s$ so the factor is at most $e^{-\nu(1+2\rho)s}$ for $\nu(1+2\rho)<m_*$. Iterate to within $2sR$ of the test, then let $n$ grow at fixed mesh.

## Limits

Requires uniformity over translated centers at the chosen scale. Letting $\rho$ decrease requires the estimate for every such $\rho$.

## Tried on

- Yang–Mills mass gap (2026-12-20): Open. Neither the positive limiting rate nor the order structure for extremal pins and the required separated odds is supplied for Wilson observables.
