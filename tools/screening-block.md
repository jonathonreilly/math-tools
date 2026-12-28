---
name: A soft block constraint at the screening length
does: Balances the quadratic cost of the coarse field against a dilute local potential in one blocking step.
use_when: A Coulomb field has small positive potential curvature and all much larger corrections are controlled in gradients.
kind: multiscale
field: Constructive quantum field theory
status: proved
checked: Codex derived the quadratic statement below and checked the normalization against pp. 77–82. The nonlinear error bounds of Section E10 and Lean were not checked.
source: https://github.com/marikgoldstein/qed3-mass-gap/tree/9157b41/polyakov, Goldstein and Guevara, (10.1)–(10.3), (10.4), Lemma 10.2 and the mass argument following (10.17).
found: 2026-12-28
---

## Statement

Partition a finite connected three-dimensional lattice torus into blocks of $b^3$ sites. Let $\iota$ repeat block values on sites, $\Pi=b^{-3}\iota\iota^T$, $L=\nabla^T M^{-1}\nabla$ with $M$ symmetric positive definite on links, $A=L+b^{-2}\Pi$. For $\lambda,\zeta>0$ write $w=\zeta b^2/\lambda$. For a real block field $\psi$ the minimum over real site fields $\phi$ of
\[
 J=\lambda\langle\phi,L\phi\rangle+
       \lambda b^{-2}\|\Pi\phi-\iota\psi\|^2
\]
is attained uniquely at $H\psi=b^{-2}A^{-1}\iota\psi$ and equals
$\lambda b\langle\psi,(I-b^{-5}\iota^TA^{-1}\iota)\psi\rangle$. For every $\phi$,
\[
 J+\zeta\|\phi\|^2\ge \lambda b\,\frac w{1+w}\|\psi\|^2.
\]
If the allowed sides are powers of five and $b$ is the largest with $w\le w_0$ ($\zeta/\lambda\le w_0$ and the torus admits the subdivision), then $w>w_0/25$.

## Why it works

The only zero modes of $L$ are constants, seen by $\Pi$. Complete the square with $A$. For the lower bound keep the potential on $\Pi\phi$ and complete its square against the block constraint. The mass survives in block units while $w$ can be kept small for estimating the integrated Coulomb interaction.

## Limits

This is the quadratic part of the step. A periodic potential needs lower control in a well and separate estimates for walls. Neutral corrections alone give no positive $\zeta$. The paper also pays a logarithm of scale with (G4).

## Tried on

- Four-dimensional magnetic lines (2026-12-28). Failed for contractible currents on a flat holonomy. Only winding terms can supply the needed potential and their second moment bounds its size in astra63-polyakov.md (31).
- The microscopic SU(2) trace-sign current (2026-12-28). Failed even with asymptotically independent Poisson counts. For the orientations in astra63-polyakov.md §§9.4–9.6 the normalized quadratic response is the squared curl, uniformly down to the first nonzero momentum, from the cited Wilson estimates. There is no positive constant-mode term.

The file astra63-polyakov.md is at https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-polyakov.md
