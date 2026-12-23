---
name: Free energy bounds from sequential orbit entropies
does: Convert a partial record of relative holonomies into upper and lower bounds for a partition ratio.
use_when: Two actions share a reference measure and a large gauge symmetry survives each previous observation.
kind: comparison
field: Lattice gauge theory
status: proved
checked: Codex checked the conditional likelihood and the signed remainder on the doubled Wilson box
source: https://github.com/zetareticula/yang-mills-vortex/blob/fdc6b11820e2231b6867542af7237f13d4c76e4f/release/yang-mills-v35-r16-flat.tex TeX lines 14814–14842 and 15179–15214, Reduction C
found: 2026-12-22
---

## Statement

PROVED in the graft setting. CHECKED abstract version. On a standard Borel space let $P_1=e^{-A}P_0/Z$ for a bounded real $A$, $P_0$ a probability and $Z=E_0e^{-A}$. Observe a finite list $X_j$. At each fixed history $X_{<j}$, suppose the two conditional laws are mixtures of the same probability kernel $K_j(h,dx)$ supported on $H_j(x)=h$, with mixing laws $\mu_i^j$ equal to the conditional laws of $H_j(X_j)$. All maps and kernels must be measurable, and may use that history. Write $B_i=\sum_j E_i D(\mu_i^j\|\mu_{1-i}^j)$, with natural-log relative entropy. Then
$$
 E_1 A+B_1\ \le -\log Z\ \le E_0 A-B_0 .
$$
Each slack equals the mean remaining relative entropy of the full conditional laws given the complete $X$-record, in the corresponding direction.

## Why it works

For compact group actions the shared kernel is orbit Haar if both laws are invariant under the group preserving the history and the label separates orbits. On a link graph collapse pinned vertices to a root for gauge fixing, gauge away a spanning forest and record cycle products, modulo simultaneous conjugation per unpinned component. A forest after collapse has zero cost. CHECKED. The likelihood of a mixture is the mixing likelihood evaluated at $H_j$, since the fibers are disjoint. Apply the entropy chain rule to the observed variables and then to the remaining variables. Substitute $D(P_0\|P_1)=E_0A+\log Z$ and its reverse.

## Limits

Use the full past, even when pricing a compressed next label. Unconditional invariance can be destroyed by a previous observation. Without shared kernels, compression still gives inequalities by data processing, with extra slack. The paper does not establish the needed uniform entropy lower bounds. I did not check all claimed symmetries of its blocking map.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. Open. Identify 16 independent periodic $D^4$ boxes with the orthants of $(2D)^4$ by link origin and direction, keeping the same product Haar. Let $P_0$ be the product Wilson law and $A=S_{2D}-\sum S_D$ the change from rewiring wrapping links. Then $-\log Z=\Phi_2$. To prove the upper bound use **forward** $B_0$. Joint gauge invariance only holds for transformations compatible with both wirings, so begin with the identity label. Test whether the omitted conditional entropy exceeds $1/100$ on even one seam. The [seam calculation](seam-frames.md) rules out the old orbit record under this identification. For a relative record $R$, the exact slack is $E_0\log E_0[e^{-(A-E_0[A\mid R])}\mid R]$. It is at most $E_0[\operatorname{osc}(A\mid R)^2]/8$ using conditional essential ranges. Indeed the log moment has zero initial value and derivative, and second derivative bounded by one quarter of the squared range by tilted variance. This only prices the error. A usable lower estimate for $B_0$ must avoid importing the unknown normalizer.
