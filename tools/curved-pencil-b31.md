---
name: Exposing a curved boundary in a repeated symmetry block
does: Disprove a finite linear description of a positivity region by isolating one active anticommuting matrix pair.
use_when: All but one block of a family of linear matrix inequalities have a strict scalar margin.
kind: rigidity
field: Quantum information and convex geometry
status: proved
checked: Codex checked the pencil and its full 729-dimensional input by exact integer arithmetic without using the 55-row table. Character theory is imported. The author's formal files were not replayed.
source: https://doi.org/10.5281/zenodo.25643617 Main PDF §§8.5–10, pp. 22–27, Propositions 10–12, Appendix A
found: 2026-12-28
---

## Statement

**PROVED.** On $(\mathbb C^3)^{\otimes6}$ let $P_\lambda$ be the Schur–Weyl isotypic projectors for the shapes $(6),(5,1),(4,2),(4,1,1),(3,3),(3,2,1),(2,2,2)$ in that order. Put $A=\sum a_\lambda P_\lambda$ with coefficients $(10/7,12/7,20/9,4,4,10,28)$, $B=4P_{(4,1,1)}$ and $X=A+sB+tI$. For $|s|\le1/100$, $1/2\le t\le3/2$, the state $X/\operatorname{tr}X$ has positive partial transpose across every cut iff
$$t\ge\sqrt{1+2s+6s^2}-s.$$
Consequently even within states invariant under simultaneous unitaries and all permutations this condition has no finite list of affine inequalities in the isotypic weights.

## Why it works

**PROVED, finite computation in source.** Permutations and complementary transposes leave cut sizes one to three. In 55 scalar blocks the eigenvalue $a+sb+t$ has $a-|b|/100\ge-1/15$. In the three-against-three adjoint block with both sides of shape $(2,1)$ write $M=A^\Gamma$, $D=B^\Gamma-I-M$ restricted to that component. There $M^2=I$, $D^2=5I$, $MD+DM=0$. The paper checks identities on highest weights and extends by equivariance.

**CHECKED.** The term $(1+s)M+sD$ squares to $(1+2s+6s^2)I$ and has both signs, as the invertible anticommuting generators exchange each other's eigenspaces and are traceless. Add $(s+t)I$. All scalar constraints have positive slack and the original $X$ is positive. The boundary has second derivative $5/(1+2s+6s^2)^{3/2}>0$. Multiplying a putative linear inequality for normalized weights by $2900+400s+729t>0$ makes it affine in $s,t$. Finitely many such lines cannot contain this arc.

**CHECKED · An alternative to identifying the irreducible blocks.** On each full cut put $M=A^\Gamma$, $N=B^\Gamma$, $D=N-I-M$ and $C=MD-DM$. Test $C^3=-20C$ and that $C^2$ commutes with both coefficients. Then $P=-C^2/20$ is an orthogonal projector onto the range of $C$ since $C$ is skew adjoint and $PC=C$. Test $(M^2-I)C=(D^2-5I)C=(MD+DM)C=0$. This proves the requisite identities on the whole active range. On its complement it suffices to check
$$
(M\pm N/100+I/15)(I-P)+P\succeq0 .
$$
Interpolation gives the full interval. A table of eigenvalues is unnecessary.

**CHECKED · Independent calculation.** [Integer script](../work/qutrit.py) and [log](../work/qutrit.log). The **CITED** central idempotent formula gives $P_\lambda=(f^\lambda/720)\sum_{\pi\in S_6}\chi_\lambda(\pi)U_\pi$. Here $f^\lambda=\chi_\lambda(1)$, $U_\pi$ permutes tensor positions and the Frobenius character formula extracts $\chi_\lambda(\pi)$ as the coefficient of $x^{\lambda+(2,1,0)}$ in $\prod_{i<j}(x_i-x_j)\prod_{\text{cycles }c}\sum_{i=1}^3 x_i^{|c|}$. I rebuilt both matrices on ternary words, transposed by exchanging prefix indices and partitioned by the vector of suffix counts minus prefix counts. The largest block has size 93. All identities above hold. Active ranks for cuts 1, 2, 3 are 0, 0, 64. The two complement tests passed exact symmetric elimination, skipping a zero pivot only if its whole residual row vanished. This checks the boundary without certifying the labeling of every scalar block.

## Limits

**CHECKED.** Multiplicity by itself proves nothing. Verify slack against all other blocks and an open interval of actual boundary. Restricting just to a nonlinear path would not suffice.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), untested.** In a finite reflection-positive boundary ansatz with repeated irreducibles, vary two coefficients and test whether a multiplicity-two block becomes singular before all scalar inequalities. A common diagonalization or an earlier scalar obstruction kills this test. Curvature alone supplies no decay rate.
- **ARGUED · Higher central PPT regions (2026-12-28), open in the source.** Seek a similarly exposed block for larger particle numbers. A partial trace image need not preserve exposure.
