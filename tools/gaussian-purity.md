---
name: Purity from entropy of squared Gaussian projections
does: Compare the mean entropy of one random scalar observation of a unit vector to the purity loss of its second moment, with sharp dimension-free constants.
use_when: A boundary amplitude has a normalized row law and an entropy estimate is available for scalar functions of one row.
kind: decay-and-gaps
field: Information theory and transfer operators
status: claimed
checked: CHECKED by Codex by hand, with algebraic certificates in work/Transfer.lean, analytic and operator arguments outside Lean
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-dimension-free-logarithmic-Sobolev-inequality-for-subgaussian-log-concave-measures-September-23-2026/paper.pdf §7 Gaussian observation method and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Endpoint-convergence-for-the-planar-Schrodinger-equation-September-24-2026/paper.pdf §§3, 9 shared information and tree accounting. The squared tilt and sharp comparison below are my derivation, absent from both manuscripts.
found: 2026-12-22
---

## Statement

**CHECKED** by hand. This is a proposed library addition inspired by the sources. Let $x\sim r$ on a probability space and $u_x$ be measurable real unit vectors in a separable Hilbert space. Define
$$
 \rho=E_r[u_x\otimes u_x],\qquad d=1-\operatorname{Tr}\rho^2.
$$
Use one independent isonormal real Gaussian process $g$ for all rows. Thus $g(u)$ is centered Gaussian with $E_g g(u)g(v)=\langle u,v\rangle$. Set $f_g(x)=g(u_x)^2$, with $0\log0=0$ and natural logs. Then
$$
 \boxed{\,2(1-\log2)d\ \le J:=E_g\big[E_r f_g\log f_g-(E_r f_g)\log(E_r f_g)\big]\ \le d\,}.
$$
Both constants are sharp. Equivalently, draw $x$ from $r$ and then draw the entire Gaussian sample with density $f_g(x)$ relative to its original law. This is normalized for each $x$. The mutual information between $x$ and the tilted sample equals $J$. It is essential to average the scalar entropy over a common Gaussian sample.

**CHECKED** For a finite partition into cells of masses $w_i>0$, applying the comparison inside cells gives
$$
 c\big(1-\sum_iw_i\operatorname{Tr}\rho_i^2\big)\le
 \sum_i w_i J_i\le 1-\sum_iw_i\operatorname{Tr}\rho_i^2,\qquad c=2(1-\log2),
$$
where $J_i,\rho_i$ use the conditional row laws. This directly prices the remainder in the existing library entry label-purity. The difference $J-\sum_iw_iJ_i$ is the information carried by the cell index.

## Why it works

**CHECKED** In an eigenbasis write $\lambda_i$ for the eigenvalues of $\rho$ and $X_i$ for independent squares of standard normals. With $\phi(t)=t\log t$, put $F(\lambda)=E\phi(\sum_i\lambda_i X_i)$. The first entropy term gives $F(1)$ by rotational invariance, and the second gives $F(\lambda)$. Thus $J=F(1)-F(\lambda)$. For a finite spectrum, twice integrating $\phi''(y)=\int_0^\infty e^{-ty}dt$ about $y=1$ and canceling equal means yields
$$
 J=\int_0^\infty\left((1+2t)^{-1/2}
       -\prod_i(1+2t\lambda_i)^{-1/2}\right)\frac{dt}{t^2}.
$$
The individual remainders after subtracting the tangent at 1 are nonnegative and integrable in expectation.

**Lower bound.** Minimize $J-cd$ on the closed probability simplex of each dimension. Hold a pair sum $s=a+b$ fixed and vary $v=(a-b)^2$ in $[0,s^2]$. The pair factor in the product is
$((1+ts)^2-t^2v)^{-1/2}$, strictly convex in $v$ for $t>0$. Meanwhile $d$ is affine in $v$. Thus an unequal positive pair cannot minimize the difference. Every minimizer is uniform on its support.

For uniform rank $n$, write $J_n=F(1)-E\phi(\chi_n^2/n)$. Differentiating the gamma moment $(2/n)^p\Gamma(n/2+p)/\Gamma(n/2)$ at $p=1$, then using the gamma recursion and duplication formula, gives
$$
 J_1=0,\quad J_2=1-\log 2,\quad J_3=\log 3-2/3,\quad
 J_{n+2}-J_n=\log(1+2/n)-2/(n+2).
$$
The increment is at least $2/[(n+1)(n+2)]$ by the midpoint lower bound for the integral of $1/x$ on $[n,n+2]$. This pays $2c/[n(n+2)]$ for $n\ge2$ as $c\le2/3$. The initial ranks meet $J_n\ge c(1-1/n)$, with equality at two. For explicit enclosures use $56/81\le\log2\le25/36$, $\log3\ge263/240$, by expanding $2\sum_{j\ge0}z^{2j+1}/(2j+1)$ at $z=1/3,1/2$. For the upper bound on $\log2$ replace all denominators after the first by 3.

**Upper bound.** Merge the two largest weights $a,b$ into $s=a+b$. The drop in $d$ is $2ab$. In the integral for the drop in $J$, put $u=4t^2ab/(1+2ts)$. The pair difference is
$$
 (1+2ts)^{-1/2}\big[1-(1+u)^{-1/2}\big]
 \le 2t^2ab(1+2ts)^{-3/2}.
$$
Every remaining weight $w\le s$ satisfies $\log(1+2tw)\ge(w/s)\log(1+2ts)$. After including the remaining factors and the measure, the drop is at most
$$
 2ab\int_0^\infty(1+2ts)^{-1-1/(2s)}dt=2ab .
$$
Merge until only one weight remains. For the spectrum $(1-\epsilon,\epsilon)$, division by $2ab$ and dominated convergence give ratio tending to 1. Both two-point examples are realized by choosing orthogonal unit vectors with those probabilities.

**CHECKED** For countable rank, combine all weights after the first $N$ into a single weight. The quadratic forms converge in $L^2$ since the tail mass tends to zero. Their uniformly bounded second moments give uniform integrability of $\phi$ of the forms by subquadratic growth. Purities converge as well. Define the isonormal evaluations by basis sums in $L^2(r\otimes\gamma)$, where $\gamma$ is product Gaussian measure. Then $E_r f_g=\sum_i\lambda_i X_i$ in $L^1(\gamma)$.

## Limits

**CHECKED** The joint law uses a squared linear tilt. Gaussian observations with a deterministic covariance have zero mutual information with the row. Also $J$ depends only on the spectrum, so evaluating it spectrally just restates the difficulty. The possible use is to bound scalar entropies by other means. Information about a truncated collection of coordinates supplies a lower test only. The estimates do not establish a Wilson bound or a physical gap.

**CHECKED** Lean 4.37.1 checks the strict reciprocal-square-root chord, the one-merge scalar inequality, the arithmetic from the stated logarithm bounds, the uniform-rank induction step, tree summation and threshold arithmetic. The Gaussian and gamma integrals, spectral reduction, compact minimization, limiting argument and applicability to a transfer operator are hand arguments. The front-matter status refers to this separate derivation, with no claim of novelty or paper attribution.

## Tried on

- **CHECKED** Yang–Mills (2026-12-22), conditional reduction. For one rectangular doubling take positive transfer $T$, $0<Z=\operatorname{Tr}T^D<\infty$, and $B=T^{D/2}/\sqrt Z$ on a real separable slice $L^2$ space. Use $r(dx)=\|B(x,\cdot)\|^2 dx$, $u_x=B(x,\cdot)/\|B(x,\cdot)\|$, ignoring zero rows. Then $\rho=B^*B=T^D/Z$. A bound $J\le1/2500$ on each of the four rectangles implies $d\le1/1501$, hence $-\log(1-d)\le1/1500$. The weights $8,4,2,1$ sum to 15. The missing estimate is a uniform scalar entropy bound on the selected Wilson family.
- **CHECKED** A single label first (2026-12-22), open on Wilson. For the tilted sample, compute the information of a binary winding label. Anything above the assigned budget rules out that sufficient test. On two disjoint equal sectors the information is $1-\log2$. A rank-one spectator gives zero, while an invisible independent two-sector factor can defeat any bound on observed rows alone. The same comparison applies to abelian fields.
