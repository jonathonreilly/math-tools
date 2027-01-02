---
name: First-row obstruction for Hahn basis transport
does: Decide when the connection of a normalized Hahn basis admits a uniform inverse-distance envelope.
use_when: A continuous basis change is synthesized from weighted shifts and endpoint parameters approach a singular weight.
kind: bound
field: Quantum numerical analysis
status: proved
checked: Codex checked the derivative half-factor, first-row exponents and row-norm lower bound.
source: https://arxiv.org/pdf/2612.37284 §3.1 Lemma 3.3 and Appendix A.5, Proposition A.11, PDF pp. 23–24 and 66–68
found: 2026-12-29
---

## Statement

PROVED. For fixed $a,b>-1$, integer $L\ge1$, let the columns of $U$ be degree-$n$ orthonormal polynomials positive at zero on $x=0,\ldots,L$, multiplied by the square root of their weight $\binom{x+a}x\binom{L-x+b}{L-x}$. For $\theta_1=a,\theta_2=b$ write $G_j=U^T\partial_{\theta_j}U$. A constant $C_{a,b}$ independent of $L$ bounds both $|(G_j)_{mn}|\le C_{a,b}/(n-m)$ for $m<n$ iff $a,b\ge-1/2$. If $\theta_j<-1/2$ and $\|G_j-\sum_k c_k V_k\|_{\rm op}\le\eta$ for contractions with at most one nonzero per row, then for large $L$
\[
 \sum_k |c_k|\ge c_{a,b} L^{-(2\theta_j+1)/4}-L^{1/4}\eta,\quad c_{a,b}>0 .
\]

## Why it works

Differentiate weighted orthogonality for $m<n$. The derivative of the smaller polynomial stays orthogonal to the larger, so differentiating the square root of the weight cancels half the derivative coefficient of the larger. Put $s=a+b$. The resulting first row for $j=2$ has
\[
 n^2|(G_2)_{0n}|^2=\frac{\Gamma(s+2)\Gamma(b+1)}{4\Gamma(a+1)}
 \frac{2n+s+1}{(n+s+1)^2}
 \frac{\Gamma(n+1)\Gamma(n+a+1)}{\Gamma(n+s+1)\Gamma(n+b+1)}
 \prod_{r=1}^n\frac{L-r+1}{L+r+s+1}.
\]
CHECKED. On $\sqrt L/2\le n\le\sqrt L$ the log product is $-n(n+s+1)/L+O_{a,b}(L^{-1/2})$. Thus $|G_{0n}|\asymp n^{-b-3/2}$. Sum over that band and use Cauchy on the error row. Reflection exchanges the parameters up to signs.

For sufficiency the interior formula (16) has factor $1/[2(n-m)]$, a factor $2\sqrt{(m+z)(n+z)}/(m+n+2z)$ with $z=(s+1)/2$, and a square-root product. For $a,b\ge-1/2$ each product term is at most $r/(r-1)$, $r=m+1,\ldots,n$, by discarding the factor below one involving $L$ and bounding $r(r+a)/[(r+s)(r+b)]$ at the endpoint if $b<0$, or by one otherwise. The resulting $\sqrt{n/m}$ is cancelled by the middle factor for $m\ge1$. The first-row formula handles zero.

## Limits

This excludes only the specified shift decomposition. I did not rederive all the Hahn connection coefficients or simulate the alternate circuit.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No present need for shift synthesis. For a class variable on SU(2) the radial beta exponents are both $1/2$, so this particular obstruction is absent. Test any singular reweighting against the first row before assuming fast transport.
