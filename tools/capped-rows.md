---
name: Capped pair potentials for conditioned row exposure
does: Bound a weighted random table by column expectations and a single centered point-probability ratio per row.
use_when: Sampling without replacement couples the columns, and a crude conditioning penalty at every row ruins the bound.
kind: bound
field: Random graph colouring
status: proved
checked: Conditioned product identity, quadratic cancellation and over-cap change of measure by hand (Codex)
source: https://hexagonmath.org/2612.08071v1 §3, Lemmas 3.2–3.3 and Theorem 3.6 steps 1–3, pp. 16–18 and 23–25
found: 2026-12-26
---

## Statement

PROVED in the overlap application. CHECKED finite certificate. Match two finite sets by a uniform bijection. Group the first into rows of positive sizes $a_i$ and the second into columns, with equal total. Write $m_{ij}$ for the intersections after matching. Fix $t\ge0$ and integer $q\ge2$, and score a cell by $F(m)=t\binom{\min(m,q)}2$. Choose integers $B_i\ge2$, coefficients $\gamma_i\ge0$, and put
\[
 \psi_B(b)=\binom b2-\binom{(b-B+1)_+}2,\qquad
 \Phi_i(b)=\gamma_i\sum_j\psi_{B_i}(b_j).
\]
At the last row $k$ take $B_k\ge q$, $\gamma_k\ge t$. At every earlier row $i$ and reachable remaining capacity vector $b$, let $n=\sum b_j$, $a=a_i$, $x=a/n$ and $Y_j$ independent binomials with parameters $b_j,x$. Choose finite functions on their supports with
\[
 H_j(m)\ge F(m)+\gamma_{i+1}\psi_{B_{i+1}}(b_j-m)-\gamma_i\psi_{B_i}(b_j).
\]
For any real $\alpha$, tilt each $Y_j$ independently by $\exp(H_j(Y_j)-\alpha Y_j)$ and call the result $\widetilde Y_j$. Suppose the following upper bound holds for each such $b$, allowing $\alpha$ to depend on $b$ but $c_i$ only on the row.
\[
 \alpha a+\sum_j\log\mathbb E e^{H_j(Y_j)-\alpha Y_j}
 +\log\frac{\Pr(\sum\widetilde Y_j=a)}{\Pr(\sum Y_j=a)}
 \le c_i.
\]
Then $\log\mathbb E\exp(\sum_{ij}F(m_{ij}))\le\Phi_1(b^{\rm initial})+\sum_{i<k}c_i$.

## Why it works

CHECKED. The row law is the product of the binomials conditioned on their sum. Change density on that event and telescope the potential by backward induction. Equality holds at the change of measure for the exact increment. Choose $\alpha$ so the tilted mean sum equals $a$, minimizing the first two terms by convexity. This costs at most their value at zero while centering the numerator of the ratio.

Two devices make the certificate useful. Below both caps, majorize $F$ by the full quadratic. With $b=b_j$, $Y=\sum_{\nu=1}^b X_\nu$ from independent Bernoulli trials, $Z=Y-bx$, $Q=\sum_{\mu<\nu}(X_\mu-x)(X_\nu-x)$, $\gamma'=\gamma_{i+1}$, the increment becomes
\[
 (t+\gamma')Q+\bigl(tx-\gamma'(1-x)\bigr)(b-1)Z+
 [tx^2+\gamma'(1-x)^2-\gamma_i]\binom b2 .
\]
Thus the dangerous linear term can cancel, and $\mathbb E QZ=0$. Above the next cap $b=B+u$, $B=B_{i+1}$, $u>0$, one has
\[
 \psi_B(b-Y)=\psi_B(b)-(B-1)Y+\binom{(Y-u)_+}2 .
\]
Absorb the negative linear term into the binomial parameter. This lowers the parameter, so the expectation of the remaining increasing exponential is bounded by its original expectation, retaining the linear normalizer.

## Limits

The certificate needs a *summable* ratio cost. Replacing the numerator by one can cost order $\log a$ per row. A full quadratic can also overprice far tails, so the paper caps a central majorant separately outside a window. I did not check the uniform Fourier remainder, bootstrap or asymptotic density range.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. A positive occupancy model with a fixed conserved row sum might use this certificate. Test whether all conditional columns arise from independent weights conditioned on one sum. Noncommuting flux constraints generally require additional data.
