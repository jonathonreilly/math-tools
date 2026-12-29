---
name: Uniform modular rank from rectangle traces
does: Converts fixed-point bounds for rectangular products of permutations into rank over a single preselected field.
use_when: A lower bound must survive arbitrary representation sizes including multiples of the characteristic.
kind: comparison
field: Geometric group theory and linear algebra
status: proved
checked: Codex derived the error-tolerant bound and its perturbation cost independently by counting entries of the Gram matrix.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/a-torsion-free-hyperbolic-group-that-is-not-residually-finite-September-23-2026/paper.pdf §2.3–2.5, rectangular loops, rank reduction and trace expansion
found: 2026-12-28
---

## Statement

**PROVED** for fixed-point-free nondegenerate rectangles and prime $q>r$ with the simpler lower bound $rD/4$. **CHECKED** with errors. Let $Y=(P_{uv})$ be an $r$ by $r$ block matrix of $D$ by $D$ permutation matrices, $r\ge2,D\ge1$. Suppose the average fixed fraction of
\[
 P_{uv}P_{u'v}^{-1}P_{u'v'}P_{uv'}^{-1},\quad u\ne u',\ v\ne v'
\]
is at most $\epsilon$. For any prime $q>\sqrt r$,
\[
 \operatorname{rank}_{\mathbb F_q}Y
 \ \ge\ \left(1-\frac{\log r}{2\log q}\right)
          \frac{r^2D}{2r-1+(r-1)^2\epsilon}.
\]
No relation between $D$ and $q$ is required.

## Why it works

**CHECKED.** Diagonal blocks of $YY^t$ are $rI$. Each off-diagonal block sums $r$ permutations. Its squared Frobenius norm counts $rD$ single hits plus ordered coincidences between different columns. Each coincidence count equals the corresponding fixed-point count by cyclicity of trace. Thus
\[
 \|YY^t\|_F^2\le D[r^3+r^2(r-1)+r^2(r-1)^2\epsilon],
 \qquad\operatorname{tr}(YY^t)=r^2D.
\]
Cauchy on eigenvalues gives the real lower bound. Take a nonsingular minor of size $d=\operatorname{rank}_{\mathbb R}Y$. Its rows have norm $\le\sqrt r$, so the absolute determinant is $\le r^{d/2}$. If its modular rank is $d'$, subtract integer lifts of modular spanning rows from every other row. The determinant is divisible by $q^{d-d'}$. Compare and take logs.

**CHECKED** robustness beyond the paper. In the [punctured-line construction](punctured-line-rank.md), suppose the stated block products of permutations hold up to normalized Hamming error $\rho$ per $D$-block, with the triangle factors themselves permutations. The difference has at most $\rho D$ nonzero columns per block. Rank subadditivity increases the upper bound divided by $D$ by at most $N(q-1)r^2\rho$ over $N$ lines. For $m$ points and $E$ exceptional, simultaneous data therefore require
\[
 \frac{N(1-\log r/(2\log q))r^2}{2r-1+(r-1)^2\epsilon}
 \le 2m+r|E|+N(q-1)r^2\rho
\]
when the rectangle condition holds per line. The strict contradiction at zero error survives sufficiently small errors with **all incidence data fixed**. This argument is for finite arrays. No stability theorem is assumed.

## Limits

Identity permutations have $\epsilon=1$, giving real rank exactly $D$. General unitaries lack the integer-minor step. The estimate gives a lower bound on effective rank, in the opposite direction to purity. I did not reprove the entire geometric construction of the group.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), diagnostic only.** For a Hilbert–Schmidt half-slab kernel $Y$ with $YY^*=T^D$, the log effective rank is $2\log\operatorname{Tr}T^D-\log\operatorname{Tr}T^{2D}$. Small rectangle correlations force a *large* defect. Test a proposed transport by the normalized fourth moment before estimating errors. Rank of a truncated matrix alone is useless because tiny extra singular values change it.
- **ARGUED · Sofic approximation of hyperbolic groups (2026-12-28), conditional consequence.** Given the paper’s geometric nontriviality of the finite rectangle list, a sofic approximation would give $\rho,\epsilon\to0$ by including the finitely many triangle and rectangle subproducts, using the triangle inequality for Hamming distance. The displayed bound excludes such a sequence for this presentation. This extrapolation is separate from the paper’s exact-quotient theorem and is not a kernel certification of the example.
