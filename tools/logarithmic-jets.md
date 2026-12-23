---
name: Separated weights for logarithmically sheared jets
does: Realize prescribed jets at several centers by one polynomial of bounded weighted degree.
use_when: Auxiliary polynomials require many transverse derivatives along a logarithmic curve at once.
kind: construction
field: Diophantine approximation
status: claimed
checked: Codex checked the dimension constraint and the one-center equal-axial-weight case. The multibase interpolation theorem is secondary.
source: https://arxiv.org/html/2610.17090v1 §8.1.3 on family 017, Theorem 2.1
found: 2026-12-22
---

## Statement

**CITED** through the survey, over complex coefficients. Fix integers $m,K\ge1$ and positive rationals $w_0,v_0,\theta$ with $\theta<1$, $K\theta^m<1$ and $K(w_0/v_0)\theta^m<1$. Take positive rational $w_1,\ldots,w_m$ successively sufficiently large, each threshold depending only on fixed data and earlier weights. Write $W=(w_0,w_1,\ldots,w_m)$ and $V=(v_0,w_1/\theta,\ldots,w_m/\theta)$. For each $i$, the $K$ numbers $c_{ji}$ must be pairwise distinct as $j$ varies.

On polynomials $P(Y,X_1,\ldots,X_m)$ of $W$-degree at most $H$, take the coefficients of $V$-weight strictly below $H$ in each of the $K$ series
\[
 P(1+t,c_{j1}+u_1+\log(1+t),\ldots,c_{jm}+u_m+\log(1+t)).
\]
The joint map is reported surjective for all sufficiently large integers $H$ divisible by a fixed weight-dependent integer. The size threshold can depend on centers. Weight of a monomial is the dot product of its exponent vector with the indicated tuple.

## Why it works

**CITED.** The source uses a curve inequality to control weighted exceptional divisors on a blow-up. Positivity with slack allows vanishing of the obstruction to lifting sections. Pushing the weighted ideals back identifies those sections with the desired jets. Counting conditions alone would miss a curve supporting many dependent conditions.

**CHECKED.** The asymptotic target-to-source dimension ratio is $K(w_0/v_0)\theta^m$ by simplex volumes. For $K=1$ and $v_0=w_0$, one can lift every target monomial $t^a u^\alpha$ by a triangular argument. A term discarded solely for large source weight can drop weight upon substitution of the logarithm. Instead order the desired coefficients by decreasing total transverse degree. Subtract a multiple of $(Y-1)^a\prod_i(X_i-c_{1i})^{\alpha_i}$ for each residual coefficient. It has allowed degree and the same transverse term, while all new errors have strictly smaller transverse degree. Finite triangular elimination proves the case.

## Limits

The multibase proof, thresholds and effectivity were not checked. Global distinctness of the centers does not give coordinatewise distinctness. The stated centers all have first coordinate one. Moving it to a geometric progression requires a new interpolation theorem.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, no use seen.** Jet interpolation does not bound the norm of the lift as the cutoff changes.
- Irrationality exponent of $\log 2$ (2026-12-22) — **ARGUED, open.** Test the changed first-coordinate geometry and rational height losses independently. The reported theorem cannot be invoked for these moved centers.
