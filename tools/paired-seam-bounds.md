---
name: Bounding an odd component by paired rectangles
does: Convert local overlap ratios on a path and its reflection into an upper bound on the odd component at the endpoint.
use_when: A signed mixed response is large on one square but can cancel against its reflected partner.
kind: decay-and-gaps
field: Transfer operators and statistical mechanics
status: conditional
checked: CHECKED by Codex by hand with scalar kernel checks in work/Seam.lean, work/FirstStep.lean and work/SeamNumbers.lean
source: Local derivation in work/transfer.md §§1–4 building on LANE rows 2272 and 2288. Inspired by https://hexagonmath.org/2612.08100v1 §3 and https://hexagonmath.org/2612.08012v1 Appendix C.2
found: 2026-12-26
---

## Statement

CHECKED hand argument, new application here. Neither paper states this criterion. Let $S$ be an orthogonal involution on a real Hilbert space, $u_j$ unit vectors for $0\le j\le N$, $Su_0=u_0$, $p_j=\sqrt{\langle u_j,Su_j\rangle}>0$. Write
$$
a_j=\langle u_{j+1},u_j\rangle>0,\qquad
b_j=\langle u_{j+1},Su_j\rangle/(p_{j+1}p_j).
$$
Suppose $\delta_j\ge\max(0,b_j-a_j)$. Choose nonnegative $U_j$ with $U_0=0$ and
$$
U_j\le a_j U_{j+1},\qquad
\delta_j\le a_j(U_{j+1}^2+U_j^2)-2U_{j+1}U_j.
$$
Then $1-p_N^2\le2U_N^2$. For two steps it suffices to have $a_j\ge4/5$ and $\delta_j=1/24500$ admissible on each. Then $U_1=1/140,U_2=1/56$ work and $-\log p_2^2\le1/1500$.

An alternative using ratios is $b_0/a_0\le1+1/19600$ on the first step, then $a_1\ge4/5$ and $b_1/a_1\le1+1/24500$ on the second. No quantitative lower bound on $a_0$ is needed in this version.

## Why it works

Let $x_j=\|(I-S)u_j/2\|$. On one step abbreviate $x=x_{j+1},y=x_j,p=p_{j+1},q=p_j$. Then $p^2=1-2x^2$, $q^2=1-2y^2$. Cauchy on the odd components gives $a-bpq\le2xy$. Since $pq\le1-x^2-y^2$ and $b\le a+\delta$, we get $a(x^2+y^2)-2xy\le\delta$. At $x>U_{j+1}$ and $0\le y\le U_j$ this quadratic strictly exceeds its value at the proposed bounds. Induct. Equivalently choose $U_{j+1}=(U_j+\sqrt{(1-a_j^2)U_j^2+a_j\delta_j})/a_j$.

At the first step $b_0/a_0=1/p_1$ exactly, because $Su_0=u_0$. Thus $x_1^2\le 1-p_1\le b_0/a_0-1$. On the next step $a_1\le1$ gives $b_1-a_1\le1/24500$ under the ratio condition, and the original quadratic applies.

If $u(s)=V(s)/\|V(s)\|$, $V(1-s)=SV(s)$ and $Z(s,t)=\langle V(s),V(t)\rangle$ is positive and smooth, let $D_j,E_j$ integrate $\partial_s\partial_t\log Z$ over $I_j\times I_j$ and $I_j\times(1-I_j)$, respectively, on adjacent parameter intervals going from $1/2$ toward zero. Then $a_j=e^{-D_j/2}$ and $b_j=e^{E_j/2}$. The relevant difference is $a_j(e^{(D_j+E_j)/2}-1)_+$. A path wholly in the fixed space can turn substantially while paying zero.

## Limits

The endpoint ratio might already contain the target if one computes $b_j$ from partition values. Estimate the mixed responses independently. Small $a_j$ amplifies prior errors and no sign of $E_j$ is assumed. [Derivation and test cases](../work/2026-12-26/b04/transfer.md). The kernel checks the scalar propagation under its displayed premises. It does not prove the integral representation, Hilbert-space Cauchy inequality or logarithm estimate.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open. Normalize the two dressed replica seams, use the swap involution and test $[1/4,1/2]$ then $[0,1/4]$ in each rectangular doubling. Reject the budget (3) in the note if the first paired mass exceeds $2\log(1+1/19600)$. A product of independent transverse channels can violate it. No cutoff-uniform Wilson estimate follows here.
