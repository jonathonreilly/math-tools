---
name: Transporting near-extremizers with spare growth
does: Keep analytic capacity from dropping when a compact set is moved by a small map with inverse Hölder control.
use_when: An extremal derivative can be approximated by Cauchy transforms with growth exponent strictly above one.
kind: comparison
field: Complex analysis
status: proved
checked: Reader checked both annulus sums, the inverse distortion exponent and normalization. Classical approximation inputs and the Julia set classification not checked.
source: https://arxiv.org/pdf/2612.40106v1 §2, Lemmas 2.1–2.3 and proof of Theorem 1.1, pp. 4–7
found: 2026-12-26
---

## Statement

PROVED. Let E⊂ℂ be compact. Its analytic capacity γ is the supremum of the modulus of the coefficient of 1/z at infinity among functions holomorphic off E including at infinity and bounded by 1. Put \(C\nu(z)=\int(z-w)^{-1}d\nu(w)\). Suppose for each η>0 there is a finite complex measure ν on E with \(|\nu(\mathbb C)|\ge\gamma(E)-\eta,\ \|C\nu\|_\infty\le1\). Let h:E→ℂ be continuous with displacement δ. If both |ν| and h_*|ν| have mass ≤Arᵗ on all radius-r balls for 1<t<2 then
\[
 \gamma(hE)\ge(\gamma(E)-\eta)/(1+C_t A\delta^{t-1}).
\]
For compact s-Ahlfors regular E, 1<s<2 (a measure on E has ball masses comparable to rˢ at all centers on E up to its diameter), the paper obtains such ν with s-growth. Thus uniform convergence h→id and \(|x-y|\le L|h(x)-h(y)|^\beta\) uniformly for 1/s<β≤1 give continuity.

## Why it works

CHECKED. Inside distance 2δ of z the two absolute transforms cost at most the inner annulus sums up to 2δ and 3δ, with bound \(2Ar^{t-1}/(1-2^{1-t})\) for each radius r. Outside, the kernel difference is at most \(2\delta/|z-w|^2\), giving a geometric sum of ratio \(2^{t-2}\). The coefficient at infinity is still total mass. A target ball meeting hE pulls back inside a ball of radius \(L(2r)^\beta\). Use t=sβ and total mass for large radii, then take δ→0 before η→0. Normal families give the reverse bound. CITED. The approximation step uses local capacity comparable to radius, obtained by dividing the restricted regular measure of mass ≳rˢ by its transform bound O(r^{s−1}).

## Limits

The growth constant may depend on η. No uniform modulus for γ follows without controlling that dependence. At t=1 the inner estimate breaks down.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use for periodic pressure. A higher integrability reserve on near-extremizers would need an independent source.
