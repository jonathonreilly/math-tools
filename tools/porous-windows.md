---
name: Overlapping windows of porous Fourier scales
does: Turn a surplus of good scales in two lists into uniform power decay for Fourier concentration.
use_when: Physical and frequency holes occur intermittently and the same frequency scale may serve several tests.
kind: multiscale
field: Harmonic analysis
status: proved
checked: Codex rederived the window count, weighted loss and endpoint obstruction by hand
source: https://hexagonmath.org/pdf/2612.08029v1 §§2–6, especially Propositions 4.1–4.2 and Lemma 5.1
found: 2026-12-26
---

## Statement

PROVED. In \(\mathbb R^d\), \(0<\nu<1/4\), let \(A,B\subset\{0,\ldots,N-1\}\), \(N\ge1\). At each diameter \(2^{-i-1}\), \(i\in A\), every ball contains an open ball of radius \(\nu\) times its diameter missing the measurable set \(X\). At each diameter \(2^j\), \(j\in B\), require the same for \(Y\) with center on **any prescribed diameter**. If \(|A|+|B|\ge(1+\eta)N,\ \eta>0\), then for \(f\in L^2\) with Fourier transform supported in \(Y\) (a.e., convention \(2\pi\)),
\[
\|1_X f\|_2\le C 2^{-\beta N}\|f\|_2
\]
for \(C,\beta>0\) depending only on \(d,\nu,\eta\). Global scale sets are essential to this statement.

## Why it works

CITED input (Badalucco–Franchi, reproduced as (2.1)). For frequency support in the unit neighborhood of a line-porous set at diameter \(R\ge4/\nu\), the norm on a ball of radius \(\lambda\rho\) is bounded by \(e^{C_0\rho R}\) times that on radius \(\rho\), plus \(e^{-c\rho R}\) times the global norm, if \(\rho R\ge H\), with fixed \(\lambda>1\).

PROVED. Use \(r=\nu/4,\ r_l=(1+\sqrt d)\lambda^{-l}\) until \(r_J\le r\). Match \(i\) to \(J\) later indices \(j_l\in B\), all gaps including the first at least \(m\). Then \(s_l=r_l2^{j_l-i}\) grow by at least \(2^m/\lambda\). Take \(m\) large enough to meet the input thresholds and make \(\sum_l e^{C_0\sum_{h<l}s_h-cs_l}\le\epsilon\). Localize on unit cells after scaling by \(t=2^{-i}\), using translates of a Schwartz bump of bandwidth \(1/2\) and modulus at least one on the unit cube. Squared translates sum with cell weights bounded by \(C_\phi^2\) times the point weight, by rapid decay and the distance triangle inequality.

Keep \(f\) fixed. With \(M(t)=\int |f|^2/(1+\operatorname{dist}(x,X)/t)\), and \(\theta_i\) the fraction of this integral in cells with a radius \(2rt\) hole inside their central radius \(t/4\) ball, the loss \(1-M(t/2)/M(t)\) for nonzero \(f\) is at least
\[
\frac{r}{1+2r}C_\phi^{-2}e^{-2C_0\sum s_l}(\sqrt{\theta_i}-C_\phi\epsilon)_+^2 .
\]
CHECKED. Halving \(t\) loses fraction \(s/(1+2s)\) at distance \(st\), hence the factor on the half holes. For full cells take \(\epsilon=1/(2C_\phi)\). Any \(Jm\) later hits within \(L\) suffice by greedy spacing. Partition into blocks of \(L+1\) and remove the last \(Jm\) hits of \(B\) per block. Intersection with \(A\) still has at least \(\eta N-Jm\lceil N/(L+1)\rceil\) hits. Choosing \(L\ge4Jm/\eta\) gives linear many for large \(N\). Multiply the losses, reusing hits freely. This derivation also works for the paper's length \(L\) blocks.

## Limits

The exponent can be doubly exponentially small in the window length. Counts of cells alone cannot replace \(\theta_i\). CHECKED the obstruction at zero surplus. Take \(A=[0,k),B=[k,N)\) on integers, balls of radii \(c_*2^{-k},c_*2^k\) with \(c_*\) sufficiently small. One of two opposite near-end holes misses each ball. Dilation preserves a positive concentration ratio. The cited analytic input and reported Lean project were not replayed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED Open as bookkeeping only. Test a fixed low-energy vector with changing weights on block holonomies. Kill this transfer if the weighted leakage can concentrate on commuting configurations or the vector must be cut anew each step. There is no established Fourier hole assumption on the Wilson measure.
- Fractal uncertainty for locally varying porous scales (2026-12-26) · ARGUED untested. First seek a uniform lower bound on the weighted fractions across enough common windows.
