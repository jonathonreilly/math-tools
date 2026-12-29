---
name: Boundary pulses as comparison minors
does: Control extrapolation on a leading singular subspace using later boundary inputs in place of tiny singular values.
use_when: Ordered one-dimensional parabolic evolution preserves positivity of all sorted minors.
kind: comparison
field: Parabolic control
status: proved
checked: Codex checked signs in the complementary minor identity and the integration step.
source: https://hexagonmath.org/2612.07583v1 §3.1–3.4, ordered chamber, pulse comparison and sampling
found: 2026-12-28
---

## Statement

PROVED — Let $U$ be the Dirichlet evolution on $(0,1)$ from $t_0$ to $t>t_0$ for $u_t=u_{xx}+V(t,x)u$ with bounded real measurable $V$. Let $E_k$ be the span of its first $k\ge1$ left singular functions, using continuous interior representatives. Drive the same equation from zero by $k$ smooth nonnegative nonzero right boundary traces in strictly ordered disjoint time windows compactly inside $(t_0,t)$, with left trace zero. Denote their final columns by $B_j$. For ordered $X=(x_1,\ldots,x_k)$ in an interior interval $I$ put $D_B(X)=\det(B_j(x_i))$. For $\sup I<x<1$, replace $x_i$ by $x$ and sort to get $X_i(x)$. Then
$$D_B(X)>0,\qquad |v(x)|D_B(X)\le\sum_i |v(x_i)|D_B(X_i(x))\quad(v\in E_k).$$

## Why it works

PROVED — Antisymmetrizing the tensor heat equation gives the sorted kernel determinant as a positive Dirichlet kernel in the ordered chamber. Boundary columns appended in time order preserve positivity by induction since only the newest trace contributes on the right wall. The positive leading right singular wedge gives the left determinant as a positive integral of initial minors.

CHECKED — With common rows $R$ and columns $A$, add rows $a<c$ and columns $b<d$. In sorted notation the cross difference of the four enlarged minors is $D(R,A)D(Rac,Abd)\ge0$ by a Schur complement. The insertion signs occur in the same product on both sides. Thus the ratio for moving one row right increases as columns move later. Replace from the last column backward, clear denominators and integrate against the positive wedge. Cramer's rule gives the estimate with row permutations removed by absolute values.

## Limits

For integrated minors maximized over subsets of $2N$ pulses, $d_{2N}\ge e^{-CN^2}$ and $d_{N-1}\le e^{CN^2}$ imply some adjacent ratio $d_{k-1}/d_k\le e^{2CN}$ with $N\le k\le2N$ by telescoping. I did not audit the pulse lower bound or the higher-dimensional moving-tube estimates. General positive kernels need not have positive minors.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Open only for an ordered radial reduction. Test a two-by-two sorted minor first, then a three-by-three one after integrating a shared link. Any negative minor kills that ordering. Full SU(2) boundary configurations have no evident compatible total order, and exponential interpolation cost would require separate damping.
