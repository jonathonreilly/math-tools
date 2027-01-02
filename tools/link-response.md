---
name: Reducing a Wilson trace defect to projected single-link forces
does: Bound an entire four-axis doubling defect by a sum of squared conditional Fisher lengths for individual links.
use_when: A global purity estimate is out of reach but the remote response to changing one link may be accessible.
kind: decay-and-gaps
field: Lattice gauge theory and information theory
status: conditional
checked: CHECKED the finite-volume reduction, gauge coordinates and score formula by hand. Lean checked the coordinate counts, event inequality and budget algebra. The physical estimate is open.
source: https://hexagonmath.org/2612.09449v1 Lemmas 3 and 6 motivate the comparison. Local derivation in this entry, channel-length.md, patch-information.md and work/FisherBudget.lean.
found: 2026-12-29
---

## Statement

CHECKED finite-volume reduction, separate from the paper. Use a periodic four-dimensional SU(2) lattice with normalized Haar links, weight $\exp(\beta\sum_p\operatorname{tr}U_p/2)$ and finite $\beta>0$ at all sizes. A constant action offset per plaquette cancels. Take even $D\ge4$, and let $z_j$ be log partition functions with $j$ sides doubled from $D$ to $2D$. For $0\le j<4$, take opposite spatial slices $X,Y$ normal to the next short side, separated by $D/2$ in the $j$th box. Their spatial volume is $V_j=2^jD^3$.

Use the gauge coordinates below to reveal $Y$ in $6V_j$ scalars, always conditioning on the earlier values $B$. At scalar $k$ vary its value $t$ over its full angular interval, keeping $B$ fixed. Under the resulting conditional Wilson law write
$$
 F_{jk}(t)=\frac\beta2\sum_{p\ni e(k)}\partial_t\operatorname{tr}U_p,\quad
 L_{jk}(B)=\int\sqrt{\operatorname{Var}_{B,t}\big(\mathbb E_{B,t}[F_{jk}(t)\mid X]\big)}\,dt,\quad
 S_j=\sum_{k=1}^{6V_j}\mathbb E_B L_{jk}(B)^2 .
$$
The link $e(k)$ is the only one changed in the chosen slice representative. All later variables and the off-slice links are integrated in the conditional law. Then
$$
 16z_0-z_4\le(8S_0+4S_1+2S_2+S_3)/4 .
$$
In particular $25(8S_0+4S_1+2S_2+S_3)\le1$ suffices. It suffices for the mean of $\mathbb E_B L_{jk}^2$ over $k$ in each box to be at most $1/(4800D^3)$.

## Why it works

CHECKED. Fix a spanning tree on $Y$. The spatial graph has $3V_j$ positive links. Tree gauge leaves $3V_j-(V_j-1)=2V_j+1$ based holonomies. Under reference Haar measure these are independent Haar given the tree, by left and right multiplication. Gauge changes at vertices of $Y$ leave $X$ alone and extend to a change of integration variables on incident temporal links. Thus the conditional law of $X$ is independent of tree data once the holonomies are specified, and invariant under common conjugation of the holonomies.

For each holonomy write $(\cos\alpha,\sin\alpha\,n)$ as a unit quaternion. Align axis one with the north pole and axis two with the zero-azimuth half-plane. Outside a Haar null set of central or collinear pairs this removes exactly three angular coordinates. Reveal $\alpha_1,\alpha_2$, the angle between the first axes, then the three spherical coordinates of each further holonomy in this frame. Use $[0,\pi]$ for class and polar angles, $[0,2\pi]$ for azimuth. Reference factors are proportional to $\sin^2\alpha\,d\alpha$ and $\sin\theta\,d\theta\,d\phi$ with the first axis and the second azimuth integrated out. This follows by first rotating the independent uniform axes into the frame of the first pair. The removed variables convey no information about $X$ given the recorded ones. In these representatives varying one revealed coordinate changes just one non-tree link.

Let $p_t(x)$ be the conditional density of $X$ given $B,t$. The single-coordinate Haar factor cancels in normalization. Smoothness and compactness at fixed lattice and coupling allow differentiation under the remaining integrals, with continuous versions at chart endpoints. Differentiating numerator and denominator gives
$$
 \partial_t\log p_t(x)=\mathbb E_{B,t}[F_{jk}\mid X=x]-\mathbb E_{B,t}F_{jk}.
$$
Only six plaquettes touch the link. Hence [channel-length](channel-length.md) and the chain rule give $8 I(X;Y)\le S_j$. In the reflection-symmetric transfer representation, splitting the periodic lattice between these slices gives two identical half-kernels. The spatial action is split equally at each end. Thus [patch-information](patch-information.md) gives $2z_j-z_{j+1}\le2 I(X;Y)$. Telescope the four estimates. The weighted coordinate count is $192D^3$. See the [Lean arithmetic](../work/2026-12-27/b09/FisherBudget.lean) and log.

## Limits

The direct bound $|F_{jk}|\le6\beta$ loses the required power of $D$. The input is suppression of the force after conditional expectation onto the far slice, averaged over prefixes. There is no license to replace the projected variance by an unconditioned covariance of one observable. The proof needs joint control across all reveals, including late ones. Different trees and orders can give different sums. Much of the reduction also works for an abelian theory.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, first test for the full trace, open. Choose two plaquettes meeting only at their base, put their two three-edge paths into the tree and use the closers as the first two holonomies. The third scalar is the relative angle. For a far event $A$, for instance a threshold on the trace of a product of transported loops, evaluate its probability at two angles with the two class angles pinned. Four times the squared probability difference lower-bounds $L_{j3}^2$. Sum such lower bounds with the actual prefix laws and rectangle weights. A total above $1/25$ rules out that choice of tree, order and length certificate at this size. A failure of the stronger equal allowance alone leaves the total test open.
- CHECKED distinction. Coincident gauge rotations leave the relative angle unchanged. Rotating only one axis can vary its cosine from $-1$ to $1$ at fixed separate traces. U(1) has no such coordinate. This identifies where to look for a group-dependent cancellation. It does not show that the other coordinates, including class angles, satisfy the budget.
