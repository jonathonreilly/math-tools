---
name: Regularized boundary flux on triangular digit cells
does: Turn a weighted two-variable telescoping certificate into finite differences including the extra carry row.
use_when: The shifted rational certificate has a pole just outside the binomial support.
kind: algebraic
field: Hypergeometric sums and congruences
status: proved
checked: Codex checked the regularized face, orientation and odd corner
source: https://hexagonmath.org/2612.08028v1 §12 A two-dimensional WZ certificate and Arbitrary test functions on the coarse digit cells
found: 2026-12-26
---

## Statement

**PROVED** (exact flux step). For \(n\ge1,\ D=\{(a,b)\in\mathbb Z_{\ge0}^2:2a+b\le n\}\) put
\[
 W=\binom na^2\binom n{a+b}\binom{n-a}{a+b}\binom{n+b}b,\quad
 d=n-2a-b+1,\quad X_i=WQ_i/d\quad(i=a,b).
\]
Use rational polynomials \(Q_i\) with \(Q_a(0,b)=0,\ Q_b(a,0)=a^4/3\) and on \(2a+b=n+1\),
\(Q_b=-Q_a=a^2(a+b)^2/3\). Evaluate there by canceling \(\binom{n-a}{a+b}/d=\binom{n-a}{a+b-1}/(a+b)\) before substitution. Set flux zero on \(2a+b=n+2\). Suppose a profile satisfies \(WF=\sum_i[X_i(y+e_i)-X_i(y)]\) on \(D\), where \(e_i\) are coordinate steps. Let \(m=\lfloor(n+1)/2\rfloor,\ b_a=n+1-2a,\ Y_a=X_b(a,b_a)\), and
\[
 L_a=\frac{a^2(n-a+1)}3\binom na^2\binom n{a-1}\binom{n-a}{a-1}.
\]
For arbitrary rational \(u\) on \(D\) and \((a,-1),1\le a\le m\),
\[
\begin{aligned}
 \sum_D WFu+\sum_{a=1}^m L_a u(a,-1)
 &=\sum_{i\in\{a,b\}}\sum_{y\in D:\,y-e_i\in D}X_i(y)[u(y-e_i)-u(y)]\\
 &+\sum_{a=1}^{\lfloor n/2\rfloor}\{L_a[u(a,-1)-u(a,0)]\\
 &\qquad+Y_a[u(a,b_a-1)-u(a-1,b_a)]\}\\
 &+1_{n\ {\rm odd}}L_m[u(m,-1)-u(m-1,0)] .
\end{aligned}
\]
In the first sum \(i\) runs over the two directions.

## Why it works

**CHECKED** Group contributions at their common target. On the sloped face the two incoming coefficients are opposite after cancellation, but carry different source values. At \(b=0\) the regularized \(X_b(a,0)\) equals \(L_a\) by the adjacent-binomial ratio. For odd \(n\), the last target \((m,0)\) has only the incoming \(a\)-edge, of weight \(-L_m\). The extra digit row cancels exactly the remaining loss for constant tests.

## Limits

The rational identity must extend by cancellation at boundary sources. Reducing an uncanceled denominator modulo a prime is unsafe. The paper constructs a profile for the two-dimensional sporadic sequence after a four-sector expansion. I did not verify its whole polynomial identity, the scalar branch or the higher precision computations.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). In a representation sum, check a proposed discrete divergence at the smallest degenerate triangle before discarding boundary terms. A nonzero unmatched flux would kill that cancellation. No concrete Wilson certificate known.
