---
name: Counting exceptional sheets with three geometric budgets
does: Bound the number of local branches that fail to be small contractions by ramification, area and a first derivative moment.
use_when: Both expanding and contracting sheets occur above the same small disks.
kind: counting
field: Complex dynamics
status: proved
checked: CHECKED the degree charge and radius scaling in the local proof.
source: https://arxiv.org/pdf/2612.37170v1 §4, Definition 4.4 and Prop. 4.5, pp. 13–15
found: 2026-12-28
---

## Statement

PROVED (budget form). For a compact Riemann surface with smooth probability area $\omega$, take a curve cycle in its square with finite projections of equal degree $D$. Use nested coordinate disks $D_i\Subset D_i'\Subset D_i''$, with outer overlap at most $N$, no first critical values on outer boundaries, and a radius-$r$ ball around every point of $D_i$ inside $D_i'$. Assume uniformly comparable source charts, and that graph branches of area at most $E$ on the outer disk map $D_i'$ into uniformly comparable target charts. This last condition follows in the paper from a small-area estimate on buffered disks.

Count over all centers with local degree and cycle multiplicity the sheets not graphs on $D_i''$ of area $\le E$ and derivative supremum $\le s$ on $D_i$, $s>0$. If $R$ is total first-projection ramification on normalizations and $J=\int\sqrt{\pi_1^*\omega\,\pi_2^*\omega}$ on the cycle, the count is at most
$$2NR+ND/E+C N J/(r^2s),$$
where $C$ depends on chart comparisons.

## Why it works

CHECKED. A connected normalized cover of the disk of degree $e>1$ has Euler characteristic at most one. CITED Riemann–Hurwitz gives ramification at least $e-1\ge e/2$. Each large graph spends $E$ of the second-projection area. On remaining graphs the submean estimate for the holomorphic derivative costs $Cr^{-2}$ times its first absolute moment, exactly the geometric mean volume on the graph. Each budget is counted at most $N$ times.

## Limits

In the paper $D=d^n$, $R=O(nD)$, $J=O(D\rho^n)$, $s=e^{-\gamma n}$ with $e^\gamma\rho<1$. The ramification term only becomes small after cell weighting. I did not verify the equilibrium regularity estimates.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen. The small-area chart input and holomorphic graph structure are absent in the Wilson kernel.
