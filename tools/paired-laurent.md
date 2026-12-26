---
name: Exact dyadic denominators of rising-factorial square roots
does: Find the minimal denominator of the polynomial part of a formal square root before bounding integer points.
use_when: A Runge bound grows rapidly with the denominator and the factors pair around a common midpoint.
kind: algebraic
field: Diophantine equations
status: proved
checked: CHECKED by Codex on the two parity splits, strict valuation gap and small truncations
source: https://hexagonmath.org/2612.08291v1 §§1,3, Laurent trichotomy and Runge exclusion
found: 2026-12-26
---

## Statement

PROVED. For \(r\ge0\) let \(A_r\) be the polynomial part at infinity of the formal square root of \(\prod_{j=1}^{2r}(x+j)\) with leading term \(x^r\). The least positive integer clearing its coefficients is
\[
 D=\begin{cases}
 1 & 4\mid r,\\
 2^{v_2((r/2)!)} & r\equiv2\pmod4,\\
 2^{2r-s_2(r)}& r\text{ odd},
 \end{cases}
\]
where \(s_2\) is the binary digit sum. For \(r\ge1\) adding one under the radical does not change this polynomial part.

## Why it works

Pair opposite factors into \(u+c_j,\ u=x^2+(2r+1)x,\ c_j=j(2r+1-j)\) even. All denominators are dyadic by the Catalan expansion of the half power. If \(r=2m\), take \(h_n=[z^n]\sqrt{\prod_{j=1}^r(1+c_jz)}\). Then \(A_r=\sum_{n=0}^m h_n u^{m-n}\). The factors with \(c_j=2\bmod4\) occur at \(j=2,3\bmod4\). Pair them so that each product lies in \(1+4z\mathbb Z[z]\), whose square root has even integral nonconstant coefficients. For odd \(m\) one \(1+2dz\) with odd \(d\) remains. Its degree \(n\) coefficient has valuation \(-v_2(n!)\), and the even corrections cannot cancel it in \(h_m=A_r(0)\).

For odd \(r\), \(v_2(h_n)\ge-v_2(n!)\) by multinomial integrality. In the coefficient of \(x^{r-t}\), \(n\le t/2\) contributes
\(h_n\binom{r/2-n}{t-2n}(2r+1)^{t-2n}\).
The odd numerator gives valuation at least \(-(t-2n)-v_2(r!)\). At \(t=r\) only \(n=0\) attains the minimum.

## Limits

CHECKED. Adding one changes the square root by order \(x^{-r}\). For \(r=1\) one obtains \(x+3/2\), and for \(r=2\), \(x^2+5x+5\). To exclude squares of \(F=\prod(x+j)+1\), set \(X=DA_r\). On a ray prove \(X\ge1\) and \(0<|X^2-D^2F|<2X-1\), e.g. by positive constant and nonnegative higher coefficients after translation with a fixed residual sign. The adjacent-square spacing finishes. At \(r=2\) the residual vanishes identically. I did not replay the Lean census or sieve timings.

## Tried on

- Brocard–Ramanujan problem (2026-12-26) — Works for fixed even products. It gives no uniform exclusion at \(x=0\) as length grows, precisely the factorial case.
- Yang–Mills — No use identified.
