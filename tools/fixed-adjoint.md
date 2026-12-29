---
name: Fixing the adjoint to compress matrix profiles
does: Decomposes a profile into small supports while preserving the average of an inverse-matrix objective.
use_when: The symmetric part is fixed and the same left solve can be kept along a face of distributions.
kind: algebraic
field: Social choice
status: proved
checked: Codex checked the lost equation, singular boundary and equality criterion by hand.
source: https://github.com/yeohj0710/ai-found-math/blob/ccbc448282fb1845c0f7450de68fdf2ad5c1d6b1/studies/three-candidate-lottery/paper/Three-Candidate-Lottery-EN-HJ-Yeo.pdf §2, Lemma 3, p. 3 and §3, p. 4
found: 2026-12-28
---

## Statement

**PROVED** for three alternatives. **CHECKED** in this generality. On a finite probability simplex let $M(P)$ be an affine real $d\times d$ matrix with constant $M+M^T$, and $b(P)$ an affine vector. At an invertible $M(P)$ set $w=M(P)^{-T}u$ for fixed $u\ne0$. Assume $M$ is invertible throughout the section $M(P')^T w=u$ of the simplex. Then $P$ is a convex combination of profiles $P_i$ in that section with support at most $d$. With the same coefficients
$$
F(P)=u^T M(P)^{-1} b(P)=\sum_i\lambda_i F(P_i).
$$
If a minimum is attained at $P$, each positive term also minimizes. In particular, if all small-support minimizers have distinct adjoint solutions, every minimizer has small support.

## Why it works

**CHECKED.** The scalar $w^TM(P')^Tw$ is constant. Consequently the adjoint constraint adds at most $d-1$ independent rows on the simplex. With more than $d$ occupied coordinates one can move on that support both ways to a zero coordinate while preserving all equations. Split at the endpoints and repeat. On the entire section $F=w^Tb(P')$. The signs of $w$ do not matter.

**PROVED · Boundary test in the paper.** For three candidates use $u=\mathbf1,\ b=\mathbf1-t$ with $t$ the shares ranked first, $M_{ij}$ the fraction ranking $i$ above $j$, diagonal zero. For $x=M_{12},y=M_{31},z=M_{23}$, the determinant is $xyz+(1-x)(1-y)(1-z)$. A zero forces both a zero and a one among $x,y,z$, so there is a zero row or column. A zero column contradicts the adjoint equation. A zero first row would force $w_2+w_3=1,\ zw_2=(1-z)w_3=1$. Those two reciprocals sum to at least four. Relabel to treat every row.

## Limits

The formula with $w^Tb$ still extends along the section at singular endpoints. It need not coincide with an inverse or with a separate constrained optimum there. The source uses binding inequalities to identify the inverse objective in its relevant regime.

## Tried on

- Metric voting with more alternatives (2026-12-28) · **ARGUED** test singular sections and inactive constraints before enumerating supports. Open.
- Yang–Mills (2026-12-28) · **ARGUED** no suitable family of resolvents with fixed symmetric part and affine data is apparent.
