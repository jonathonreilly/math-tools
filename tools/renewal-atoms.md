---
name: Local renewal atoms from smooth renewal mass
does: Gain one power beyond a height tail and combine it with transverse smoothing at a prescribed endpoint.
use_when: The full renewal sequence has difference estimates but the one-step height and lateral motion are dependent.
kind: concentration
field: Renewal theory and planar walks
status: proved
checked: Codex checked reciprocal derivatives, dyadic exponents and the mixed convolution bound. The analytic strip smoothness is a paper input.
source: 237.02 strip regularity https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-honeycomb-chords-with-prescribed-boundary-endpoints-September-26-2026/build/sections/strip-smoothness.tex#L1-L32 · 237.02 exact height and displacement https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-honeycomb-chords-with-prescribed-boundary-endpoints-September-26-2026/build/sections/parallel-atoms.tex#L34-L209 · 237.02 parallel cuts https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-honeycomb-chords-with-prescribed-boundary-endpoints-September-26-2026/build/sections/parallel-atoms.tex#L232-L270
found: 2026-12-22
---

## Statement

**PROVED** Let \(H\) be positive integer-valued, \(\Pr(H\ge t)\le Ct^{-3/4}\) for \(t\ge1\), and define \(B_m\) by \(\sum_{m\ge0}B_mz^m=(1-\mathbb E z^H)^{-1}\). Suppose \(|\Delta^jB_m|\le C_{j,\delta} m^{-1/4-j+\delta}\) for \(m\ge1\), every fixed integer \(j\ge0\) and \(\delta>0\), using forward differences. Then
\(\Pr(H=n)\le C_\eta n^{-7/4+\eta}\) for each \(\eta>0\).

For iid lattice pairs \((H,Y)\), let \(q_k\) be the distribution of the sum of \(k\) such pairs. If additionally \(\|q_k\|_\infty\le Ck^{-8/3}\) for all \(k\ge1\), then
\[
 \sum_m\sup_y q_k(m,y)\le C'k^{-4/3}.
\]
Consequently for a prescribed endpoint the probability among \(k\) pairs of hitting it with one specified increment whose height is at least \(a\ge1\) is at most \(C_\eta a^{-7/4+\eta}(1+k)^{-4/3}\) for \(0<\eta<7/4\).

## Why it works

**CHECKED** On \(z=e^{-1/n+i\theta}\), use \(s=\min(1,n^{-1}+|\theta|)\), \(|\theta|\le\pi\). The tail gives \(|B(z)|\gtrsim s^{-3/4}\). Dyadic summation by parts \(j\) times on \(m\asymp M\) bounds the \(k\)-th angular derivative block by
\(O(M^{3/4+k+\delta}e^{-M/(Cn)}(1+M|\theta|)^{-j})\).
Sum with \(j>3/4+k+\delta\). The two terms in \((1/B)''\) then cost \(O(s^{-5/4-2\delta})\). Two integrations by parts give \(n^{-2}n^{1/4+2\delta}\).

**PROVED** For the second estimate sum planar atoms up to \(2k^{4/3}\). In a dyadic shell of height \(\Lambda k^{4/3}\) split into sixteen comparable independent blocks. If one has height at most \(\sqrt\Lambda k^{4/3}\), its mixed norm costs \(O(\sqrt\Lambda k^{-4/3})\). Another must pay \(O(\Lambda^{-3/4})\) in probability for large \(\Lambda\), by the tail and truncated first moment. If all are taller, use the planar atom for one and pay \(O(\Lambda^{-3/8})\) for each other block. **CHECKED** Multiplying by the number of heights gives \(\Lambda^{1-45/8} k^{-4/3}\). Both cases sum. Convolve the unrestricted blocks in total mass. For the specified step, first sum its lateral coordinate at each height and take the other factor's heightwise supremum.

## Limits

A tail alone allows sparse spikes. A planar maximum alone cannot be summed over infinitely many heights. The proof of the input difference bound needs a separate lower bound for the strip interpolation denominator.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use without a positive renewal decomposition. As a test of a proposed transfer return law, verify the reciprocal identity and difference bounds before using it to control a particular temporal side. Exponential decay does not follow from these powers.
