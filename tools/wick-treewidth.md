---
name: Bounding diagram treewidth by perturbation centers
does: Turn a weak-signal expansion into a graph indistinguishability bound independent of the lengths of contracted walks.
use_when: Gaussian covariances are spectral functions of a common type of adjacency matrix and vertices of the expansion are local.
kind: comparison
field: Stochastic processes on graphs
status: proved
checked: CHECKED by Codex on the spring inequality, bag construction and fourth-order clique difference. High-order likelihood regularity not independently verified.
source: https://hexagonmath.org/2612.07499v1 — Weak nonlinearity section, fixed-window hierarchy theorem and tree decomposition appendix · [TeX 05](../work/05.txt) lines 258, 536
found: 2026-12-27
---

## Statement

PROVED. Take two fixed finite simple \(d\)-regular graphs of the same order. For each graph let \(K=\alpha I+\kappa(dI-A)\) with adjacency \(A\), \(\alpha,\kappa,T>0\), and run \(dX=-(KX+gX^{\odot3})dt+\sqrt{2T}\,dW\) from the stationary Gibbs law with independent Brownian coordinates. Observe only \(\sum_i X_i(t)\) on a fixed \([0,\tau]\), \(\tau>0\). If the two graphs have equal homomorphism counts from every simple graph of treewidth at most integer \(w\ge2\), the squared Hellinger distance of these path laws is \(O(g^{2w+4})\) as \(g\downarrow0\).

## Why it works

At harmonic reference \(g=0\) the sum process and its orthogonal complement are independent. The likelihood including the starting density has a quartic term at order one and a sextic at order two. The quartic drift integrand obeys \(\sum X_i^3(KX)_i\ge\alpha\sum X_i^4\) since each edge adds \(\kappa(X_i^3-X_j^3)(X_i-X_j)\ge0\). This controls stopped likelihoods without assuming exponential sixth moments.

At order \(j\) use at most \(j\) site labels. Absorb \(KX\) into its contracted covariance before counting labels. Interpolate each kernel by one polynomial in adjacency on the union of both spectra plus an all-ones term. Identity factors merge labels, all-ones factors keep isolated vertices, and each adjacency power inserts a fresh walk. CHECKED. Put all remaining labels in one bag. Attach successive triples along each path keeping one endpoint fixed and starting at the other. The width is at most \(\max(j-1,2)\) even for closed walks. Hence equality through \(w+1\). The paper proves right Taylor regularity of the square-root density in \(L^2\), giving the squared exponent.

## Limits

These are homomorphisms with collisions. A triangle precludes dropping the width-two floor. The two order-16 examples first differ on four-cliques, with eight versus zero unlabeled cliques giving \(8\cdot24\) ordered maps. No uniform growing-volume remainder follows.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED, untested as a cancellation test. Compare diagram counts before and after doubling. A contracted path winding around a torus already distinguishes covers at width two. Without a separate uniform winding estimate this route fails.
