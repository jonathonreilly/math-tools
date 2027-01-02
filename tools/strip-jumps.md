---
name: Recovering separated layers from a symmetrized strip response
does: Resolve an even boundary density and its hidden Poisson layers from one continuous response curve.
use_when: Opposite height probes are inseparable but the source layers have compact horizontal support.
kind: rigidity
field: Inverse potential theory
status: proved
checked: Codex checked the fold Jacobian, moment endpoint and jump sign by hand. The physical derivation of the data was not checked.
source: https://arxiv.org/pdf/2612.36632v1 §4.4 (4.42)–(4.47), PDF pp. 55–57
found: 2026-12-28
---

## Statement

PROVED inversion step. Let \(E\ge0\) be even, nonzero in weighted \(L^1(\mathbb R,\mathrm{sech}(\pi s)ds)\). Know exactly for \(0<u<1\)
\[
 I(u)=\sin(\pi u)\int_{\mathbb R}
 \frac{E(s)\mathrm{sech}(\pi s)}{1-\cos^2(\pi u)\mathrm{sech}^2(\pi s)}\,ds .
\]
This determines \(E\) almost everywhere. Suppose additionally \(E=A s^2+C+R\) with \(R=O(|s|^{-2})\) at infinity, locally integrable. With transform \(\widehat R(p)=\int e^{-ips}R(s)ds\), assume for \(p>0\)
\[
 \frac{\widehat R(p)}{2\pi\sinh p}=\sum_j e^{-h_jp}\widehat r_j(p)
\]
for finitely many distinct \(h_j>0\) and nonzero even compactly supported continuous densities \(r_j\). Then all heights and densities are determined up to permutation.

## Why it works

Put \(I_*=I(1/2)\). The variable \(x=\mathrm{sech}^2(\pi s)\) sends \(E(s)\sqrt x\,ds/I_*\) to a probability measure \(\omega\). Dividing \(I\) by \(I_*\sin\pi u\) gives its moment series in \(z=\cos^2(\pi u)\). CITED compact moment determinacy. CHECKED the two branches give \(E(s)/I_*=\pi\sqrt{x(1-x)}\,d\omega/dx\) for \(s>0\). Ratios of consecutive moments increase to the top of the support by log convexity and the root limit, detecting the first support point in \(s\).

Subtract the polynomial fixed by the tail and invert the even extension of the displayed quotient. This gives \(\sum_j P_{h_j}*r_j\) with \(P_h(z)=[(z-ih)^{-1}-(z+ih)^{-1}]/(2\pi i)\). Compact segments at imaginary heights \(\pm h_j\) leave a connected complement. Unique continuation and the lower-minus-upper jump across \(+ih_j\) recover \(r_j\) in the distributional sense.

## Limits

Loss of evenness hides the odd part. Exact continuation is severely unstable since high layers are exponentially attenuated. Finite moments do not fix arbitrary densities. With only normalized data an overall scale remains.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. Exact moment inversion supplies no uniform upper bound on unseen low-energy spectral mass from finitely many Euclidean times.
