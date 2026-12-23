---
name: Frustrated path decoration with bounded cold coupling
does: Make an effective bond lose strength on cooling while all microscopic couplings have the same absolute size.
use_when: One needs a counterexample to a monotonicity argument for disordered systems.
kind: counterexample
field: Random-bond Ising models
status: proved
checked: Codex derived the three-class law and its cold limit. The interval certificates and infinite-volume criteria were not replayed.
source: https://hexagonmath.org/2612.05760v1 §9 model, decimated coupling proposition and reentrant Gibbs states theorem
found: 2026-12-22
---

## Statement

PROVED. Use zero-field Ising weights $\exp(\beta J_e\sigma_i\sigma_j)$, $\beta>0$, independent signs with $\Pr(J_e=-1)=p\in(0,1/2)$. A unit is a direct edge in parallel with a branch consisting of one connector, two parallel length-$b$ paths, and one connector in series ($b\ge2$). Put $k\ge1$ independent units and two extra terminal edges in series. Define $K$ as half the log ratio of the partition functions at equal and opposite ends.

Write $t=\tanh\beta$, $v=1-2p$, $q=(1-v^b)/2$, $h=\operatorname{artanh}(t^b)$ and $c=\operatorname{artanh}(t^2\tanh(2h))$. Then
$$|\tanh K|=t^2\prod_{i=1}^k Y_i,$$
where independent $Y_i$ take $t,\tanh(\beta+c),\tanh(\beta-c)$ with probabilities $2q(1-q),1-2q(1-q)-r,r$ respectively, and
$$r=(1-q)^2(1-v^3)/2+q^2(1+v^3)/2.$$
Consequently $\lim_{\beta\to\infty}\mathbb E|\tanh K|=(1-2r/3)^k$.

## Why it works

Series multiplies hyperbolic tangents and parallel adds couplings. Disagreeing path signs cancel. When they agree, the direct edge and two connector signs decide whether the branch subtracts or adds. Since $t^2\tanh(2h)<t$ the direct edge fixes the sign. CHECKED with $z=e^{-2\beta}$, $t^2=1-4z+O(z^2)$ and $\tanh(2h)=1-O_b(z^2)$ for fixed $b$. Thus $\beta-c\to(\log 2)/2$ and its hyperbolic tangent tends to $1/3$. Long paths can be nearly invisible at intermediate temperature while retaining a substantial cold cancellation probability.

The paper replaces each square-lattice bond independently by this gadget at $b=1000,k=10,p=9/10000$. It combines a contour bound near the matched temperature with a CITED percolation comparison at low and high temperatures.

## Limits

CHECKED example without numerical certification. Fix $p$ and $k=1$, and compare $t=19/20$ with the cold limit for the same gadget. As $b$ grows, the first expectation tends to $(19/20)^3$ since $c\to0$. The cold limit tends to $5/6$ since $q\to1/2$ and $r\to1/4$. The first number is larger, so all sufficiently long finite paths give a genuine decrease.

The magnitude law alone does not prove reentrance. The phase claim uses sign-conditioned statistics, infinite-volume comparisons and numerical certificates. The limits in $b$ and $\beta$ need not commute. This is a decorated lattice.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, a warning about assuming monotonicity after decimation. A counterexample in quenched sign disorder cannot disprove a statement about the Wilson action. A transfer would need an exact positive representation of the actual coarse weights.
- ARGUED — relevant to the mechanism of reentrance in the ordinary two-dimensional random-bond Ising problem. Removing the decoration removes the proof.
