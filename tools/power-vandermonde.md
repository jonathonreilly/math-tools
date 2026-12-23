---
name: Power-averaged relative discriminant bound
does: Bounds relative discriminant by height with a tunable archimedean loss for power-stable generators.
use_when: A fixed additive cost per conjugate pair swamps a desired small-height estimate.
kind: bound
field: Diophantine geometry
status: proved
checked: Codex checked determinant exponents, finite-place scaling, product-formula normalization and a collapsing power.
source: https://arxiv.org/pdf/2612.33963 §5 Lemmas 5.1–5.2 and Theorem 5.3 pp. 12–14, §6 Lemma 6.1
found: 2026-12-22
---

## Statement

PROVED — For a number field \(K\), nonzero algebraic \(y\), \(L=K(y)\), \(b=[L:K]\), and integer \(T\ge2\), suppose \(K(y^j)=L\) for \(1\le j<T\). With \(\mathfrak d\) the relative discriminant ideal and \(h\) absolute logarithmic Weil height,
\[
\frac{\log N_{K/\mathbb Q}\mathfrak d_{L/K}}{[L:\mathbb Q]}
\le (b-1)\left(\frac{\log T}{T-1}+2(T-1)h(y)\right).
\]
Here \(h\) is the sum of \(\log^+|y|_w\) weighted by local degree divided by global degree, with the usual absolute values extended from \(\mathbb Q\).

## Why it works

Use weights \((T-j)/\binom T2\) on log differences of powers for each pair \(x,z\) of conjugates. Add \((T-2)\log|xz|/3\). The result is the log absolute determinant of \((x^{ai}z^{a(T-1-i)})_{0\le a,i<T}\) divided by \(\binom T2\). Hadamard by columns costs \(\log T/(T-1)+(T-1)\log(\max(1,|x|)\max(1,|z|))\).

CHECKED — Gap \(j\) occurs \(T-j\) times and the common factor \(xz\) has exponent \(\binom T3\). At a finite place take \(c=1\) where \(|y|\le1\), \(c=y^{-1}\) otherwise in each completion. The integral columns \(c^{j(b-1)}y^{ja}\), \(0\le a<b\), have squared embedding determinant bounded in absolute value by that of an integral basis. The coefficient budget uses \((T+1)/3+(T-2)/3\le T-1\). Sum over pairs twice. The power discriminants and norm factor cancel globally by the product formula. The height sum over conjugates equals \(bh(y)\), and the discriminant contribution is \(b\) times the displayed left side.

## Limits

Over the rationals \(y=\sqrt2\) fails already at \(T=3\). For a nontorsion input, norm down to each smaller power field when needed. Each step multiplies height by the relative degree and divides the degree by at least that much, but changes the field. This descent is credited to Chen. The paper's later spectral height conclusions use an external hypothesis [29, Theorem 2.1], not checked here.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. Wilson transfer eigenvalues have no supplied product formula.
- Lehmer’s problem (2026-12-22) — Useful in a family with a separate lower bound on discriminant growth. A field with small relative discriminant immediately tests the loss. Open as a general strategy.
