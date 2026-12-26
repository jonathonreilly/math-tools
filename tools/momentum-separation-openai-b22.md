---
name: Separate branches with a fast base-dependent scale
does: Realize a homogeneous family at infinity by a closed exact embedded Lagrangian with an explicit parametrization.
use_when: A sphere momentum leaves a one-dimensional ambiguity in the fibers of a generating family.
kind: construction
field: Symplectic geometry
status: proved
checked: CHECKED by Codex from the primary source, including both cutoff regions, regularity and global injectivity. Improves the local conditional card. The obstruction to isotopy is separate.
source: [Exact embedded realization](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-the-nearby-Lagrangian-conjecture-September-23-2026/build/sections/embedding.tex) · [Localizing the angular family](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-the-nearby-Lagrangian-conjecture-September-23-2026/build/sections/tubes.tex#L201-L257)
found: 2026-12-22
---

## Statement

PROVED · Take $B=S^9$, $N=2m$, and height $\theta$. The proof works on any closed smooth Riemannian $B$ with the following data. Let $g_b$ be positively homogeneous of degree two on $\mathbb R^N$, smooth in $(b,w)$ off $w=0$, with
$$
c|w|\le|\nabla_wg_b(w)|\le C|w|,\qquad \|d_wd_bg_b(w)\|\le C_1|w|,\qquad c>0 .
$$
Assume $g_b$ is a fixed nondegenerate quadratic on a neighborhood $U_0$ of the critical set of $\theta$, and $|d\theta|\ge\delta>0$ outside it. Then on $Q=B\times S^{N-1}$ there is a smooth generating family equal to $g_b$ at infinity whose full vertical equation is regular, with critical locus diffeomorphic to $Q$ and mapping injectively to $T^*Q$. Its image is a closed exact Lagrangian.

## Why it works

Smooth $g_b$ at zero by multiplying by a cutoff, getting $G_b=g_b$ for $|w|\ge1$. Use
$$
F(b,v,w)=G_b(w)-R(b)\beta(|w|/T)\langle v,w\rangle,\qquad R=\Lambda e^{K\theta}.
$$
Take a smooth cutoff $\beta=1$ through 1 and zero from 2 on. Choose $K\delta>C_1/c$, then $\Lambda$ so $\min R>\max(C,\sup_{|w|\le1}|\nabla G_b|)$, then $T>\max(1,\max R\cdot\sup_s(|\beta|+s|\beta'|)/c)$. This excludes vertical critical points in both $|w|\le1$ and $|w|\ge T$. The equation is exactly $\nabla g_b(w)=Rv$ with $R/C\le|w|\le R/c$. The unit vector $u=w/|w|$ parametrizes all solutions by $v=\nabla g_b(u)/|\nabla g_b(u)|$, $w=Ru/|\nabla g_b(u)|$.

Sphere variations give $v^\perp$ in the differential of the equation and radial variation gives $Rv$, hence full rank. A kernel vector for the generated map $(q,w)\mapsto(q,F_q)$ is vertical and killed by the transpose of the full gradient differential, hence zero. The canonical one-form pulls back to $dF$ on this locus.

Equal sphere momenta imply $w-w'=tv$. The segment connecting them stays within $R/c$, so the base derivative difference of $g$ costs at most $C_1 R|t|/c$, including passage through zero by the $C^1$ extension of $d_bg_b$. The scale term contributes $-KRt\,d\theta$, forcing $t=0$ outside $U_0$. Inside, the critical equation has a unique solution. Compactness finishes the embedding.

## Limits

For the local test alone one can replace the mixed derivative estimate by any bound $LR|w-w'|$ on base derivative differences at possible collisions, if $K\delta>L$. The constant must remain valid at the chosen scale. The sphere projection need not be a local diffeomorphism. This construction says nothing by itself about Hamiltonian isotopy.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct use seen. Rescaling a coupling changes its probability law. Injectivity supplies no lower energy estimate.
- Nearby Lagrangian problem (2026-12-22) · PROVED in the paper for this construction. ARGUED · To change the parameter manifold first locate the nontrivial family away from every critical point of the height, or verify uniqueness at those points.
