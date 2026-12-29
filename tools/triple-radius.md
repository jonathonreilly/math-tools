---
name: A sharp zero-free disk from complete pairs and sparse triples
does: Bounds all zeros of a hereditary counting polynomial and identifies the first radial displacement from its extremizer.
use_when: Every pair is allowed and the first missing information is at rank three.
kind: bound
field: Graph polynomials
status: proved
checked: Codex checked the angular split, tail ratios and first-order displacement by hand. No finite tree rankings checked.
source: https://doi.org/10.5281/zenodo.25648820 §§3–4, Theorems 3–4, pp. 4–5
found: 2026-12-26
---

## Statement

**PROVED.** On \(n\ge2\) points let a downward-closed family include all pairs and let \(a_k\) count its \(k\)-sets. Every zero of \(F(z)=\sum a_kz^k\) satisfies \(|z|\ge r=\binom n2^{-1/2}\), with equality possible exactly for \(a_3=0\). Along \(n\to\infty\) the relative minimum-radius excess tends to zero iff \(\tau=a_3/\binom n3\to0\). In that case it equals \(2a_3/[n(n-1)^2]+O(\tau^{4/3})\).

## Why it works

**CHECKED.** Write \(F(ru)=1+bu+u^2+\sum_{k\ge3}b_ku^k\), \(b=nr,\ b_k=a_kr^k\). Double counting gives \((k+1)b_{k+1}\le\sqrt2 b_k\) for \(k\ge2\). With triples present, \(b+b_3\le10/(3\sqrt3)<2\) by the binomial upper bound. This excludes \(-1\le u<0\) by the alternating tail and \(1+s^2\ge2s\) for \(s=|u|\).

For \(u=se^{i\theta}\), \(0<s\le1,\ 0<\theta<\pi\), put \(c=-\cos\theta\). For \(c\le1/3\) the two unit quadratic roots give a product of distances at least \(s|b-2c|\) by \(|u-\xi|^2=(1-s)^2+s|e^{i\theta}-\xi|^2\). The tail costs at most \(s(\sqrt2/3)/(1-\sqrt2/4)<s(\sqrt2-2/3)\). For \(c>1/3\) take the imaginary part after division by \(u\). The quadratic contributes nonpositively. In units \(b_3s^2\sin\theta\) the next two terms contribute at most \(-2c+(\sqrt2/4)(4c^2-1)_+\le-2/3\). The rest costs at most \((2/5)/(1-5\sqrt2/24)<2/3\).

**PROVED.** The same strict split survives coefficientwise limits with triple density bounded below, using \(b_k\le2^k/k!\). Conversely Loomis–Whitney on ordered quadruples gives \(24a_4\le(6a_3)^{4/3}\), controlling all orders above three on \(|u|\le2\). At each quadratic root \(\xi\), Rouché and Taylor expansion give shift \(-b_3\xi^3/(2\xi+b)+O(b_3^{4/3})\). Its radial component is \(bb_3/2\) to first order.

## Limits

The sharp disk shrinks as \(1/n\). Arbitrary positive weights need not obey the inclusion recursion. For \(n=2\) the quadratic has a repeated root, outside the asymptotic argument.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), failed as a direct uniform disk.** With plaquette count proportional to \(D^4\) even the guaranteed radius tends to zero. Wilson coefficients also need not count a down-set.
- **ARGUED · Hypergraph independence zeros (2026-12-26), untested.** For edges of size at least three this supplies a finite-order benchmark. A degree-only disk requires additional local structure.
