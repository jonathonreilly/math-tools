---
name: Extending one local inverse to a saturated quotient neighborhood
does: Promote an étale map injective on one orbit to a biholomorphism on saturated neighborhoods.
use_when: The target orbit is closed but a local inverse may live on just one of many sheets.
kind: local-to-global
field: Complex analytic geometry
status: proved
checked: CHECKED by hand, clopen sheet selection and closed orbit argument
source: https://arxiv.org/pdf/2612.35767v1 Theorem 5.15 and Lemma 5.14, pp. 21–24
found: 2026-12-26
---

## Statement

PROVED ([Theorem 5.15](https://arxiv.org/pdf/2612.35767v1#page=22)). Let a complex reductive group \(G\) act holomorphically on analytic spaces with analytic Hilbert quotients \(p_X:X\to X/G,\ p_Y:Y\to Y/G\) (invariant, locally Stein surjections with quotient functions the invariant functions). Let \(f:X\to Y\) be equivariant and étale. If \(Gf(x)\) is closed and \(f\) is injective on \(Gx\), then \(Gx\) is closed. There are open neighborhoods \(N,W\) of the respective quotient points with \(N\simeq W\) via the induced map and \(p_X^{-1}N\simeq p_Y^{-1}W\) via \(f\), including nonreduced structures.

## Why it works

Reduce the bijectivity test to underlying spaces since a bijective étale map is an isomorphism. Take a maximal compact \(K\) and a suitable representative of the target orbit. Compactness promotes injectivity on \(Kx\) to a neighborhood. On an orbit-convex neighborhood of \(Kf(x)\) with saturated \(G\)-sweep (Lemma 5.14), extend the \(K\)-equivariant inverse by holomorphic equivariance (CITED extension principle). Call the resulting section \(\sigma\) over \(Y_1=p_Y^{-1}W\).

CHECKED. In \(f^{-1}Y_1\) its image is open by étaleness and closed by the equalizer \(\sigma f=\mathrm{id}\). The invariant indicator descends, selecting \(N\). Any limit of \(Gx\) maps into the closed \(Gf(x)\subset Y_1\), hence lies on the selected closed sheet and in \(Gx\).

## Limits

Do not identify all of \(f^{-1}Y_1\) with the image of the section. I did not reconstruct the orbit-convex neighborhood theorem or verify the ensuing GAGA descent.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED possible gauge-chart diagnostic only. Kill if the proposed chart meets an orbit more than once or has a singular derivative. Even successful local inversion supplies no uniform spectral constant.
