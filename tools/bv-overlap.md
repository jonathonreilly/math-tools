---
name: Separating bulk and boundary in the BV norm
does: Reconstructs the integral and variation terms separately from their sum using extreme points.
use_when: Disjoint supports can still have cancelling jumps on a common boundary.
kind: rigidity
field: Geometric functional analysis
status: proved
checked: CHECKED vector overlap limit and both exhaustion bounds by hand.
source: https://hexagonmath.org/2612.05756v1 §§1–2, recovery theorem and overlap and order lemmas
found: 2026-12-22
---

## Statement

PROVED. On real $BV(\mathbb R^n)$, $n\ge1$, set $N(u)=\|u\|_1+|Du|(\mathbb R^n)$ with Euclidean variation. Let $\mathcal E$ be the extreme points of the closed unit ball. Define
$$H(u,v)=\lim_{t\to\infty}\left[N(u)+tN(v)-\tfrac12(N(u+tv)+N(u-tv))\right],$$
$e^\perp=\{g\in\mathcal E:H(g,e)=0\}$ and $e\preceq f$ if $f^\perp\subseteq e^\perp$. Then
$$\|u\|_1=\sup_{e\in\mathcal E}\inf_{f\in\mathcal E,\ e\preceq f} H(u,f).$$

## Why it works

CHECKED. For vector measures decompose $\mu=h|\nu|+\mu_s$ and write $\nu=\theta|\nu|$. The singular part cancels. The residual integrand $|h|+t-(|h+t\theta|+|h-t\theta|)/2$ lies between zero and $|h|$ and tends to $|h|$. Thus against $v=c1_A$, $c\ne0$, the overlap is $\int_A|u|+|Du|(\partial^*A)$ by the BV structure theorem.

CITED. Extreme points are signed normalized indicators of indecomposable finite-perimeter sets of finite positive volume. PROVED. The preorder detects inclusion modulo null sets. For nested supports use the density-half criterion at common reduced boundaries. In the converse direction remove an open finite-perimeter neighborhood of the larger candidate's reduced boundary of volume below the positive set difference. An indecomposable component of what remains separates the two tests.

CHECKED. Use growing balls for the lower bound. For an upper bound enlarge any extreme support by a sufficiently large overlapping ball. Their union stays indecomposable and the reduced boundary escapes the ball. The extra variation tends to zero.

## Limits

ARGUED. The order of the arguments matters. I did not rebuild the CITED geometric measure results or the subsequent full isometry classification.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct use. A surface error growing with the number of boundary plaquettes cannot be removed by exhaustion of a fixed finite measure.
