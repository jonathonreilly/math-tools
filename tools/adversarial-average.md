---
name: Replacing a uniform operator bound by measure tests
does: Approximate a finite tuple by contractions when each prescribed distribution admits a good operator in mean.
use_when: A single operator norm is inaccessible but the construction can adapt to a measure on the unit ball.
kind: comparison
field: Banach spaces
status: proved
checked: Codex checked the isometry, separation and pushforward of total variation by hand
source: https://hexagonmath.org/2612.05699v1 §2 Lemma 2.1, pp. 2–3
found: 2026-12-22
---

## Statement

PROVED for BV, CHECKED abstract form. Let \(E\) be a real or complex Banach space whose closed unit ball \(K\) has a compact Hausdorff topology. Let \(\mathcal S\) be a linear subspace of bounded operators \(E\to E\) taking \(K\) continuously to normed \(E\). Fix \(f_1,\ldots,f_m\in K\). Suppose for every finite positive regular Borel measure \(\mu\) on \(K\) and \(\delta>0\) some \(T\in\overline{\mathcal S}^{\|\cdot\|}\) satisfies
\[
 \max_i\|Tf_i-f_i\|<\delta,\qquad
 \int_K\|Tu\|d\mu(u)\le\mu(K)+\delta .
\]
Then for every \(\epsilon>0\) some \(S\in\mathcal S,\ \|S\|\le1\) has \(\max_i\|Sf_i-f_i\|<\epsilon\).

## Why it works

CHECKED. Otherwise separate the tuple from the closed convex set of images under contractions. Balancedness makes the separating functional \(\ell(S)=\sum_i x_i^*(Sf_i)\) have norm \(\alpha<\operatorname{Re}\sum_i x_i^*(f_i)\) on the operator subspace. Map \(S\) isometrically to \((u,\phi)\mapsto\phi(Su)\) in \(C(K\times B_{E^*})\), with weak-star dual ball. Joint continuity follows by splitting the change and using \(\|\phi\|\le1\). Extend and represent by a measure of variation \(\alpha\) by Hahn–Banach and Riesz. Project its **variation** onto \(K\). This one \(\mu\) dominates \(|\ell(T)|\) by \(\int\|Tu\|d\mu\) even in the closure. Letting \(\delta\downarrow0\) contradicts separation.

## Limits

Arbitrary measures, including singular mixtures, are required. Pointwise good choices for each input are insufficient. I did not check every compactness and measurability step for the BV application.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), open as a uniformization test for finite-rank boundary reconstructions. The weak unit ball of a Hilbert space works for finite-rank maps. A family of positive smoothing kernels may lack linearity and balancedness. Test closure under signed combinations first. This step cannot create a strict gap.
