---
name: Two-sided localization at an oscillating product boundary
does: Gain a square root of cell width on a bilinear diagonal while paying an explicit price for absolute errors.
use_when: The phase is a sum of logarithms and a uniform local mean square survives independent sharp restrictions.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by Codex for the cell sums, the cost of common frequency shifts and a sharper near-pair error.
source: https://github.com/openai/math/blob/25d68c071b/preprints/An-unconditional-first-moment-for-cubic-Gauss-sums-September-25-2026/paper.pdf §6, localization in the integrated bilinear bound at large heights
found: 2026-12-26
---

## Statement

**PROVED method, abstract form.** Consider a finite sum of coefficients $c_{ab}$ times $\int h(t/T)e^{it s_{ab}}dt/T$, $s_{ab}=x_a+y_b-z$, where $x_a,y_b$ range in bounded intervals, $z$ is fixed, $T\ge J\ge1$, $J$ integral and $h$ smooth of fixed compact support. Use width $1/J$ cells $i,j$ for the two coordinates. Assume each cell-pair sum, including multiplication inside by any common shift $e^{iu s_{ab}}$, is bounded by
$$C a_i\sqrt{A b_j^2/J+E},$$
uniformly in $u\in\mathbb R$, for both $h$ and $h^{(q)}$, where $q\ge2$ is fixed, $a_i,b_j,A,E\ge0$. Then the whole sum is
$$\ll \sqrt A\|a\|_2\|b\|_2\{J^{-1/2}+(J/T)^q J^{1/2}\}+J^{3/2}\sqrt E\|a\|_2.$$
Constants depend on fixed intervals, the cell bound and $q$. In the source $x,y$ are log norms relative to their dyadic scales.

## Why it works

**CHECKED.** Rectangles meeting $|s|\le1/J$ have bounded degree on both sides. Thus $\sum_{\rm near}a_i b_j\ll\|a\|_2\|b\|_2$. On the others integrate $q$ times by parts, gaining $(J/T)^q$ and a multiplier $(Js)^{-q}$ up to a phase. Extend $s^{-q}$ smoothly to zero near the origin without changing it for $|s|\ge1$. Both extension and second derivative are integrable, so its Fourier transform is integrable. Dilation keeps this Fourier norm unchanged. Apply the shifted estimate and sum all pairs using $\|a\|_1\|b\|_1\ll J\|a\|_2\|b\|_2$.

The source pays the absolute error on all pairs. Keeping near and far errors separate gives the stronger bound $\ll \sqrt E\|a\|_2(J^{1/2}+(J/T)^q J^{3/2})$ by counting partners.

## Limits

An absolute error need not decrease with cell mass. A bounded shift range requires a separate Fourier-tail estimate. The paper allows unrestricted shifts for the small bilinear variable up to $X^{0.40}$. I did not verify every dispersion input.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. In logarithmic energy coordinates a positive heat trace provides no oscillatory height integral by itself. Check shift-uniform estimates before applying any sharp filter.
- Dirichlet divisor problem (2026-12-26) — ARGUED, untested. At the hyperbola boundary compare the cell estimate with its absolute error before choosing the truncation height.
