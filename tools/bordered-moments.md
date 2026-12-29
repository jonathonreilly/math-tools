---
name: Sharp affine bound for a bordered trace moment
does: Absorbs all mixed closed walks through a single exceptional coordinate into a chosen surcharge on the complementary moment.
use_when: A positive block has one distinguished mode and many poorly resolved modes with a common moment budget.
kind: bound
field: Additive combinatorics and matrix analysis
status: proved
checked: CHECKED by Codex by grouping cyclic words, optimizing the tangent and constructing a matching rank-one block.
source: https://doi.org/10.5281/zenodo.25652581 §2.2 Lemma 4 and §2.3 Lemma 7, equations (2.6)–(2.7), p. 7. Sharpness and general integer moments derived here.
found: 2026-12-26
---

## Statement

**PROVED for the fifth-moment bound. CHECKED extension.** Let
$$M=\begin{pmatrix}a&b^*\\ b&Q\end{pmatrix}\succeq0,\quad d=\|b\|,\quad X=\operatorname{tr}Q^p$$
on a scalar plus a nonempty finite-dimensional Hilbert space, $p\ge2$ an integer. Define
$$G(x)=\operatorname{tr}\begin{pmatrix}a&d\\d&x^{1/p}\end{pmatrix}^{p}-x.$$
Then $\operatorname{tr}M^p\le X+G(X)$, sharp for every feasible $a,d,X$. When $a>0$, the **smallest** constant $C$ in $\operatorname{tr}M^p\le(1+t)X+C$ at fixed $a,d,t>0$ is
$$C=\max_{x\ge(d^2/a)^p}\{G(x)-tx\}.$$
For $p=5$, use
$$G(\lambda^5)=a^5+5a^3d^2+5ad^4+5d^2[(a^2+d^2)\lambda+a\lambda^2+\lambda^3].$$
Any $\lambda>0$ with $d^2(a^2+d^2+2a\lambda+3\lambda^2)\le t\lambda^4$ permits
$$C=a^5+5a^3d^2+5ad^4+d^2[4(a^2+d^2)\lambda+3a\lambda^2+2\lambda^3].$$
For the optimum take equality if $\lambda\ge d^2/a$. Otherwise evaluate the maximum at the lower endpoint. If $d=0$ use $C=a^p$, also covering $a=0$.

## Why it works

**CHECKED.** Expand the trace over cyclic words in the two blocks. A run of $j+1$ consecutive complementary indices between visits to the scalar contributes $b^*Q^j b\le d^2 X^{j/p}$. Keep the pure $Q$ word exact. This gives the two-by-two trace above. For length five there are five rotations of each nonconstant pattern up to rotation. One complementary run can have lengths one to four. Two such runs have lengths $(1,1)$ or $(1,2)$ up to rotation. This yields the displayed polynomial.

Every mixed term is a nonnegative multiple of $x^\alpha$ for $0\le\alpha<1$, so a tangent is a global upper bound. For $p=5$ the slope at $\lambda^5$ is exactly the left side of the slope test divided by $\lambda^4$. Positivity forces $d^2\le a\|Q\|$. Conversely choose $Q=x^{1/p}uu^*$ with $u$ a unit vector parallel to $b$ to attain every feasible point. This also proves optimality of the affine constant.

**PROVED in the application.** A crossed operator $T=\sum_{ij}V_{ij}V_{ji}^*$ satisfies $-T\preceq UU^*$ with columns $(V_{ij}-V_{ji})/\sqrt2$ for $i<j$, by completing symmetric squares. Thus the negative fifth moment costs at most $\operatorname{tr}(U^*U)^5$ by eigenvalue comparison. Orthogonality at different frequency sums lets one separate the pair containing frequency zero once per block and apply the same $t$ to every block.

## Limits

This bounds an upper trace, including multiplicities. A bound on the norm of $Q$ alone cannot pay for the pure complementary word. General signed products need extra control. The final density certificates were not checked.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested for an upper bound on a positive residual after subtracting a trial vacuum. Use a physical slab, isolate one winding mode in each symmetry block, and sum the affine constants before taking a cutoff limit. Reject if even the sum of the pure distinguished contributions exceeds the budget, or if an orthogonal tower escapes the common complementary moment bound.
- Sidorenko conjecture (2026-12-26) · ARGUED, open. Applied in the paper to the ten-vertex Möbius ladder. Try other odd moments on crossed kernels by generating the two-by-two trace recursively. The character-sum split needs its own proof in each setting.
