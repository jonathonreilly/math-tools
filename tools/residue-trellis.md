---
name: Dual bounds with a shared parity state
does: Certify a lower bound for binary autocorrelation energy in linear time after linear coefficients are assembled.
use_when: Separate dual bounds ignore congruences determined by the same successive choices.
kind: computation-to-proof
field: Discrete optimization
status: proved
checked: Reader checked both residue formulas and the sign-pair minimization. GPU search, rounding and authors’ formalization not replayed.
source: https://arxiv.org/pdf/2612.40087v1 §3.2, Theorem 3.4 and Appendix A, pp. 6, 13–14
found: 2026-12-26
---

## Statement

PROVED. For N signs indexed from 0 fix m at each end, leaving F=N−2m≥2 consecutive free signs y. For k=1,…,N−1 write \(C_k=\sum_i s_i s_{i+k}=c_k+(Ay)_k+q_k\) over valid pairs, grouping zero, one and two free factors. Put \(E=\sum C_k^2\). Choose any real λ and valid integer lower bounds \(0\le b_k\le |C_k|\) (zero works). Set g=Aᵀλ. A lower bound is the minimum path cost below.

Start with cost λ·c. Let p_j be the parity of minus signs in the first and last j entries for j≤m. At step t=1,…,⌊F/2⌋ choose d=0 for equal or 1 for opposite signs of the t-th outer pair of free entries at free indices l=t−1, r=F−t. Set \(p_{m+t}=p_{m+t-1}\oplus d\), charge \(-|g_l+(-1)^d g_r|\), and charge −|g_center| once if F is odd. Include these costs once per indicated lag, as soon as its state is known.

- Every k contributes \(-\max(\lambda_k z-z^2)\) over integers \(|z|\ge b_k,\ z\equiv N-k-2p_{\min(k,N-k)}\pmod4\).
- Every k<F also contributes \(\min\lambda_k z\) over integers \(|z|\le F-k,\ z\equiv F-k-2(p_{m+\min(k,F-k)}\oplus p_m)\pmod4\).

Choose the nearest allowed integer to λ_k/2 in the first rule, the favorable endpoint in the second. Keep the cheaper path into each parity.

## Why it works

CHECKED. Expand signs as 1−2 times a bit. Modulo four the quadratic bit terms vanish. Twice-counted inner bits drop out, leaving the outside parity even for long lags. The same expansion restricted to the free segment subtracts the initial parity. Now insert \(\lambda_k C_k\) and subtract it from each square. For any actual completion, its path uses the correct residues, and its pair choices cost at least the stated minima. The path minimum is thus valid regardless of how λ was fitted.

## Limits

No guarantee of strength. Exact integer or outward-rounded arithmetic is needed for a cut. Keep the central lag just once for even lengths.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Center parity in an SU(2) character sum would still leave representation magnitudes and multiplicities unbounded. Test arbitrarily large integer spins in the same parity class.
- Barker sequences (2026-12-26) — ARGUED, untested. A cut above ⌊N/2⌋ excludes that subtree from the ±1 sidelobe search.
