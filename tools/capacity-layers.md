---
name: Grouping by the capacity of the remainder
does: Decompose an arbitrary packet array into logarithmically many parts whose capacity costs are paid by one positive tube integral.
use_when: Selecting dense bundles is easy but the union may be denser and the smallest coefficient may be arbitrarily small.
kind: bound
field: Fourier restriction and incidence geometry
status: proved
checked: Codex derived the constants, the stopping cost and the one-entry case.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Diagonal-Fourier-extension-for-positively-curved-surfaces-in-three-dimensions-September-24-2026/Diagonal-Fourier-extension-for-positively-curved-surfaces-in-three-dimensions-September-24-2026.pdf) §4, decomposition by capacity [TeX lines 123–248](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Diagonal-Fourier-extension-for-positively-curved-surfaces-in-three-dimensions-September-24-2026/build/sections/03-density.tex#L123-L248)
found: 2026-12-22
---

## Statement

PROVED. Index a nonzero finite complex array $d$ by pairs of planar vectors $(U_i,z_i)$, allowing repetitions. Let $n$ count nonzero entries, $\delta>0,\ 0<\kappa<1/10$. For coordinate restrictions $q$ set
$$
 m(q)=\delta^2\sum_i|q_i|^2,\qquad
 K(q)=\sup_{E,u,v}\frac{\delta^2\sum_{U_i\in u+E,\ z_i\in v+E}|q_i|^2}{L^{1+\kappa}b^{1-\kappa}},
$$
with ellipses of radii $L\ge b\ge\delta$. Let $H_q(X,t)=\sum_i|q_i|^2 1_{\{0\le t\le1,\ |X-z_i-tU_i|\le\delta\}}$. There is a partition of the support into $J\le 2+\lfloor3\log_2 n\rfloor$ restrictions satisfying
$$
 \sum_{k=1}^J m(d_k)\sqrt{K(d_k)}
 \le (7/\pi)\int_{\mathbb R^3}H_d^{3/2}.
$$
CHECKED constants in the manuscript argument.

## Why it works

CHECKED. Write $D=\max_i|d_i|^2$, $A=D/n^2$. A singleton test and the minimum area give $D\le K(d)\le nD$. While the remainder has capacity above $A$, extract all its coordinates in a test of density $\rho$ at least half the current supremum. The extracted bundle $q$ is supported at time $t$ in $v+tu+3E$ in physical space. Its tube function has integral $\pi m(q)$ and support volume at most $9\pi Lb$. Hölder gives $\int H_q^{3/2}\ge(\pi/3)m(q)\sqrt{\rho}$.

Group removals by the dyadic interval $[\lambda,2\lambda)$ of the capacity **just before** removal, starting at $A$. A whole group sits inside its first remainder, so its capacity is below $2\lambda$, while each bundle density was at least $\lambda/2$. Its cost is at most twice the sum of the bundle costs measured with $\rho$. Positivity gives $\sum_q H_q^{3/2}\le H_d^{3/2}$. The terminal remainder costs at most $\delta^2 nD\sqrt A=\delta^2D^{3/2}$, covered by one largest original entry at factor $1/\pi$. The scale ratio is $n^3$, including $n=1$ where only the remainder is used.

## Limits

No separation of the velocities is needed here. A further bound on the tube integral by the input norm requires geometry, supplied in the paper by a CITED Kakeya maximal estimate. Recombining $J$ terms by the cubic triangle inequality loses up to $J^2$. I did not certify that maximal theorem.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. Try this grouping on nonnegative return densities with an independently controlled integral. Stop if recombination needs a logarithm of the number of lattice states or if the observable is signed.
- Higher-dimensional Kakeya and restriction — ARGUED, untested. Test the same extraction with a cross-section volume bound and the conjugate critical power.
