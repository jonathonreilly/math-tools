---
name: Largest-root displacement from two inverse-gap sums
does: Bound the movement of a simple extreme zero under differentiation or one Euler step.
use_when: Two edge asymptotics agree to higher precision than a bound on either root can resolve.
kind: comparison
field: Real-rooted polynomials
status: proved
checked: CHECKED by hand via bounds on the regular part of the logarithmic derivative and a quadratic test.
source: https://arxiv.org/pdf/2612.40299v1 §§2–3, Lemma 2, pp. 3–6, especially (14)–(16)
found: 2026-12-26
---

## Statement

**PROVED** in the proof of Lemma 2, isolating its polynomial argument. Let a real polynomial of degree at least two have simple real zeros, largest $\lambda$, the rest $\xi_j$. Put $g_j=\lambda-\xi_j$, $U=\sum g_j^{-1}$ and $V=\sum g_j^{-2}$. For $r\ge0$ with $rU<1$, set $t=\lambda_{\max}(p-rp')-\lambda$. Then
\[
0\le {r\over1-rU}-t\le {r^3V\over(1-rU)^3}.
\]
For $s=\lambda-\lambda_{\max}(p')$, if $\sqrt V\le U/2$ then
\[
0\le 1/U-s\le 2V/U^3 .
\]
The paper uses the first bound for $0\le r\le1$. Its calculation works throughout the stated range.

## Why it works

**CHECKED.** Divide out the last root. For $r>0$ the log derivative decreases from infinity to zero to the right, so $1/t=1/r-\sum_j(g_j+t)^{-1}$. Writing $A=r/(1-rU)$ gives $A-t=At\sum_j t/[g_j(g_j+t)]\le A^3V$. At the last critical point $1/s=\sum_j(g_j-s)^{-1}\ge U$, hence $s/g_j\le\sqrt V/U$. Subtraction now costs at most $2sV$ in the reciprocal. For $p=x(x-1)$, $r=1/2$, $A=1$ and $t=1/\sqrt2$ agree with the first enclosure. The second smallness hypothesis fails here.

**PROVED.** For $p=L_d^{(\alpha)}$, $\alpha>-1$, the differential equation and its derivative at the edge give $2\lambda U=\lambda-\alpha-1$ and $3V=(d-1+2U)/\lambda-U^2$. When $d+\alpha=d/\theta+O(1)$ with fixed $0<\theta<1$, the leading terms of $d/\lambda$ and $U^2$ cancel. **CITED** Krasikov's edge estimate gives the resulting $V=O(d^{-2/3})$ and $U=\sqrt\theta/(1+\sqrt\theta)+O(d^{-2/3})$. I checked the substitution, not that external estimate.

## Limits

**PROVED.** The shift is useful even at order one in unscaled variables. For $\epsilon=2/(2k+1)$, fixed positive integer $k$, odd $d$, the scalar family has $\lfloor d/\epsilon\rfloor$ copies of $(\epsilon/d)I$ and one half-copy. Move the first $(d-1)/\epsilon$ whole traces uniformly to the first $d-1$ coordinates and all remaining traces to the last coordinate. Both sums are $I$. The mixed characteristic polynomial (apply $\prod_i(1-\partial_{z_i})$ to $\det(xI+\sum z_i A_i)$ at zero) now splits off $x-1$. Comparing both roots through the derivative of the same Laguerre polynomial yields a gain asymptotic to $\epsilon^{3/2}(1+\sqrt\epsilon)/(2d(2+\sqrt\epsilon))$. No uniform threshold in $k$ follows. The bound degenerates near $rU=1$.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** No direct use. A dominant transfer eigenvalue alone misses the multiplicity in the trace. Varying that multiplicity at fixed top eigenvalue kills such a reduction.
- **ARGUED — fixed-trace mixed polynomial extremizers (2026-12-26).** Open direction in Remark 1. For other trace caps compare the fractional leftover with an isolated block, checking the sign before taking the limit.
