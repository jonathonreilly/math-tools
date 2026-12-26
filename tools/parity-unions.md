---
name: Signed columns for union obstructions
does: Convert failure of a union representation into a large Fourier power sum and then a cheap containment cover.
use_when: Good samples are common under a product measure but the good family need not be increasing.
kind: local-to-global
field: Discrete probability
status: proved
checked: Author of this entry checked the row factorization, both geometric sums and the density boundary by hand.
source: §3 exceptional sets https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Talagrands-discrete-convexity-conjecture-September-23-2026/build/source/sections/02_weights.tex#L10-L208 | §4 density restoration https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Talagrands-discrete-convexity-conjecture-September-23-2026/build/source/sections/03_density.tex#L9-L84
found: 2026-12-22
---

## Statement

**PROVED.** On subsets of \([N]\), \(N\ge1\), write \(\mu_q\) for independent Bernoulli inclusion with \(0<q<1\). Let \(E_j(F)\) consist of sets contained in no union of \(j\) members of \(F\), repetitions allowed. A cover at \(p\) is a collection of generators of total cost \(\sum p^{|I|}\le1/2\) with one generator inside every target set.

If \(\mu_q(F)\ge1/2\), then \(E_{32}(F)\) has a cover at \(q/2^{70}\). If \(0<p<1\) and \(\mu_p(D)\ge1-2^{-75}\), then \(E_{2^{75}}(D)\) has a cover at \(p\).

## Why it works

**PROVED.** For \(f=1_F\), put \(b_U=(1-q)^{|U|}\sum_{z\in\{0,1\}^U}(-1)^{|z|}\mathbb E[f(z,Y)]\), using product bits \(Y\) off \(U\) and Hamming weight for \(z\). Put \(w_U=b_U^2\). Biased Parseval gives \(\sum q^{|U|}w_U\le1\). In each column of \(S\in E_{32}\) subtract \((1-q)^{32}(-1)^{|y|}\) from the independent 32-bit mass. This kills the zero column, so the signed integral of the product of 32 row indicators vanishes.

**CHECKED.** Choosing the negative term exactly on \(U\) contributes \((-1)^{|U|}b_U^{32}\) by row factorization. The empty term forces \(\sum_{\emptyset\ne U\subseteq S}w_U^{16}\ge2^{-32}\). Enter all nonempty \(U\) with \(w_U\ge2^{-64|U|}\) at cost at most \(1/64\). Bin the rest of positive weight by size \(r\) and \(2^{-h-1}<w_U\le2^{-h}\), hence \(h\ge64r\). Each bin meets the [pair sampling](pair-unions.md) hypothesis at \(q/2^{70}\). All its covers together cost at most \(6/(2^{64}-1)\). An uncovered set contributes at most \(\sum_{r\ge1,h\ge64r}2^{-4h}=16/[15(2^{256}-1)]\), too little.

**PROVED.** For \(L=2^{70}\), independently per site assign it to one of \(L\) rows with probability \(p\) each, otherwise to none, when \(Lp<1\). Their union has density \(Lp\) and all rows are good with probability at least \(31/32\). Use the first conclusion for unions of \(L\) good rows. For \(Lp\ge1\) choose one mandatory uniform row per site and include each other row independently with probability \((Lp-1)/(L-1)\). This gives full union even at equality and the same marginals.

## Limits

**ARGUED.** The signed mass need not be positive. The obstruction must vanish pointwise. No general correlated-bit extension follows. The paper credits Li and Park for precursors of the signed kernel. The gain comes from matching the high power to the pair cover.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — No direct use seen. A union of supports need not preserve a gauge constraint. Test two overlapping closed mod-two sheets where their union has boundary.
- ARGUED · Talagrand’s Gaussian convexity problem — try replacing unions by sums of balanced sets. The missing ingredient is a summable continuous substitute for the containment cover. Open as a transfer.
