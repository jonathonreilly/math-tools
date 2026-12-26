---
name: Joint plaquette tails from convolution order
does: Control arbitrary marked faces in a Wilson measure with a cost per face independent of the volume.
use_when: A pointwise cancellation leaves powers of the local action, or large connected regions of high action must be discarded in a pressure comparison.
kind: concentration
field: Lattice gauge theory
status: claimed
checked: CHECKED by scan author only for the local polynomial identities and rational walk constants in Lean 4.37.1. Hand argument unreviewed.
source: [Scan derivation §§1–5](../work/2026-12-25/b08/wilson-packets.md) prompted by https://arxiv.org/pdf/2612.40498v1 Appendix D, PDF pp. 46–47. The lattice argument is the scan author's.
found: 2026-12-26
---

## Statement

ARGUED. Use the periodic four-dimensional SU(2) Wilson measure of integer side $D\ge3$ with Haar probability per positive link and weight $\exp(-\beta\sum_p d_p)$, $\beta>0$, once per geometric plaquette, $d_p=1-x_p$, $x_p=\frac12\operatorname{Re}\operatorname{tr} U_p$. For arbitrary distinct faces $S$ and $0\le\theta_p<1/2$,
\[
 E e^{\beta\sum_{p\in S}\theta_p d_p}
 \le \prod_{p\in S}(1-2\theta_p)^{-3/4}.
\]
If all faces contain one common direction the product can be replaced by $\prod(1-\theta_p)^{-3/2}$ for $0\le\theta_p<1$. For integers $r_p\ge1$ this implies
\[
 E\prod_{p\in S} d_p^{r_p}\ \le\
 \prod_{p\in S}2^{3/4}\left({4r_p\over e\beta}\right)^{r_p}.
\]

## Why it works

ARGUED. For central convolution $C_b$ with $e^{-b(1-x)}$ on SU(2), write $a(b)$ for its scalar integral. On the dimension-$n$ modes the eigenvalue is $a(b)I_n(b)/I_1(b)$ by the character sine formula. This normalized Bessel ratio is nondecreasing in $b$ since each successive quotient $I_{j+1}/I_j$ is the mean of $x$ under the density proportional to $e^{bx}(1-x^2)^{j-1/2}$ on $[-1,1]$, with derivative a variance. Also $b^{3/2}a(b)$ increases by substituting $u=b(1-x)$ into the Haar integral. Hence $0\le C_c\le (b/c)^{3/2}C_b$ in quadratic-form order for $0<c\le b$.

Take the common direction as time. Lower couplings on marked temporal faces to $\beta(1-\theta_p)$. Tensor the convolution inequalities within each step, compress to vertex gauge invariants by integrating temporal links, and sandwich by the square root of the spatial weight. This gives $0\le T_t\le A_t T$ with $T$ the original transfer and $A_t$ the product of the factors on the slice. CITED Schatten Hölder and eigenvalue min–max give
\[
 |\operatorname{Tr}\prod T_t|\le\prod(\operatorname{Tr}T_t^D)^{1/D}
 \le(\prod A_t)\operatorname{Tr}T^D .
\]
This proves the common-direction comparison. For each of the four directions double the tilts on containing faces and set the others to zero. The geometric mean of the four integrands is the required one since each face is counted twice. Apply ordinary Hölder. To get powers use $u^r e^{-\beta u/4}\le(4r/(e\beta))^r$.

## Limits

The reference action must give the same positive transfer at every time. Matrix factors after changing the couplings may fail to commute. Multiplication of their order inequalities would be invalid. In the general estimate the tilt range shrinks by two. CHECKED by hand in §5 of the derivation, U(1) has the same bounds with smaller exponents $1$ and $1/2$. This step cannot distinguish the two gauge groups.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, open beyond a reduction. Remove configurations having any link-connected set of $m\ge\lceil8\log D/\log4\rceil$ faces with mean $\beta d_p\ge32$. A rooted tree traversal gives at most $6D^4 400^{m-1}$ such sets. The exponential bound costs $(2^{3/4}e^{-8})^m$ each, so the removed fraction is at most $8D^{-4}$. Thus the original defect is at most the restricted defect plus $128/(D^4-8)$. The [flat-sign test in §5](../work/2026-12-25/b08/wilson-packets.md) kills any implication from the tail bound alone. Check the unmarked holonomy term first.
