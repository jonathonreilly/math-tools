---
name: Recovering boundary moments from a displaced fourth derivative
does: Controls the reciprocal fourth moment of almost tangential zeros and recovers three signed moments at the boundary.
use_when: An inward logarithmic derivative estimate blows up at the endpoint and nearby zeros can cancel in pairs.
kind: bound
field: Complex analysis
status: proved
checked: Codex by hand on the fourth-power angle, absorption and backward expansion.
source: https://doi.org/10.5281/zenodo.25648217 §§4–6, especially Lemmas 7–9, pp. 5–7.
found: 2026-12-26
---

## Statement

PROVED (a sufficient-input form of Lemmas 8–9). Along a sequence let \(W\to\infty\), let \(b_j\ne0\) be a nonempty finite complex multiset, put \(T_k(z)=\sum_j(b_j+z)^{-k}\), and let \(A\in\mathbb C\) vary. Assume

- \(\#\{|b_j|\le R\}\le CW R^2\) for \(R\ge1\), with absolute \(C\).
- For \(|b_j|\le10^{-7}\), \(|\Re b_j|\le10^{-7}|b_j|\).
- For \(0<s\le10^{-5}\) and \(1\le k\le4\), \(|T_k(-s)-{\bf1}_{k=1}A|\le\eta s^{-k}\), with \(\eta\to0\).

Then \(\sum |b_j|^{-4}=O(W)\) and \(T_k(0)={\bf1}_{k=1}A+o(W)\) for \(k=1,2,3\). In the paper the count comes from growth on doubled disks, the angles from a zero-free wedge and the derivative estimates from Cauchy on inward disks. The result feeds the absolute positive lower bound on \(\max_{2\le k\le n+1}|\sum z_j^k|\) for \(n\ge1,\ |z_j|\ge1\).

## Why it works

CHECKED by hand. Put \(\rho=\min|b_j|\). For \(s\le\rho/10\) and small zeros set \(p=\Re(b_j-s)/|b_j-s|\). Then \(|p|<1/8\), so \(1-8p^2+8p^4>1/2\). Thus \(\Re(b_j-s)^{-4}\ge |b_j|^{-4}/32\). Dyadic summation bounds the remaining absolute fourth powers by \(O(W)\). Take \(s=\rho/1000\) if \(\rho\le10^{-5}\). Absorb \(32\cdot10^{12}\eta\rho^{-4}\) into the left side, obtaining \(\rho^{-4}=O(W)\). Larger \(\rho\) is immediate. Now take \(s=cW^{-1/4}\le\rho/10\) with small fixed \(c>0\) to bound the whole fourth moment. Expand each \((b_j-s+s)^{-k}\) through degree \(3-k\) in \(s\). The summed remainder costs \(O(s^{4-k}W)\), the displaced errors \(O(\eta s^{-k})\). Both are \(o(W)\) for \(k<4\).

## Limits

No little-oh conclusion for the fourth moment. The angular condition prevents cancellation by zeros along other rays. The paper additionally needs a second sector and a fixed displacement to bound the exterior logarithm. I did not replay its reported Lean verification or check every constant of the full theorem.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. For complex coupling zeros of a finite-volume partition function, first test the angle and counting bounds after rescaling. Taking a log ratio gives signed zero counts and destroys the positive fourth-power argument. No direct route seen.
- Erdős power-sum problem 973 (2026-12-26) — PROVED in the source for nondecay. ARGUED, open for the optimal constant. The absorption step loses quantitative information.
