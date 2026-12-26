---
name: Replica moments from reciprocal roots
does: Recover all integer moments of a Gaussian kernel from one polynomial independent of replica number.
use_when: The cyclic gluing repeats the same diagonal and adjacent blocks, possibly with nonsymmetric coupling.
kind: algebraic
field: Gaussian operators and quantum information
status: proved
checked: Reader checked the Fourier product, the double adjacency at two replicas and the real sign convention
source: https://arxiv.org/pdf/2612.40867 §II, equations (26)–(37) and (49), PDF pp. 3–5
found: 2026-12-26
---

## Statement

PROVED in the generic Gaussian case. Here is a CHECKED sufficient real version. Let $L,R$ be real symmetric $d\times d$ matrices, $X$ real invertible, and assume $\left(\begin{smallmatrix} L&X\\X^T&R\end{smallmatrix}\right)>0$. Normalize the integral kernel
$$T(u,v)=c\exp[-(u^TLu+2u^TXv+v^TRv)/2]$$
by $\int T(u,u)du=1$. Set $E=L+R$, $H=E+X+X^T$. The $d$ roots $\xi_j$ inside the disk of $\det(X z^2+Ez+X^T)$, counted with multiplicities, give for integers $n\ge2$
$$\mathrm{Tr}\,T^n=\prod_{j=1}^d\frac{(1-\xi_j)^n}{1-\xi_j^n}.$$
The determinant formula below also applies whenever the cyclic forms are strictly positive, even if the one-step block form is only semidefinite.

## Why it works

CHECKED. Gluing $n$ copies leaves precision $K_n=I\otimes E+S_n\otimes X+S_n^T\otimes X^T$ for cyclic shift $S_n$. At $n=2$ the two off-diagonal contributions add. Integration gives $(\det H)^{n/2}/\sqrt{\det K_n}$. Fourier transform yields
$$\det K_n=\prod_{z^n=1}\det(E+zX+z^{-1}X^T).$$
The symbol is positive on the circle by testing the block form on $(v,zv)$. Transposition pairs polynomial roots by inversion. Factor the Laurent determinant as a constant times $\prod_j(1-z\xi_j)(1-z^{-1}\xi_j)$. Its constant cancels by normalization, and products over roots of unity give the result. Real roots lie in $(-1,1)$ and complex roots occur in conjugate pairs, fixing the sign.

## Limits

A unit-circle zero can signal a missing zero-mode prescription. For singular $X$ use the unpaired Fourier product or justify a limit. Complex kernels require convergent integrals and consistent branches. I did not verify the paper's claims of completeness of nonnormal eigenfunctions or uniqueness of continuation from integer moments.

## Tried on

- Yang–Mills (2026-12-26), CHECKED for Gaussian comparison only. Use the two lengths $D,2D$ to remove the extensive factor exactly. The product for a massive scalar supplies the short-time bound in [paired Gaussian determinants](paired-gaussian.md). A root tending to one at fixed $D$ defeats a small remainder. The scalar calculation alone works in the abelian case.
