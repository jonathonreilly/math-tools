---
name: Shared random bisector for two lines
does: Round any two-atom law of lines to an equivariant random projection with optimal expected trace distance.
use_when: The same randomness must work for all inputs and the bisector is singular at orthogonal pairs.
kind: construction
field: Metric geometry of projections
status: proved
checked: CHECKED the optimal coupling reduction and survival endpoints by hand. The global angular inequality and sharp lower bound were not independently verified.
source: https://hexagonmath.org/2612.09696v1 §§2–3, Theorem on lines
found: 2026-12-29
---

## Statement

PROVED. On a complex Hilbert space of dimension at least two, let $\mu$ range over laws on at most two rank-one orthogonal projections. Distance between projections is trace norm and between laws is $W_1$ for that cost. Among rules using common randomness, fixing point masses and intertwining unitary conjugation almost surely for each input and unitary, with arbitrary finite-rank projection outputs, the least $L$ in
$\mathbb E\|Q(\mu)-Q(\nu)\|_1\le L W_1(\mu,\nu)$
is $L=(1-e^{-\pi/4}/2)^{-1}$.

For equal masses let $t=\arccos|\langle x,y\rangle|$ for spanning unit vectors. Output the top line of $P+R$ with probability
$$L\begin{cases}1-e^{t-\pi/4}/2&t\le\pi/4,\\\cos(t)/\sqrt2&t>\pi/4,\end{cases}$$
and zero otherwise. Use one shared uniform threshold. At orthogonality always return zero.

## Why it works

For heavier mass $(1+a)/2$ first return the heavy atom if a second shared uniform lies below $a$, otherwise use the equal pair. CHECKED. For any metric and cost $d^p$, $1\le p<\infty$, this decomposition preserves the integral of optimal costs exactly. For excesses $a\ge b$ the heavy-to-heavy mass in a coupling ranges from $(a+b)/2$ to $(1+b)/2$. The two matchings on the common equal-pair portion realize those endpoints. The cost is affine, so one is optimal.

The survival probability goes from one to zero, with matching derivatives at $\pi/4$. For survival probabilities $s\ge s'$ the output distance averages to $s-s'+s'\|A-A'\|_1$ for bisectors $A,A'$. The paper controls this expression by the cheaper matching. Its lower bound exploits symmetries fixing each realized output.

## Limits

Requiring rank one at every input invalidates the construction. Equivariance in law alone is weaker than the condition here.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Failed as a vacuum selector. Two orthogonal candidate vacua give zero, losing the state that must survive. For signed phase comparisons the absolute inner product also discards phase.
