---
name: Recovering divisor multiplicities from logarithmic limits
does: Pass from convergence in volume of scaled log moduli to exact asymptotic orders at fixed rational divisors.
use_when: A change of chart introduces common factors whose cancellations change the leading degree.
kind: rigidity
field: Algebraic dynamics
status: proved
checked: Codex checked the support squeeze and the resultant multiplicity, including nonmonic divisors
source: https://hexagonmath.org/2612.05932v1 Lemmas 3.2 and 5.2, equation (3.4), pp. 9–10 and 18–19
found: 2026-12-22
---

## Statement

PROVED. Let $M_j>0$ tend to infinity and $P_j\in\mathbb Z[x_1,\ldots,x_d]\setminus\{0\}$ in fixed dimension have degree $O(M_j)$. Assume $M_j^{-1}\log|P_j|$ converges locally in complex Lebesgue measure to an almost everywhere finite function. Then $M_j^{-1}\operatorname{Newt}(P_j)$ converges in Hausdorff distance, and for every fixed nonconstant irreducible $J\in\mathbb Q[x_1,\ldots,x_d]$, $M_j^{-1}\operatorname{ord}_J P_j$ converges. Both limits are determined by the function.

## Why it works

Factor in one coordinate. A root contributes angular Fourier coefficients of size at most $1/m$ at frequency $m$, with radial damping. An angular or log-radius shift $\eta$ gives squared $L^2$ change $O(\sum m^{-2}\min(1,m\eta)^2)=O(\eta)$ per root. Summation and compactness give convergence of normalized angular means $M(u)$ on every log-radius torus. Integral vertex coefficients and Jensen give the Newton support as a lower bound for the mean. The upper error is at most $\log\|P_j\|_1=O(M_j)$ by coefficient bounds. Hence the limiting support in direction $w$ is $\lim_{t\to\infty}M(tw)/t$.

CHECKED. Take a primitive integral representative of $J$, with degree $b>0$ in $x$ and leading coefficient $A(z)$ in the other variables. Form $R_j(s,z)=\operatorname{Res}_x(J-s,P_j)$. Its log limit is the sum on the $b$ local inverse branches plus the limit of $(\deg_xP_j/M_j)\log|A|$, off a null set. Degree remains $O(M_j)$. Each factor $J$ contributes $A^b s^b$, and the remaining resultant is nonzero at $s=0$ over $\mathbb Q(z)$. Thus the minimum s-coordinate of the new polytope divided by $b$ gives the order.

## Limits

Integrality matters. The polynomials $x^j+e^{-j^2}$ and $x^j$ have the same scaled log limit in measure at $M_j=j$ but different normalized orders at zero. I did not audit the full birational growth theorem or arithmetic content correction.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. Open for integer character truncations with a fixed removable factor. First check the denominator clearing cost and whether the number of variables stays fixed. Raw Wilson fugacity polynomials in one variable per face fail the latter test.
