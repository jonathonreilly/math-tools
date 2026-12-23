---
name: Grounded test field for prescribed and excluded sets
does: Convert excluded sites into a quantitative reduction of Green energy.
use_when: A Gaussian domination estimate allows signed sources where the event fixes a field to zero.
kind: bound
field: Potts model and potential theory
status: proved
checked: CHECKED by Codex — rederived the hitting correction and rational energy improvement by capacity duality.
source: https://hexagonmath.org/2612.05719v1 — §4 on absorption at a path and §6 on grounding at excluded sites
found: 2026-12-22
---

## Statement

PROVED. Let $P$ be simple random walk on $\mathbb Z^d$, $d\ge3$, $G=\sum_{j\ge0}P^j$. For nonempty finite $A$, $N=|A|$, $U=A^c$, $K$ the pre-hit Green kernel on $U$ extended by zero, assume $0\le f\le g=1_U P1_A$. Set $H=P_{AU}Kf$ on $A$, $W=f-H$. Then $GW=Kf$, $\sum W\ge0$, and $W$ minimizes Green energy among extensions of $f|_U$. Moreover
$$x=\langle f,Kf\rangle/N\le y/(1+y),\qquad y=\langle f,Gf\rangle/N.$$

## Why it works

CHECKED. Decompose visits at first hit. $H$ is the absorbed mass, and $GW$ vanishes on $A$, yielding orthogonality and $\|H\|_G^2=N(y-x)$. The equilibrium charge $e=(I-P)1_A+g-P_{AU}Kg$ is supported on $A$ with potential one there. Its energy equals its mass $N-\langle1_A,P1_A\rangle-\langle g,Kg\rangle\le N(1-x)$. But $\langle H,Ge\rangle=\langle g,Kf\rangle\ge Nx$. Cauchy gives $x^2\le(y-x)(1-x)$, which rearranges to the claim.

## Limits

The projection works for general finite sources. The rational gain uses the domination by entrance flux. An event specifying only positive sites need not allow the negative compensator. I did not verify the full Potts parameter table.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Untested. For a prescribed loop use a compensating field on a set with known zero response. First test whether the event really fixes that response. The Green inequality itself is Abelian and supplies no mass. The three-dimensional three-state Potts transition is a natural stress test.
