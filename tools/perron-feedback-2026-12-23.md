---
name: Self-consistent Perron weights on an open simplex
does: Turn a uniform spectral bound on a weight-dependent matrix into a weighted norm bound at one choice of the weights.
use_when: The matrix changes with the diagonal scaling and may be reducible or undefined at the boundary.
kind: bound
field: Electrical networks
status: proved
checked: CHECKED by hand via a compact inner simplex and a substochastic kernel.
source: https://arxiv.org/pdf/2612.36280v1#page=6 PDF pp. 6–10, §§3–4, fixed point theorem and Perron to ℓp lemma
found: 2026-12-28
---

## Statement

**PROVED.** Let $m\ge1$, $\Delta^\circ=\{q>0:\sum q_i=1\}$. Suppose $A(q)$ is continuous there, real symmetric, entrywise nonnegative and $\sup_q\|A(q)\|_{2\to2}\le\Lambda$ with $\Lambda\ge1$. For every $\epsilon>0$ some $q\in\Delta^\circ$ satisfies $A(q)v\le(\Lambda+\epsilon)v$ for $v_i=\sqrt{q_i}$. With $V=\operatorname{diag}(v)$ and $\theta=1-2/p$,
$$\|V^{-\theta}A(q)V^\theta\|_{p\to p}\le\Lambda+\epsilon\qquad(1\le p\le\infty).$$
For a network with capacities $u_i>0$, choose resistances $q_i^\theta/u_i^2$ *inside* the matrix map for the desired $p$.

## Why it works

**CHECKED.** Set $B=A+(\epsilon/m)\mathbf1\mathbf1^\top$, $L=\Lambda+\epsilon$. The unit positive Perron vector $w$ is continuous by simplicity and $Lw_i\ge(\epsilon/m)\sum_j w_j\ge\epsilon/m$. Its coordinate squares therefore map the closed simplex truncated at $(\epsilon/(mL))^2$ into itself. Brouwer (CITED) gives the fixed point. For $P=V^{-1}AV/L$ the row sums are at most one and $\sum_i v_i^2P_{ij}\le v_j^2$ by symmetry. Jensen with the missing mass at zero contracts $\ell^p(v^2)$, which after conjugation gives the claim.

## Limits

No uniform lower coordinate bound as $\epsilon\downarrow0$. The graph application uses a separate CITED localization estimate. I did not check that estimate. The fixed point supplies no spectral gain beyond the input.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Open as a diagnostic for a blocked transfer comparison. Build a nonnegative symmetric matrix of block response bounds after retaining the SU(2) character cancellations. First test its constant vector. For a translation-invariant nonnegative convolution, the row sum is already the Perron root, so no weighting can repair a sum ≥1. A variable map would need a uniform norm bound below one with no growth in the cutoff. A group-blind bound fails the U(1) test.
- Single-tree oblivious routing (paper §1). A natural follow-up is whether one can round the self-consistent electrical network to a single tree without losing another logarithm. Untested.
