---
name: A detour around zeros of a partition quotient
does: Forces linearly many distinct uncancelled zeros or poles between two intervals with incompatible asymptotics.
use_when: A logarithmic derivative is exponentially small on a real interval after bulk cancellation.
kind: bound
field: Complex analysis and lattice gauge theory
status: proved
checked: Codex · Checked the three-segment bound with an independent logarithmic average. Did not replay the Wilson estimates.
source: https://raw.githubusercontent.com/edwinboston1-svg/Clay-Complete-Yang-Mills-III/ecfd02bb316d5c9abec0ad3da2c6ea2a5952bf52b9373dbe080f7411e0563957/The%20mass%20gap%20of%20four-dimensional%20Yang-Mills%20theory%20from%20the%20Wilson%20lattice%20-%20Edwin%20Boston%20III%20-%202026-12-12.md §4.5, linearly_many_survivors_of_bounded_cold, see §§10.7 and 11.8 for scope
found: 2026-12-26
---

## Statement

**PROVED** in the partition-function setting. **CHECKED** abstraction. For integers $L\to\infty$ let $R_L$ be nonzero meromorphic near $|z-c|\le12a$, $c$ real, $a>0$, positive finite on $[c-a,c+a]$. Take fixed $0<\rho\le a$, $I=[c-\rho,c+\rho]$, $J=[p,q]\subset[c-a,c+a]$ of positive length disjoint from $I$. Form
\[
 Q(z)=\prod_d \frac{z-d}{24a},\qquad F=Q R_L'/R_L,
\]
using each distinct zero or pole inside $12a$ once. Suppose $|F|\le B_L$ on the $6a$ disk, $|F|\le B_L e^{-\gamma L}$ on $I$, $B_L\ge1$, $\log B_L=o(L)$, $\gamma>0$, and $\inf_J\log R_L-\sup_I\log R_L\ge\delta>0$ eventually. Then the number $k$ of factors exceeds $\kappa L$ eventually for some $\kappa>0$.

## Why it works

**CHECKED.** Logarithmic differentiation leaves simple poles even for high orders. **CITED** two constants on the $6a$ disk slit along $I$ gives $|F|\le B_L e^{-\gamma' L}$ throughout $3a$ by positive minimum slit harmonic measure there (extend it by one on the slit). For a uniform point $s$ on an interval of length $b$, the mean of $\log|s-r|$ is minimized at its midpoint as a function of $r$, giving $\log(b/2)-1$. Sum over projected roots and choose two real endpoints in $I,J$ and one height in $[a,2a]$. On the up, across and down path those projections give $|Q|\ge\mu^k$, $\mu=\min(2\rho,q-p,a)/(48ea)$. Integrating the real part of $R_L'/R_L$ costs at most $6a B_L e^{-\gamma'L}\mu^{-k}$. Compare with $\delta$. This avoids the source's recursive interval selection.

## Limits

Free choice of the second endpoint matters. At one fixed point, distance only $L^{-4}$ can cost $O(k\log L)$ in the exponent. A polynomial count with multiplicities from Jensen does not give the required sparsity. For $R_L=Z_h^2/Z_f$ retain only orders with $2m_h\ne m_f$.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** Use the half-time/full-time quotient near a suspected last coupling with small defect. First try to bound the rank of contour moments of its log derivative. A Vandermonde factorization gives rank $k$ for the full Hankel matrix (nonzero signed residues). A linear lower bound kills the sublinear-count route. Even excluding a finite last coupling gives no bound on the physical size at the chosen cutoffs.
