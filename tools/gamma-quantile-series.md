---
name: A positive series for the inverse incomplete gamma function
does: Generate certified lower approximations to a gamma quantile after removing the fractional power at the origin.
use_when: Direct series reversion hides signs and the inversion radius depends on an endpoint.
kind: algebraic
field: Special functions and inverse problems
status: proved
checked: Derivative equation, recurrence and singular endpoint by Codex
source: https://github.com/wwLoverZP/math-drafts-ai-assisted/blob/29f9e10e53fa6648b5ef15b8de694bb1c08bccd2/02_MS02/MS02.pdf p. 7, §4.2, Lemma 5 and equations (9)–(10)
found: 2026-12-26
---

## Statement

PROVED. Fix real $r>0$, $\gamma(r,x)=\int_0^x t^{r-1}e^{-t}\,dt$, $R=\Gamma(r+1)^{1/r}$. Write $r\gamma(r,W(v))=v^r$ for $0\le v<R$. Then $W=\sum_{j\ge1}g_jv^j$ has radius exactly $R$, $g_1=1$ and
$$g_{j+1}=\frac1j\sum_{i=1}^j\frac{g_i}{i+r}(j-i+1)g_{j-i+1}\quad(j\ge1).$$
All coefficients are positive. At probability $0<p<1$ each finite truncation evaluated at $v=R p^{1/r}$ is strictly below the unit-scale gamma quantile.

## Why it works

Write $W=vU$ and use implicit inversion of $U^r r\int_0^1 u^{r-1}e^{-vUu}\,du=1$ at $U=1$. Put $D=v\,d/dv$ and $H=D\log W$. Differentiation and the beta integral give
$$H=U^{-r}e^W=\sum_{j\ge0}\frac{W^j}{\prod_{k=1}^j(r+k)},\qquad
U'=U^2\sum_{j\ge0}\frac{(vU)^j}{\prod_{k=1}^{j+1}(r+k)}.$$
Every derivative of $U$ is positive on $[0,R)$ by induction on the last equation. Taylor remainders keep the partial sums bounded by $U$ there. Their radius is therefore at least $R$. Analytic continuation along the real interval identifies the sum, and $W$ diverges at $R$. CHECKED. With $K=1-1/H$, differentiation gives $DK=W-rK$ and $(1-K)DU=KU$, yielding the recursion. At $r=1$ it recovers $-\log(1-v)$.

## Limits

This gives lower bounds without a uniform endpoint error. Positivity for an unrelated quantile must be proved anew. CHECKED by [exact series composition](../work/2026-12-25/b20/finite-checks.py) for $r=1/3,3/5,1,2,7/2$ through degree 14 after removing $v^r$. The Li inverse problem uses only the leading logarithmic layers of the expansion, where strict positivity prevents loss of a coefficient.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. The Wilson energy distribution has no supplied gamma quantile representation with a scale-independent shape.
