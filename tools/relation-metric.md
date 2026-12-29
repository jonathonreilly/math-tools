---
name: Restoring covariance with the integral relation lattice
does: Correct the basis dependence of a singular determinant by measuring the lattice of redundant constraints.
use_when: Integral column operations preserve an intersection but a product of nonzero eigenvalues changes.
kind: algebraic
field: Arithmetic intersections
status: proved
checked: Codex checked the complementary determinant identity and an integral shear by hand. No verification of arithmetic nonvanishing.
source: https://github.com/fireflySentinel-experiments/wp-open-math-problem-llm-experiment/blob/912d4edc8afd0cdaffa56dc2e66c747b7f5a3202/kudla-modularity/paper/kudlamodular.pdf §2.3 (2.5)–(2.7) and §9.2, pp. 6, 37–38
found: 2026-12-28
---

## Statement

**PROVED.** Let $T$ be rational symmetric positive semidefinite of size $r$ and $v$ real symmetric positive definite. Take as columns of $K$ a $\mathbb Z$-basis of $\ker T\cap\mathbb Z^r$. With $\det'$ the nonzero eigenvalue product and empty products one,
$$
 -\log\frac{\det' T\det v}{\det'(Tv)}+\log\det(K^tK)
 =\log\det(K^tv^{-1}K).
$$
The right side is invariant for $T\mapsto A^tTA$, $v\mapsto A^{-1}vA^{-t}$, $A\in GL_r(\mathbb Z)$.

## Why it works

**CHECKED.** Split into range and kernel orthogonally. The product $\det'(Tv)$ is $\det'T$ times the determinant of the range block of $v$. The complementary principal minor of $v^{-1}$ is that block determinant divided by $\det v$. Changing from orthonormal kernel columns to $K$ introduces $\det(K^tK)$. After the shear take $A^{-1}K$ as the new columns. Integral basis changes contribute determinant squared one.

## Limits

**CHECKED.** With $T=\operatorname{diag}(1,0)$, $v=I$ and $A$ the upper unit shear, the new kernel generator is $(-1,1)$. The first term changes by $-\log 2$ and the second by $\log2$. A finite-index sublattice would add twice the log index. **PROVED** in the paper the Gram correction is realized by a quotient metric on the redundant equations. Connecting this scalar identity to Green currents needs the separate intersection theory.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED, untested.** Audit a proposed constrained Gaussian determinant under integer changes of independent and redundant plaquette equations. A surviving shear dependence rejects that normalization. A successful audit gives no estimate on interactions.
