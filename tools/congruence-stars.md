---
name: Forcing polynomial zeros by congruences on stars
does: Show that almost all point pairs have a difference divisible by a modulus carrying a large residue class, using the full coordinate gcd.
use_when: Each congruence has few neighbors per vertex but many such congruences could combine.
kind: counting
field: Discrete geometry
status: proved
checked: CHECKED by hand, star exponents and the height comparison
source: https://arxiv.org/pdf/2612.35694v1 Lemma 7.1, pp. 20–23, especially §7.3
found: 2026-12-26
---

## Statement

PROVED ([Lemma 7.1](https://arxiv.org/pdf/2612.35694v1#page=20)). Fix \(0<\theta,\gamma\le1\). Let \(P\) consist of \(n\) distinct integer points in \([0,U)^2,\ U\le n^{2-2\gamma}\), with at most \(n^{1-\gamma}\) on any line. For all but \(O(n^{2-\Omega(\gamma\theta^2)})\) ordered distinct pairs, the modulus \(g=\gcd(|\Delta x|,|\Delta y|)\) has **some** residue class in the plane containing at least \(n^{1-\theta}\) points. This need not be the class containing the pair.

## Why it works

Join exceptions. Put \(r=\lceil C/\theta^2\rceil,\ \beta=\gamma/(4r)\). CHECKED by convexity, \(n^{2-\beta}\) edges give at least \(n^{r+1-\gamma/4}\) ordered stars of \(r\) leaves with repetition. For lcm below \(W=n^{\theta r/2}\), choose center and lcm, then each edge label among its \(n^{o(1)}\) divisors (CITED divisor bound), then a leaf in a light class. This costs at most \(n^{r+1-\theta r/2+o(1)}\). Fix leaves with at least order \(n^{1-\gamma/2}\) remaining centers.

PROVED in Lemma 7.3 by pigeonhole. With \(d=\lceil\sqrt{2r}\rceil\), take monomials of individual degrees below \(d\), coefficients in \([0,U^{6d})\). Differences of two lists with equal evaluations give a nonzero integer polynomial vanishing at all leaves with values below \(U^{10d}\) in modulus. CHECKED \(20d<\theta r/2\) for large absolute \(C\). At each center the lcm divides its value, so the value vanishes. CITED Bombieri–Pila bounds nonlinear components by \(O_r(U^{1/2+o(1)})\), and line components cost \(O_r(n^{1-\gamma})\), a contradiction.

## Limits

Parameters are fixed as \(n\) grows. No effective small-instance threshold. I did not verify the cited lattice-point theorem or full runtime analysis.

## Tried on

- Heilbronn triangle problem (2026-12-26) — ARGUED possible inverse test after discretization. Kill if the required mesh has \(U\ge n^2\) or rounding creates rich lines. Untested.
- Yang–Mills (2026-12-26) — ARGUED no source of simultaneous integral divisibility for Wilson amplitudes.
