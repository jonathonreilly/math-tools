---
name: Lifting a factorization one coefficient ahead
does: Force all power series with two prescribed coefficients to split by tuning the next obstruction with a syzygy.
use_when: The constant factors are not coprime but the first coefficient has a smaller valuation than half their product.
kind: algebraic
field: Commutative algebra
status: proved
checked: CHECKED by hand the first nonlinear lift and later linear corrections. The converse classification was not checked.
source: https://github.com/lfalive/math-papers/blob/25dc1ff66065e4825174b8f8cdf7b82e1fd06e08/paper/class-two-sums/paper.pdf Theorem 7A, pp. 26–27
found: 2026-12-28
---

## Statement

PROVED in $\mathbb Z[\sqrt{-5}]$, CHECKED here for a Dedekind domain $R$. Let $a,b\ne0$ have $(a,b)=\mathfrak p^d$ for a nonzero prime, $v_{\mathfrak p}(a)=d\ge1$, $v_{\mathfrak p}(b)>d$. For every $u$ with $v_{\mathfrak p}(u)=d$ and arbitrary higher coefficients in $R$, $ab+uX+\cdots=FG$ in $R[[X]]$ with constants $a,b$.

## Why it works

CHECKED. Pick $\xi\in\mathfrak p^{-d}\setminus\mathfrak p^{1-d}$. Then $(x,y)=(a\xi,-b\xi)$ is integral, $x$ is a local unit and $y\in\mathfrak p$. Solve $bF_1+aG_1=u$, forcing $G_1$ a unit locally. Add $t(x,y)$ to this pair. Match $(F_1+tx)(G_1+ty)$ to the second coefficient modulo $\mathfrak p^d$ by the nonzero linear slope modulo $\mathfrak p$ and successive lifts (the quadratic error at step $j$ lies in $\mathfrak p^{2j}$). Thus the degree-two equation is soluble. At degree $n\ge2$, varying its solution the same way changes the known product sum at $n+1$ by $t(xG_1+yF_1)$, a unit multiple modulo $\mathfrak p^d$. Repeat.

## Limits

CHECKED. Equal valuations can kill the unit slope. Over the integers the series 4 + 2X + X² cannot have both constants 2 since the linear terms must sum to one and have odd product.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No use seen. Formal lifts provide no estimates of a physical correlation length.
