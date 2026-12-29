---
name: Fourier smoothing by deferred isolated pairs
does: Upgrade a conditional central limit theorem to a lattice local limit using adaptively exposed unit jumps.
use_when: A dependent integer sum contains many shieldable local switches in a typical environment.
kind: local-to-global
field: Probability in random environments
status: proved
checked: CHECKED the conditional product estimate and the rescaled Fourier domination by hand.
source: https://doi.org/10.5281/zenodo.25651779 pp. 5, 8–9, §6
found: 2026-12-26
---

## Statement

PROVED in the parity-conditioned Ising model. CHECKED abstraction. Fix the environment. For an integer \(X_V\), perform \(M\ge cV\) tests with indicators \(H_i\) having conditional success probabilities at least \(\delta>0\) given the previous tests. After a further revelation including test outcomes, assume \(X_V\) is a known shift plus \(\sum H_i\) independent Bernoulli variables of common parameter \(0<p<1\). Then
\[
 |\mathbb E e^{itX_V}|\le \exp[-2c\delta p(1-p)V\sin^2(t/2)] .
\]
If \((X_V-m_V)/\sqrt V\Rightarrow N(0,v)\), \(v>0\), then uniformly in integers \(k\), \(\sqrt V\,P(X_V=k)\) differs by \(o(1)\) from the \(N(0,v)\) density at \((k-m_V)/\sqrt V\).

## Why it works

CHECKED. With \(\rho=|1-p+pe^{it}|\), condition first on the revelation, then iterate backwards to get \(E\rho^{\sum H_i}\le(1-\delta(1-\rho))^M\). Use \(1-\rho\ge2p(1-p)\sin^2(t/2)\). Fourier inversion at \(t=u/\sqrt V\) has an integrable Gaussian majorant on \(|u|\le\pi\sqrt V\), uniform in \(k\).

PROVED application. Given odd edges of a double Ising current, even residual edges have random-cluster weight \(2^{\#\mathrm{components}}\) and open odds \(\cosh(2J)-1\) before component weighting. Separate matching edges, test closure of the ten neighboring bonds in three dimensions, then sample isolated pairs at odds \((\cosh(2J)-1)/2\).

## Limits

The local jump must have span one, and revealing other edges must preserve independence of successes' final coins. The lower bound on availability can be environment-dependent only if the resulting estimate remains uniform along that environment's tail. The source's ergodic and central limit arguments were not independently checked.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use seen. A local toggle cannot change a conserved winding number if all modifications are contractible. Check this before trying to smooth a winding distribution.
