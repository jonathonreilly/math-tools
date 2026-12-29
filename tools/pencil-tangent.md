---
name: A dominated bilinear square from a tangent pencil
does: Builds a hyperbolicity cone from a positive quadratic map and extracts a necessary norm factorization for a direct pencil.
use_when: An inverse-matrix epigraph has a quadratic scaling and its rank-one threshold vanishes on the diagonal.
kind: counterexample
field: Convex algebraic geometry
status: proved
checked: Codex checked the scaling converse, tangent limit and Choi–Lam curve test by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Nonspectrahedral-Hyperbolicity-Cone-September-24-2026/nonspectrahedral-hyperbolicity-cone.pdf §§2–6 and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hyperbolicity-Cones-Without-Semidefinite-Lifts-October-5-2026/nonliftable-hyperbolicity.pdf §2
found: 2026-12-26
---

## Statement

**PROVED** in the three-variable example and (construction) in general. **CHECKED** dimension-free argument. Let $Q:\mathbb R^m\to\operatorname{Sym}_r$ be homogeneous quadratic and PSD everywhere. Put $n=r+1$, $X,Z\in\operatorname{Sym}_n$ and
\[
\Phi_y\begin{pmatrix}a&v^T\\v&T\end{pmatrix}
=\begin{pmatrix}\operatorname{tr}(Q(y)T)&-v^TQ(y)\\-Q(y)v&aQ(y)\end{pmatrix}.
\]
Then $\det((\det X)Z-\Phi_y(\operatorname{adj}X))$ is hyperbolic in direction $(I,I,0)$. If its closed cone is a finite real spectrahedron, $b(z,y)=z^TQ(y)z$ equals the squared operator norm of a finite matrix of real bilinear forms. Thus a nonzero $b$ dominating no nonzero bilinear square rules out any direct pencil.

## Why it works

Factor $Q(y)=\sum_{j=1}^n r_jr_j^T$ separately at each $y$. Stack $B(r_j)=[0,r_j^T;-r_j,0]$ into $\mathcal B$. The line polynomial is the characteristic polynomial of $[I_n\otimes X,\mathcal B;\mathcal B^T,Z]$ by Schur elimination and polynomial continuation. For $X>0$ this tests $Z\succeq\Phi_y(X^{-1})$.

Homogenize an affine representation by taking the recession cone. Remove its common kernel and split at the kernel of the $X=I$ coefficient. Scale $(Z,y)\mapsto(s^2Z,sy)$ and the second block by $1/s$. Both signs force the bottom linear $y$ block to vanish. Normalize the two diagonal identity coefficients to obtain in the limit $[D(X),B(y);B(y)^T,E(Z)]$ with positive unital $D,E$ and linear $B$. **CHECKED** equivalence survives because adding $\delta I$ to $Z$ makes a feasible limit strictly positive for $X>0$, allowing passage back and then $\delta\downarrow0$.

For unit $v,u$ compare the least $a$ accepted at $X=vv^T+t(I-vv^T), Z=a(uu^T+t(I-uu^T))$. Inverse square roots converge as $t\to\infty$ to projections, giving
\[
 b(v_0u'-u_0v',y)=\|P(v)B(y)R(u)\|^2,
\]
where $P,R$ project onto the kernels of $D(I-vv^T),E(I-uu^T)$. Choose $v_0\ne0$ at maximal rank of the latter coefficient so $R$ is smooth nearby. Vary only $u$ from $v$ along $h\perp v$. The matrix vanishes at equality, so divide by the step before taking the norm limit. The map $h\mapsto v_0h'-h_0v'$ is invertible. This gives the bilinear matrix with $dR_v(h)$ replacing $R(u)$.

## Limits

**CHECKED** example in cyclic dimension three with $Q_{ii}=y_i^2+y_{i+1}^2,\ Q_{ij}=-y_i y_j$ for $i\ne j$. Positivity follows from principal minors and AM–GM. A dominated form vanishes at $(e_i,e_{i-1})$ and $(\sigma,\sigma)$ for sign vectors, killing all off-diagonal terms. At $(e_i+s e_{i-1},e_{i-1}+s e_i)$ the bound is $s^4$, forcing adjacent diagonal coefficients to sum to zero. The odd cycle kills them all. This cone still has a finite projected representation. The proof requires a direct pencil of fixed size.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Use only to challenge an exact unlifted SDP ansatz. If auxiliary moments are allowed the test already fails to exclude the companion construction. No direct gap application seen.
