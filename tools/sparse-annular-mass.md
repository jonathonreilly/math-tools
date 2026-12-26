---
name: Sparse-scale bound for separated additive configurations
does: Bounds the total number of incidences at individually sparse scales by a power saving with only logarithmic dimension loss outside the separation requirements.
use_when: A tuple is pinned by any pair, same-role frequencies are separated modulo shifts and each triple has an annular witness.
kind: counting
field: Additive combinatorics and harmonic analysis
status: proved
checked: Codex by hand, integer divisions, last packing comparison and exponents, excluding the imported graph and growth lemmas
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Triple-ergodic-averages-with-distinct-integer-slopes-October-4-2026/triple-ergodic-distinct-slopes.pdf §5, choice of shift denominator and sparse mass lemma
found: 2026-12-22
---

## Statement

**PROVED.** Fix distinct integers \(b_0=0,b_1,b_2,b_3\) of joint gcd one, and a positive multiple \(D\) of 6 and all absolute pair differences. Constants below may depend on these fixed data. Let \(J\subseteq\{0,1,2,3\}\) have size 3 or 4. Each \(i\in J\) has at most \(M\) distinct real labels. At finitely many distinct integer scales \(s\) let \(R_s=R_0 2^s\), \(E_s\) a set of tuples of these labels, \(N_s=|E_s|\). Fix \(\zeta\in\mathbb R^d\), integer \(d\ge0\), \(M,L,B\ge1,\ R_0,Q,\Sigma>0,\ 0<\mu\le1\le\nu\). Shift indices are integral with sup norm. Assume all of the following.

1. Two labels from different roles determine at most one tuple across all scales. The pair occurs on at most \(L\) scales.
2. If \(|J|=3\), each label occurs in at most \(w_s\) tuples at scale \(s\), with \(w_s\ge0,\ \sum w_s\le M\).
3. Distinct labels \(a,a'\) in one role occurring at \(s,t\) satisfy \(|a-a'+n\cdot\zeta|>\Sigma\max(R_s,R_t)\) for every \(\|n\|_\infty\le Q\).
4. For each tuple at \(s\) and each triple \(T\subseteq J\), write \(l\) for the missing one of four indices. Some \(\|n\|_\infty\le B\) satisfies
\[
 \mu R_s\le\left|\sum_{i\in T}(b_i-b_l)a_i+D^2 n\cdot\zeta\right|\le\nu R_s.
\]
5. At every occupied scale all \(\|n\|_\infty\le Q\) satisfy \(|n\cdot\zeta|\notin[\mu R_s/1000,1000\nu R_s]\).

For \(Q\ge C_0(d+1)^2B,\ \Sigma\ge C_0(d+1)^2\nu\), \(0<\delta\le1\) and \(\ell=1+\log_2(2+(d+1)^2\nu/\mu)\),
\[
 \sum_{s:N_s\le\delta M^2}N_s\le C\ell L^{29}\delta^{1/2080}M^2.
\]

## Why it works

**PROVED.** Group sparse scales in decreasing order into blocks of mass at most \(\alpha M^2\). Project onto two roles, colouring edges by a third. Alternating four edges cancels intermediate labels. **CITED.** A dense properly coloured graph supplies many such walks with different colour sequences. Thus, except for \(\kappa M^2\) incidences per role and block, \(K=O((L/\kappa)^6)\) sets suffice whose differences each fit in \(KM\) translates of a neighbourhood of shifts \(Dn\cdot\zeta\) with scalar tolerance comparable to the block's largest \(\nu R_s\). **CHECKED.** Dividing by \(b_i-b_l\) leaves \(D^2/(b_i-b_l)\) a multiple of \(D\).

**PROVED.** Charge labels absent from later covers by disjointness. For the remainder fix three future cover sets \(B_i\) and a class of mass \(\rho M^2\). Split it into four ranges. The first gives separated anchors, the second gives \(\gtrsim\rho/(\delta\ell)\) separated scales, the third is a buffer, and the last gives \(\gtrsim\rho M^2/L\) different triples. Translate those triples by representatives from the second range. A pure shift in the forbidden gap would follow if two different translations collided in a fine product box.

The saving is in covering the resulting slab. On a fine grid, grow each shift neighbourhood until a two-step enlargement costs at most two in volume. Polynomial growth of degree \(d+1\) ensures this within \(100(d+1)^2\) steps. **CITED.** Petridis's minimal-growth argument applied to thickened anchors bounds packing of \(mB_i\) by \(r^m M\), \(r=O(KL/\rho)\), for \(m=2,3\). Cover the first two coordinates of the slab by \(r^2M\) pieces each. Above one pair, adding all third-role anchors to a local packing still gives a packing in \(3B_3\), so divide \(r^3M\) by the anchor count \(\gtrsim\rho M/L\). This eliminates a whole factor \(M\).

**CHECKED.** Comparing the two counts gives \(\rho^{10}\lesssim\delta\ell K^7L^9\). The paper's combined normalized errors are \(O(L\kappa/\alpha+\sqrt{L\alpha}+\ell L^{29}\alpha^{-4}\kappa^{-24}\delta^{1/10})\). With \(\alpha=\delta^{1/1040},\ \kappa=\alpha^2\), the exponents are \(1/1040,1/2080,1/20\). Use total mass \(LM^2\) for the large-\(\delta\) range.

## Limits

**CHECKED.** The separation and forbidden-gap tests are different. Omitting the gap admits collisions across translations. The saving is extremely small. I did not independently audit the graph extraction, grid margins or the passage from analytic modes to these assumptions. The manuscript adapts a companion counting argument to nonconsecutive slopes.

## Tried on

- **ARGUED • Yang–Mills (2026-12-22, no direct use).** A spin-network application fails the pair test immediately. Two SU(2) spin-\(1/2\) inputs permit both spin zero and spin one. Additional recoupling labels can increase multiplicity further.
- **ARGUED • Higher multilinear Hilbert transforms (2026-12-22, open).** Test whether the frequency relations at the next length still give pair determination. A free label after two choices blocks the stated count.
