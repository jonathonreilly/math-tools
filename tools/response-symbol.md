---
name: Extracting a multiplication operator from a susceptibility
does: Recover a response operator’s essential spectrum by commuting a potential through the ground-state equation.
use_when: The linear response loses two derivatives and the reduced resolvent can be paired with a compact error.
kind: decay-and-gaps
field: Mathematical physics
status: proved
checked: CHECKED by Codex for the commutator expansion, Fourier compactness and the distinction between essential and discrete spectrum.
source: https://doi.org/10.5281/zenodo.25652402 Theorems 1 and 2, especially equation (2.1), and Theorem 4A
found: 2026-12-26
---

## Statement

**PROVED** in the periodic setting of Theorems 1–2. Let $N\ge1$, $2<p<3$. On the three-torus consider the fermionic Hamiltonian $\sum_j(-\Delta_j/2+v(x_j))+\lambda\sum_{i<j}w(x_i-x_j)$ with real mean-zero $v\in L^p$, real even $w\in L^p$, $\lambda\ge0$, simple isolated normalized ground state $\Psi\in H^2$ and strictly positive continuous one-body density $\rho$. For the density derivative $\chi$ in the potential, put $T=-\Delta/2$ on mean-zero functions and $P$ the mean-zero projection. On $L^2_0$,
\[
S=T^{1/2}(-\chi)T^{1/2}=P M_{2\rho} P + K,\quad K=K^*\ \text{compact},\qquad
\sigma_{\rm ess}(S)=[2\min\rho,2\max\rho].
\]
With injectivity this nonnegative operator has a strictly positive lower bound.

## Why it works

**CHECKED.** For smooth $f$ put $g=T^{-1/2}f$, $G=\sum_jg(x_j)$, $U=\sum_j(Tg)(x_j)$, $A=H-E$, $Q$ projection off $\Psi$. Then $QU\Psi=A QG\Psi+Bf$ with $Bf=Q\sum_j\nabla g(x_j)\cdot\nabla_j\Psi$. Expand $2\langle QU\Psi,A_\perp^{-1}QU\Psi\rangle$. The first term is $\int\rho|\nabla g|^2$ by the double commutator, and every other term contains $B$. The paper gets compact $B:L^2_0\to H^{-1}$ by duality from compact $H^1\to L^3_{x_j}L^2_{\rm rest}$ and Hölder with exponents $2,6,3$. The leading term is a Riesz-transform sandwich. Each commutator with a fixed Fourier mode is a shift whose weights tend to zero, and uniform approximation handles continuous $\rho$. Compression by one constant mode leaves essential spectrum unchanged.

## Limits

The reduced inverse needs a gap in the input Hamiltonian. A positive essential edge permits isolated small eigenvalues. CITED unique continuation and the source's mixed Sobolev analysis. I did not check the paper's broad nonlinear representability claims. On open space decay of density destroys the same unweighted lower bound.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open as an obstruction test. Separate a local multiplier from a compact response on a gauge-invariant observable space. Reject if compactness holds only at each cutoff, a soft sequence survives below the essential edge, or the inverse already presupposes the desired gap. The last issue defeats a direct import.
