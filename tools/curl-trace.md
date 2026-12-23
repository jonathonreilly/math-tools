---
name: Resolvent monotonicity by a traced curl identity
does: Prove monotonicity of a spectral sum whose individual summands change derivative sign.
use_when: Three spatial derivatives commute and the response can be written as a simultaneous dilation of a resolvent trace.
kind: bound
field: Schrödinger operators
status: proved
checked: Codex checked the trace cancellation and scaling factors by hand
source: https://github.com/lucianjasperdomeisen/beat-lieb/blob/5c946c8e0774473e9f6eb89089029f5b9104500b/work/proof.tex §§5–7, especially the commutator lemma at TeX lines 306–368
found: 2026-12-22
---

## Statement

PROVED. For $0\le V\in C_c^\infty(\mathbb R^3)$, $U=\alpha V+E,\ \alpha,E,\lambda>0$, let $G=(-\Delta+\lambda U)^{-1}$, $C_i=[\partial_i,G]$, $f=\sum_i\|C_i\|_{\rm HS}^2$. Then
$$
(\lambda f)'=4\Big\|\sum_i C_i\partial_iG^{1/2}\Big\|_{\rm HS}^2 .
$$
For positive eigenvalues $1/\kappa_j$ of $(-\Delta)^{-1/2}V(-\Delta)^{-1/2}$ with multiplicities, $P(\alpha)=\sum_j\sqrt\alpha/[\kappa_j(\kappa_j+\alpha)]$ is nondecreasing and at most $\int V^{3/2}/(4\pi)$ (extended in the paper to nonnegative $L^{3/2}$).

## Why it works

Sum repeated indices. Set $a=\mathrm{Tr}\, C_i C_i\Delta G,\ s=\mathrm{Tr}\, C_i\partial_i G\partial_j C_j$. Differentiation gives $\lambda f'=-2f-4a$. CHECKED algebra. Write $H_{ij}=\partial_i C_j-\partial_j C_i=C_j\partial_i-C_i\partial_j$ by commuting derivatives. Expand the zero trace of $[x_j,C_i H_{ij}]$ using $[x_j,C_i]=-2(C_i\partial_jG+G\partial_jC_i)$. The two terms give $-4(s-a)$ and $2f-4(s-a)$, so $f+4a=4s$. Skew adjointness makes $-s$ the displayed square. Cut off the position operator before using cyclicity.

To connect the sum, put $L=\sum_j(\alpha/\kappa_j-\log(1+\alpha/\kappa_j))$. Section 5 derives $\alpha L'-3L/2=\int f(1)\,dE/2$ by translation and dilation. Scaling $\alpha,E$ together inserts precisely $\lambda f(\lambda)$. The derivative of the left side is $\alpha^{3/2}P'$. The bound follows by integrating $L'=\sqrt\alpha P$ against the upper estimate $L\le\alpha^{3/2}\int V^{3/2}/(6\pi)$.

## Limits

The square controls a derivative after summation. A single spectral atom already fails for $\alpha>\kappa$. I did not audit every trace-class limit, extension by density or the long numerical count certificate. This is the missing sign input for the existing resolvent-zero entry, a different step from choosing a rational majorant.

CHECKED obstruction on a finite periodic lattice. Take a translation-invariant nonnegative Laplacian $L$, a difference $D$ commuting with $L$, and positive diagonal $U$ with $[D,U]\ne0$. Then $G=(L+\lambda U)^{-1}$ has $[D,G]=-\lambda G[D,U]G\ne0$. Yet $\lambda\|[D,G]\|_{\rm HS}^2=O(1/\lambda)$ as $\lambda\to\infty$ at fixed cutoff. Exact monotonicity on all scales is impossible already for a flat connection. A volume subtraction or uniform control on a limited physical range is essential.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. Open as a defect calculation on a spatial slice. Replace derivatives by covariant differences and keep the errors from $[D_i,D_j]$ and position commutators. Kill the transfer if a flat periodic connection already leaves a bulk error after subtracting the two volumes, or if controlling curvature costs a negative power of mesh. No sign for these errors is known here.
- Sharp Cwikel–Lieb–Rozenblum constant (2026-12-22) · ARGUED. Try further signed differential constraints before optimizing the scalar counting majorant.
