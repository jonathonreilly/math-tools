---
name: Bernstein certificates with a sign-changing coupling
does: Prove a two-variable symmetric matrix inequality through boundary degeneracies by certifying a polynomial majorant of the mixed entry.
use_when: A square root multiplies a coupling of unknown sign and the sharp matrix has forced zeros on a closed face.
kind: computation-to-proof
field: Riemannian geometry
status: proved
checked: Codex checked the determinant and conversion by hand. Lean verified the encoded signs and all exceptional zeros.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Zero-Plane-Rigidity-for-Einstein-Four-Manifolds-October-4-2026/einstein-boundary.pdf Appendix A, matrix and boundary certificates and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positively-curved-Einstein-four-manifolds-September-23-2026/paper.pdf §7, matrix and boundary certificates
found: 2026-12-22
---

## Statement

**PROVED** in the specified application. **CHECKED** in the following general form. On a finite union of closed triangles take real polynomials $H_1,H_2,J,R,S$ with $R,S\ge0$. For each triangle choose $\alpha>0$ and form
\[
 B=\begin{pmatrix}H_1&JP\\JP&H_2\end{pmatrix},
 \qquad P=(\alpha R+S/\alpha)/2 .
\]
Map $(z,w)$ on the unit simplex affinely to the ordered triangle by using barycentric coordinates $(z,w,1-z-w)$. Write the resulting $B=\sum A_{de}z^dw^e$ with total degree at most $N$. If for every $i,j\ge0$, $i+j\le N$ on each triangle
\[
 C_{ij}=\sum_{d\le i,e\le j}
 \frac{\binom id\binom je}{\binom N{d+e}\binom{d+e}d}A_{de}\succeq0 ,
\]
then the matrix with the same diagonal and mixed entry $J\sqrt{RS}$ is positive semidefinite everywhere. The values of $N,\alpha$ may change between triangles.

## Why it works

**CHECKED.** Multiply each monomial by $(z+w+1-z-w)^{N-d-e}$, retaining the third barycentric variable as a separate symbol. Grouping terms gives the $C_{ij}$ as control matrices with nonnegative multinomial weights summing to one. Test each matrix using its two diagonals and determinant. The resulting pointwise bound $H_1H_2\ge J^2P^2\ge J^2RS$ is valid across every sign change of $J$. This bypasses the need to find the zero locus of the coupling or to expand a high-degree scalar determinant.

**PROVED.** The Einstein calculation takes $v\ge b\ge0$, $v+b\le2$, $R=b(1+6v+v^2)$, $S=v(1+6b+b^2)$ and $\alpha=5/4$. The remaining polynomial factor includes the common denominator $4+v^2+b^2$. Cut along $v=1$ and bisect the resulting common segment at $(1,1/2)$. The precise triangulation uses $O=(0,0)$, $A=(1/2,1/2)$, $C=(1,1)$, $S_0=(1,0)$, $E=(1,1/2)$, $B_0=(3/2,1/2)$, $U=(2,0)$. Use degree ten on $ACE,CB_0E$ and nine on $OAS_0,AS_0E,S_0B_0E,S_0UB_0$. All three zero control matrices belong to the two degree-ten pieces.

**CHECKED.** The [integer calculation](../work/openai/b23/Coupling.lean) checks the signs of all the control matrices and the corresponding scalar rows. The [verification note](../work/openai/b23/verification.md) gives the scales and degree checks, including the correction of my first transcription. The curvature identities and the quantitative table margins are outside this calculation.

## Limits

**CHECKED.** This is sufficient only. At a sharp point with $J\ne0$ and $RS>0$ where the original determinant vanishes, one must have $\alpha^2=S/R$. Otherwise even the strengthened pointwise inequality fails. A zero control matrix is allowed. A nonzero one with a negative determinant rejects this certificate, leaving the original inequality undecided. Shrinking independent mixed entries need not preserve positivity for larger matrices.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), conditional.** For two coupled character sectors after integrating the rest with a rigorous error, keep the mixed sign free. Test the equality points and their required ratios before subdivision. A cutoff-dependent lower eigenvalue or an uncontrolled complement defeats this reduction. There is no such uniform reduction here.
- **ARGUED · Hopf’s curvature question for $S^2\times S^2$ (2026-12-22).** Test whether an extra curvature block representing trace-free Ricci can be controlled on the zero face. The two-block certificate uses the Einstein assumption. A nonvanishing mixed row against a zero diagonal would preclude this extension immediately.
