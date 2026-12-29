---
name: "Amplify a sparse seed on two new distances per scale"
does: "A diffuse marking measure and two far-separated lengths per level convert one high-probability cluster into infinite percolation."
use_when: "Most distances are unavailable and a block has no meaningful density in its enclosing interval."
kind: multiscale
field: "Lacunary percolation"
status: proved
checked: "CHECKED by Codex. Recomputed the grid recursion, loss of marker mass and decay of the largest atom. Did not independently construct the arithmetic seed sequence."
source: "https://hexagonmath.org/2612.07431v1 §7, cubes and renormalization with sparse sets"
found: 2026-12-28
---

## Statement

**PROVED.** Independently give pairs of integers at distance \(d\) a Poisson number of edges of mean \(K_d\ge0\) with \(\sum_d K_d<\infty\). Fix \(A>0,\ 0<\theta\le1\). There exist an integer \(R_0\ge2\), \(0<\rho_0\le1/2,\ 0<q\le1/4\) depending only on these constants with the following property. Take a finite \(Y\subset\mathbb Z\), probability \(\mu\) on it with largest atom \(b\), and marks \(\chi(x)\in\{0,1\}\) determined by the internal edges, translated by the same rule on each copy. Choose positive integers \(D_j\), \(j\ge j_0\ge1\), with \(D_{j_0}\ge4\operatorname{diam}Y\) and \(D_{j+1}\ge4R_0 j^2D_j\). Require
1. With probability at least \(1-\rho_0\) one cluster induced on \(Y\) misses marked mass at most \(\theta^2/32\).
2. \(X_j=\sum_{x\in Y}\mu(x)\chi(x)\chi(x+D_j)\) has mean at least \(\theta^2\), with the second mark taken in the translated copy. The mean of \(h\) independent copies falls below half its expectation with probability at most \(q^h\) for all \(h\ge1\).
3. \(K_{D_{j_0+t}}\theta^2/(4b)\ge q^{-1}e^{-At}\) for every integer \(t\ge0\).

Then \(\Pr(0\leftrightarrow\infty)\ge\theta^2/16\).

## Why it works

**CHECKED.** Use \(R_n=R_0(n+1)^2,\ a=j_0+2n\). Place \(R_n^2\) copies of the current set at shifts \(iD_a+jD_{a+1}\), \(0\le i,j<R_n\), and average their measures. Diameter stays below the next unused distance divided by four. Level \(n\) has \(h_n=\prod_{l<n}R_l^2\) seed copies and largest atom \(b/h_n\). Allow missed mass \(\theta^2/32+\sum_{l<n}R_l^{-2}\le\theta^2/16\).

For two good neighbors, except on an overlap failure of probability \(\le q^{h_n}\), there are at least \(\theta^2 h_n/(4b)\) aligned pairs in the chosen clusters. Fresh edges join them except with probability at most \(\exp(-q^{-1}e^{-A(2n+1)}h_n)\). Choose \(R_0^2\ge2e^{2A}\). The sum is then bounded by \(z_n=q^{2^n}+\exp(-q^{-1}e^{-A}2^n)\). An \(R_n\times R_n\) grid survives any one vertex deletion, costing at most \(R_n^{-2}\) in mass. Hence
\[
 \pi_{n+1}\le R_n^4\pi_n^2+2R_n^2 z_n
\]
for failure probabilities. Choose \(2\cdot4^6R_0^4\rho_0\le1\) and then \(q\) small enough to make the second term at most \(\rho_0(R_0/R_{n+1})^6/2\) at every level. This is possible by double-exponential decay. Since \(R_{n+1}\le4R_n\), induction gives \(\pi_n\le\rho_0(R_0/R_n)^6\). With probability at least \(1/4\) a cluster has mass \(\theta^2/4\) or more, using the overlap bound once more. Average a start under the level measure and use stationarity. The implied size tends to infinity.

## Limits

**PROVED.** For lacunary generators a useful seed measure is the law of \(\sum_i D_i V_i\) with independent \(V_i\sim\mathrm{Binomial}(W-1,1/2)\). If \(D_i>(W-1)\sum_{l<i}D_l\), digits are unique and each one costs a factor at most \(C/\sqrt W\) in the largest atom. A single bit flip uses exactly an available distance. This alone does not supply the seed or its overlap concentration.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED, untested.** A geometric way to tolerate one failed block without assuming good chains are contiguous. The immediate test is whether two disjoint families of fresh connectors exist after conditioning on internal data. Ordinary local Wilson interactions do not connect separated translates directly.
- **Continuity of long-range percolation at criticality (2026-12-28), ARGUED.** This handles a sparse alternative if the seed persists at a slightly lower parameter. Test the overlap tail and largest atom together. A tiny intensity unsupported by sufficiently many aligned pairs stops the iteration.
