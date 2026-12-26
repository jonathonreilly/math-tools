---
name: Stationary dyadic chord deviation
does: Control the sum of squared maximal deviations from each block’s own slope without a mixing rate.
use_when: Average growth can drift slowly but only the straightness of finite segments matters.
kind: multiscale
field: Ergodic theory
status: proved
checked: Author of this entry checked the midpoint normalization, square sum and the random constant example by hand.
source: §2 chord lemma https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-finite-entropy-system-without-a-smooth-positive-volume-model-September-25-2026/build/sections/02-stationary.tex#L10-L97
found: 2026-12-22
---

## Statement

**PROVED.** Let \((Y_t)_{t\in\mathbb Z}\) be stationary real with \(\mathbb E Y_0^2<\infty\), \(S_u=\sum_{t=0}^{u-1}Y_t\). Set \(A_h=2^{-h}S_{2^h}\), \(Z_h=2^{-h}\max_{0\le u\le2^h}|S_u-uA_h|\) over integers. For \(v_l=\mathbb E A_{l-1}^2-\mathbb E A_l^2\) one has
\[
 v_l\ge0,\quad \sum_{l\ge1}v_l\le\mathbb E Y_0^2,\quad
 \|Z_h\|_2\le\tfrac12\sum_{a=0}^{h-1}2^{-a/2}\sqrt{v_{h-a}}.
\]
In particular \(\sum_{h\ge1}\mathbb E Z_h^2\le[2(1-2^{-1/2})]^{-2}\mathbb E Y_0^2\). A different deterministic starting time may be used for each length.

## Why it works

**CHECKED.** Left and right half averages \(U,V\) have equal second moments. For \(W=(U+V)/2\), \(\mathbb E(U-W)^2=\mathbb EU^2-\mathbb EW^2\), even with perfectly dependent halves. Insert midpoints into the interpolating polygon of \(S\). At depth \(a\) each displacement divided by total length is \(2^{-a-1}|U-W|\). Taking a maximum over \(2^a\) intervals costs at most \(2^{a/2}\) in \(L^2\). Triangle inequality in time supremum, then in probability, yields the convolution. The squared constant is the square of its kernel's \(\ell^1\) norm.

## Limits

**CHECKED.** For \(Y_t=Y_0\) at every time with \(Y_0\) random, every deviation is zero although the random slope need not equal its ensemble mean. The theorem says nothing about the absolute slope or exponential tails. Selecting the worst starting time after seeing the path changes the problem.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — Open as a diagnostic. Apply to stationary slab observables on a periodically extended torus with uniform second moments. A long list of dyadic lengths contains one with small internal curvature in mean square. First test a constant flux component, invisible at all lengths. A separate estimate must control that component and choose a physical side before the cutoff.
