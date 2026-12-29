---
name: Finite completions of two compressed moments
does: Determine the best possible fourth-trace bounds from a set of open boundary probes without a dimension bound on the full operator.
use_when: Only small compressions of the first two powers and the full square trace can be evaluated.
kind: bound
field: Operator moment problems
status: conditional
checked: CHECKED by Codex through the minimal positive extension, a finite spectral support argument and unrestricted-dimensional extremizers. This extension is by hand.
source: https://hexagonmath.org/2612.07488v1 §3, sharp PSD moment bounds as inspiration only. Derived here for matrix-valued boundary data
found: 2026-12-27
---

## Statement

CHECKED by hand, derived here. Given Hermitian $m\times m$ data $A,B$, $m\ge1$, seek a positive semidefinite Hilbert–Schmidt operator $F$ on any separable complex Hilbert space and an isometry $V:\mathbb C^m\to\mathcal H$ satisfying
$$V^*FV=A,\qquad V^*F^2V=B,\qquad\operatorname{Tr}F^2=1 .$$
Let $A^{\dagger/2}$ denote the square root of the Moore–Penrose inverse when $A\ge0$. Feasibility is equivalent to
$$A\ge0,\quad B\ge A^2,\quad \ker A\subseteq\ker B,\quad
M=A^{\dagger/2}BA^{\dagger/2},\qquad \operatorname{tr}M^2\le1.$$
Write $p_j$ for the decreasing squared eigenvalues of $M$, $\Delta=1-\sum p_j$. Then
$$\sum_j p_j^2\le R=\operatorname{Tr}F^4\le (p_1+\Delta)^2+\sum_{j>1}p_j^2.$$
The lower bound is the exact infimum. The elementary upper bound can be loose. The **exact maximum** is the optimum of this finite polynomial problem with $n=3m^2+1$:
$$
\max\sum_{i=1}^n t_i^4,\qquad t_i\ge0,\quad\sum_i t_i^2=1,\qquad
\sum_{i=1}^n t_i^j z_i z_i^*=M_j\quad(j=0,1,2),
$$
where $M_0=I,M_1=A,M_2=B$, $t_i^0=1$, $z_i\in\mathbb C^m$ may be zero. For one probe use the closed [two-moment formula](slab-envelope.md).

## Why it works

CHECKED. Necessity of the first three conditions follows from positivity and $B-A^2=V^*F(I-VV^*)FV$. For $X=FV A^{\dagger/2}$, $XX^*$ is $F^{1/2}$ times the projection onto the range of $F^{1/2}V$ times $F^{1/2}$. Thus $XX^*\le F$ and $X^*X=M$. Eigenvalue comparison forces the individual squared eigenvalues of $F$ to dominate $p_j$, padding by zeros. The unassigned square mass $\Delta$ gives at most $2p_1\Delta+\Delta^2$ more fourth trace.

Conversely embed the probes in the first $m$ coordinates of $\mathbb C^{2m}$. Set $Y=\binom{A}{\sqrt{B-A^2}}A^{\dagger/2}$, $F_0=YY^*$. Then $F_0V=\binom{A}{\sqrt{B-A^2}}$ by the kernel condition, $Y^*Y=M$. Append $N$ invisible eigenvalues $\sqrt{\Delta/N}$ on extra coordinates. This gives feasibility and fourth trace $\operatorname{tr}M^4+\Delta^2/N$.

For the maximum, in an eigenbasis $e_i$ any completion gives the displayed constraints with $z_i=V^*e_i$. Ignore zero $z_i$ temporarily. Each remaining contribution is a scalar $\|z_i\|^2$ times a triple $(P_i,t_iP_i,t_i^2P_i)$ with $P_i$ a rank-one orthogonal projection. The scalars sum to $m$. Divide by $m$ to get a barycentre in the closed convex hull of those triples. Their compact closure has real affine dimension at most $3m^2-1$ since $\operatorname{tr} P_i=1$. By affine dependence, one may repeatedly eliminate a point from a finite convex combination with more than $3m^2$ terms. Compactness of the resulting finite simplex times the compact closure then also handles the limiting barycentre.

Every chosen point with positive $t$ was an actual eigenbasis point, because only zero can accumulate and positive eigenvalues have finite multiplicity. Merge identical triples. Rescale the selected $z_i$ to represent the new weights. This changes none of the three constraints, and retains at most the original multiplicity of each positive eigenvalue. Put all omitted square mass on **one** extra eigenvalue with $z=0$. Its fourth power is at least the sum of all omitted fourth powers. Conversely the zeroth constraint makes the matrix with rows $z_i^*$ an isometry, so the finite program is realized by a diagonal $F$. The feasible set is compact. This proves equality of the maximum, with no rank assumption on the initial completion.

## Limits

CHECKED. Only the three constraints and positivity are retained. Entrywise kernel signs, locality and fixed symmetry degeneracies are extra data. A finite polynomial formulation need not be cheap to solve. Nearly singular $A$ requires a certified treatment of small modes. The optimization is joint in all probes, so scalar intervals for separately chosen probes may be much weaker.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, open. On each [rectangle](slab-envelope.md) compress $F=T^{D/2}/\sqrt Z$ and $F^2$ to orthonormal loop probes, including a winding probe. A pass follows from $\operatorname{tr}M^4\ge1500/1501$ on all four. CHECKED rejection. If the second squared generalized eigenvalue of the pencil $(B,A)$ on the support of $A$ satisfies $p_2\ge\eta\in(0,1/2]$, then $R\le(1-\eta)^2+\eta^2$ by concentration of the square masses. Already $\eta=1/1500$ on the first rectangle forces $8(1-R)>1/100$. This rules out that box even if the unobserved modes are assigned optimally. No Wilson amplitudes were estimated.
- Quantum state certification (2026-12-27). ARGUED, untested. For a normalized square root of a density matrix, two compressed powers bound the purity over all hidden dimensions. Check consistency of the two measured matrices before extrapolating.
