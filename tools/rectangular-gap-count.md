---
name: Quantizing gap masses by varying periods independently
does: Recover an integer number of bands per cell from smooth finite-volume count asymptotics.
use_when: Finite spectra approximate a limiting measure more accurately than one atom on rectangular boxes.
kind: rigidity
field: Periodic ferromagnets
status: proved
checked: CHECKED by Codex by mixed differences and the smooth cutoff argument
source: https://doi.org/10.5281/zenodo.25649197 pp. 2–4, Lemma 2.1 and §§2.2–2.3
found: 2026-12-26
---

## Statement

PROVED. Let \(b,d\ge1\) be integers. For each \(\mathbf N\in\{l,l+1\}^d\), let \(\mu_{\mathbf N}\) count points on a circle with multiplicity, normalized by \(b\prod N_i\) to a probability. Suppose for every smooth f and all these choices
\[
 \int f\,d(\mu_{\mathbf N}-\mu)=o(l^{-d}).
\]
Then compact subarcs outside the support of \(\mu\) eventually contain no points. For every arc I with endpoints off the support, \(b\mu(I)\in\mathbb Z\). The support has at most b connected components.

In the paper b spins occupy a periodic cell. For ferromagnetic Ising bonds, finite range r gives exact agreement of Fourier modes k up to \(4r|k|\le\min N_i\) with the bulk zero law. The long-range version truncates at one quarter of the minimum side and assumes the maximum omitted coupling sum per site \(T(L)=o(L^{-d})\).

## Why it works

CHECKED. A smooth nonnegative bump equal to one on a compact piece of a gap costs less than one point. Smooth the indicator of I only there. The exact count is \(b\mu(I)\prod N_i+o(1)\). Alternately sum the \(2^d\) counts with sign \((-1)^{\#\{i:N_i=l\}}\). The volume factor becomes one and the left side remains integral. More than b components would permit b+1 disjoint positive-mass arcs separated by gaps.

PROVED input mechanism. Logarithmic activity coefficients vanish on disconnected supports. Share each degree-k contribution among its sites and lift connected sets of diameter at most \(r|k|\). For longer bonds, differentiating the logarithm in a coupling inside the zero-free polydisk costs two inverse boundary distances. Extracting the kth coefficient costs one further factor |k| in the zero moment. Thus the truncation error is \(O(|k|^3T(\lfloor l/(4|k|)\rfloor))\) for \(1\le|k|\le l/4\), summable after scaling against smooth Fourier tails.

## Limits

A common side difference leaves a factor \(d!\). An error merely of order one point permits outliers. The zero-free input is CITED. I did not audit the later velocity and edge-exponent arguments.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no present use. First require an integer count per cell with errors smaller than one count. A weighted infinite-rank transfer spectrum fails this test. A gap in a field-zero law alone does not bound transfer energies.
