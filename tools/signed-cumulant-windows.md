---
name: Bounded gaps between opposite signs of high log derivatives
does: The nearest uncancelled zeros of a quotient force both signs in every sufficiently late block of Taylor coefficients.
use_when: A sign argument for a cumulant difference relies on eventual positivity even though the generating functions have complex zeros.
kind: counterexample
field: Entire functions and statistical mechanics
status: claimed
checked: CHECKED by Codex by hand plus a finite rational window inequality in Lean 4.37.1
source: https://doi.org/10.5281/zenodo.25655899 English PDF §5 p. 5 for the Hadamard and sign arguments, quotient and window extension below
found: 2026-12-26
---

## Statement

PROVED in the paper. For a symmetric sub-Gaussian law with nonzero fourth cumulant, the moment generating function M has zeros, κ_r=−(r−1)!Σ_z z^{−r} for r≥3 with multiplicities, and infinitely many even cumulants of each sign. Nonzero fourth cumulant for the particular limit law is CITED.

CHECKED extension here. Let F,G be entire of order ≤2 and strictly positive on the real line. Assume their zero multisets differ. For real b set h=log(F/G) locally at b. Write m_z for the difference of zero multiplicities, R=min_{m_z≠0}|z−b| and J the minimizing zeros. Put A=Σ_J |m_z| and B=Σ_J m_z². There exist finite L and k₀ such that every interval of L consecutive integers k≥k₀ contains both
\[
 \frac{R^k h^{(k)}(b)}{(k-1)!}>\frac{B}{8A}
 \quad\text{and}\quad
 \frac{R^k h^{(k)}(b)}{(k-1)!}<-\frac{B}{8A}.
\]
For even F,G at b=0 this holds on even indices alone (merge equal squared phases and use the merged A,B).

## Why it works

CITED Hadamard factorization of genus at most two gives
\[
 -R^k h^{(k)}(b)/(k-1)!=\sum_z m_z(R/(z-b))^k,\qquad k\ge3 .
\]
The genus-two correction and any polynomial in the log disappear. A sum over all zeros avoids assuming four distinct members per conjugation/sign orbit. For the paper's single M, absence of zeros would force a quadratic log. Its sign proof applies Pringsheim to the even log series, which is regular at the positive point on its circle of convergence.

CHECKED quantitative argument. Write λ_z=R/(z−b) for z∈J and S_k=Σ_J m_z λ_z^k. These phases are distinct, unit and different from 1. S_k is real by conjugation. The tail is o(1) by absolute convergence at k=3 and can be made <B/(8A). For a length-L average starting anywhere,
\[
 |\overline S|\le\sum_J \frac{2|m_z|}{L|1-\lambda_z|},\qquad
 |\overline{S^2}-B|\le\sum_{z\ne w\in J}
 \frac{2|m_zm_w|}{L|1-\lambda_z\overline{\lambda_w}|}.
\]
Use the geometric sum and S²=|S|². Choose L making the bounds <B/(4A) and <B/4 respectively. If S≤t=B/(4A) throughout, then S²+AS≤2At since |S|≤A. Averaging contradicts the two bounds. Apply also to −S. For even functions at zero the opposite points have identical multiplicities. Squaring their phases merges them without cancellation and cannot produce 1 because no zero is real.

[Lean proof for finite rational observations](../work/SignWindow.lean) and [log](../work/sign-final.log). The analytic statement and real version of the displayed inequality were checked by hand.

## Limits

L and k₀ depend on phase separation, the next zero radius and the tail. They need not be uniform as volume grows. The result gives no useful magnitude bound for a resummed expansion at a distant target. A common zero divisor cancels exactly.

## Tried on

- Yang–Mills (2026-12-26), CHECKED by hand. For each even D≥4 take F=Z_D^{16}, G=Z_{2D} for the periodic SU(2) Wilson integral with the extensive exponential constant removed. Both are entire of exponential type, positive on the real axis and even. For evenness multiply each positive μ-link at x by the central sign (−1) raised to Σ_{ν<μ}x_ν. Every plaquette changes sign and the signs are periodic. A common divisor of zeros with identical multiplicities would force F/G=exp(linear) by Hadamard, hence constant one by evenness and normalization.
- CHECKED strict inequality excluding that case. At β>0 split each spatial plaquette weight equally between adjacent time steps. The transfer on spatial link functions is M P C M. Here M multiplies by this positive spatial half-weight, P averages spatial vertex gauges, and C has the product kernel of exp(β u·v) on link quaternions. Integration over time links gives P and C commutes with it by simultaneous gauge invariance. C is strictly positive as a quadratic form. Expanding in monomials gives a sum of nonnegative squares with positive coefficients in every degree. Vanishing would mean orthogonality to all polynomials, dense on the product of spheres. M is boundedly invertible at fixed volume. Constants and a nonconstant spatial plaquette trace are independent invariant functions, so the positive compact transfer has at least two positive eigenvalues. Gluing periods by integration gives Z(t)=Tr(T^t) for t≥2 and Z(2t)<Z(t)². Four successive doublings give F>G. Thus both signs occur with bounded gaps at each fixed real tilt and on the even subsequence at zero. Any proof requiring eventual one-sidedness of the bare log-defect coefficients fails. This also works for U(1), so it cannot supply a gap.
- Lee–Yang and Fisher zero inference, ARGUED. A certified nearest shell gives the above block length via geometric sums. Check shell isolation and subtraction of common zeros before extrapolating finite cumulants.
