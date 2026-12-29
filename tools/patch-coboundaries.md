---
name: Conditional patch bounds modulo symmetry differences
does: Convert a worst boundary estimate corrected by orbit differences into a marginal bound with explicit defect costs.
use_when: A desired inequality is only needed after averaging the placement of a finite patch.
kind: local-to-global
field: Ising models on graph covers
status: proved
checked: Codex checked the placement averaging and error constants by hand, without the numerical certificate.
source: https://hexagonmath.org/2612.07532v1 §§3.2–3.3, Lemma 3.2 and Proposition 3.3, pp. 8–9 and Appendix B
found: 2026-12-27
---

## Statement

**PROVED** for the lifted torus. **CHECKED** Let a random placement and configuration give observables A,U_j,V_j of modulus at most one, and L=A+Σ w_j(U_j−V_j). Suppose E[L|rim,placement] ≥ b on a measurable set of good rims and placements of probability ≥ 1−δ, with b ≤ 1+2W, W=Σ|w_j|. If |E U_j−E V_j| ≤ 2η_j, then
\[
 E A \ge b-2(1+2W)δ-2\sum_j |w_j|η_j.
\]
One may obtain η_j by coupling placements so that the two evaluated observables coincide except on probability η_j.

## Why it works

**CHECKED** Use L ≥ −1−2W on the complement and subtract the mean corrections. In the paper the w_j come from maximizing the minimum conditional expectation over finitely many rim assignments. The corrected terms average to zero on flat covers by translating the origin and reflecting the axes in the placement law. No reflection of the entire cover is required. For lifted shifts with normalized commutation error d, each adjacent exchange costs ≤ 2d when conditioning the origin on half the sites. Eighteen bonds with four exchanges each give δ ≤ 144d. Three sites with 24 exchanges each give η_j ≤ 144d. For a spin probability (1+EA)/2 the loss is ≤ (144+432W)d.

## Limits

**CITED** The paper supplies coefficients with W above 1900. The direct error becomes large very quickly. I did not enumerate the 4096 rim assignments or certify the reported decision. The inequality above needs a genuine conditional bound on every retained rim.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, worth testing on a positive doubled cut. Optimize differences of bounded loop products under common translations, then test an adversarial commuting rim and the U(1) version. If only a sum of local extensive errors survives, or both models pass on the weak family, stop. No such Wilson certificate yet.
