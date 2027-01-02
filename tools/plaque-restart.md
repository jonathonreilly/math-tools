---
name: Multiple mixing by restarting on whole conditional measures
does: Turn one-observable equidistribution and a recursive partition into a product estimate without differentiating a long iterate.
use_when: A transported law splits exactly over small pieces except for a controlled remainder.
kind: decay-and-gaps
field: Dynamical systems
status: proved
checked: CHECKED the abstract induction including the discarded mass cost.
source: https://arxiv.org/pdf/2612.36292v1#page=39 PDF pp. 39–44, §7, decomposition lemma and higher-order equidistribution theorem, §8
found: 2026-12-28
---

## Statement

**PROVED, quantitative induction extracted.** Let $T$ preserve a probability $\mu$ on a metric space. For each positive time list $n_1<\cdots<n_k$ specify good starting probabilities $\nu$. Use tests with supremum and Lipschitz constant at most one. Require for every such list and law that $\eta=(T^{n_1})_*\nu$ has one-test error $\le a(q)$ against $\mu$, $q=\min(n_1,n_2-n_1,\ldots)$. For $k>1$ require
$$\eta=\sum_j w_j\nu_j+\rho,$$
with nonnegative weights, positive remainder of mass $\le e_k(q)$, and each $\nu_j$ good for $(n_i-n_1)_{i>1}$ and supported on a set of diameter $\le d(q)$. Take all envelopes nonincreasing. Then
$$\left|\nu\left(\prod_i \varphi_i\circ T^{n_i}\right)-\prod_i\mu(\varphi_i)\right|
\le k a(q)+(k-1)d(q)+2\sum_{j=2}^k e_j(q).$$

## Why it works

**CHECKED.** Replace just the first observable on each piece by its piece mean for a cost at most the diameter. Apply induction to the tail, whose smallest gap is at least $q$. Recombine the means, charging at most twice the discarded mass, then use one-test equidistribution. The paper gets whole pieces by pulling the next plaque back inside the previous box. A boundary strip is discarded before disintegration. Using a square-root exceptional threshold at each step explains the exponent loss $2^{1-k}$ in that part of the estimate.

## Limits

Small diameter without the correct conditional law does not justify restarting. No uniformity in order follows. I did not verify the quantitative Pesin charts or the holonomy Jacobians.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Could propagate an existing estimate to finitely many separated observables. It requires one-step equidistribution first. Testing a single slow mode already blocks its use as a source of the gap. A fixed-order estimate also cannot sum transfer multiplicities.
