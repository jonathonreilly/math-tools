---
name: A tunable majorant for a derivative after characteristic averaging
does: Replace a degree-dependent derivative loss by a small constant uniform in the truncation.
use_when: Formal recursion is triangular in a weighted degree but a mixed derivative is critical for convergence.
kind: bound
field: Analytic PDE and Finsler geometry
status: proved
checked: CHECKED the characteristic inverse, all three operator bounds and the bootstrap logic by hand. Did not rederive the Ricci tensor.
source: https://arxiv.org/pdf/2612.40036 §§4–6, (70)–(75), (82)–(88), (104)–(107) and Lemmas 6.2–6.4, pp. 10–16
found: 2026-12-26
---

## Statement

PROVED. For formal series $f=\sum f_{ij}t^is^j$, $A>1$, use the truncation norm
$$\|f\|_{N,r}=\sum_{n=0}^N r^n\max_{i+j=n}\frac{|f_{ij}|}{\binom ni A^i},\qquad r\ge0.$$
Set $If=\int_0^1 f(\tau t,s+(1-\tau)t)\,d\tau$ termwise. Then $I(1+t(\partial_t-\partial_s))f=f$,
$$\|If\|\le\|f\|,\qquad \|t\partial_s If\|\le(A-1)^{-1}\|f\|.$$
For $Jf=\int_0^1 f(t,\tau s)d\tau$ or $\int_0^1\tau^2 f(t,\tau^2s)d\tau$, one also has $\|st(\partial_t-\partial_s)Jf\|\le2r\|f\|$. All norms use the same $N,r$.

## Why it works

CHECKED. Integrate the derivative of $\tau f(\tau t,s+(1-\tau)t)$ for the inverse. Dominate coefficients by the least series $Y(At+s)$ with nonnegative scalar coefficients, which gives submultiplicativity. On this majorant the sheared argument is $s+(1+(A-1)\tau)t$, so
$$t\partial_s IY(At+s)=[Y(At+s)-Y(t+s)]/(A-1).$$
For the first $J$, the two derivatives after multiplying by $st$ give $At[Y(At+s)-Y(At)]$ and $t[Y(At+s)-JY(At+s)]$. Each is dominated by $(At+s)Y(At+s)$. The second $J$ has still smaller monomial multipliers.

PROVED application. Weight $2i+j$ makes $t\partial_s$ strictly raising for the formal solve. Switch to ordinary degree for the estimates and use $A=16$. Recover the differentiated unknowns through these averages. If a common bound $C$ on both truncated norms improves to a strict bound whenever $r\le r_0$, independently of $N$, and holds strictly at zero, continuity prevents a first crossing. Let $N$ increase to get absolute convergence.

## Limits

The derivative must come with the averaging and the factor $t$. Raising $A$ shrinks the domain $A|t|+|s|\le r$. One must check the rest of the system does not spend that gain.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. For two coupled scale parameters one could test whether a differentiated remainder is the image of this same characteristic average. Reject if the coefficient norm for the reverse derivative grows like $A$ and cancels the gain. No such identification with a Wilson flow was found.
