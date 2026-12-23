---
name: Four midpoints of a reversible walk
does: Uses four coupled realizations of one two-step path to test for slow modes by a covariance inequality.
use_when: Two endpoints can be joined through several versions of the middle state whose fluctuations can be compared.
kind: decay-and-gaps
field: Probability on finite spaces
status: conditional
checked: CHECKED by Codex via a covariance argument and a sharp Gaussian example. Lean checks the scalar implication in work/Midpoints.lean. The spectral result is my deduction.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000046-code-equivalence-search-to-decision/tex/decay.tex#L61-L71 (four middle points and the conditional triple estimate).
found: 2026-12-22
---

## Statement

**PROVED** in note 46 for a particular finite walk, four intermediate points can share both endpoints while each gives the two-step path law. Conditional on either endpoint, any two intermediates are independent. The note additionally controls certain triple products under a uniformity hypothesis. **CHECKED** below is a spectral consequence of the pair property, with a relaxation. It is not a spectral claim of the paper.

Let $P$ be a reversible Markov transition with stationary probability $\pi$. Couple $X,Y,M_1,\ldots,M_4$ so that every triple $(X,M_i,Y)$ has law $\pi(dx)P(x,dm)P(m,dy)$. For every real $f\in L^2(\pi)$ put
\[
 U_i=f(M_i)-Pf(X),\qquad A_f=\|f\|_2^2-\|Pf\|_2^2 .
\]
Suppose, for one $0\le\rho<1/3$,
\[
 \sum_{i<j}\mathbb E U_iU_j\ \le\ 6\rho A_f \qquad\text{for every }f.
\]
Then on the complement of the eigenspaces at $1$ and $-1$,
\[
 \|P\|\le \sqrt{\frac{1+3\rho}{3-3\rho}}.
\]
Pairwise independence of the midpoints given $X$ suffices for $\rho=0$. Independence given both endpoints together is a different hypothesis.

## Why it works

**CHECKED.** Take a unit eigenfunction $Pf=\lambda f$, $x=\lambda^2<1$, and $V=f(Y)-P^2f(X)$. Stationarity and the individual path laws give
\[
 \mathbb E U_i^2=1-x,\quad \mathbb E V^2=1-x^2,\quad
 \mathbb E U_i V=\lambda(1-x).
\]
With $c=\sum_{i<j}\mathbb E U_iU_j$, Cauchy–Schwarz gives
\[
 16x(1-x)^2\le[4(1-x)+2c](1-x^2).
\]
Insert $c\le6\rho(1-x)$, cancel $4(1-x)^2$, and obtain $4x\le(1+3\rho)(1+x)$. For a spectral value strictly between $-1$ and $1$, use unit vectors in shrinking spectral intervals. The same three moments converge to those displayed since the mixed moment is $\langle f,(P-P^3)f\rangle$. **CITED** bounded self-adjoint spectral theorem. The only remaining possible spectral points outside the bound are isolated endpoints, hence eigenvalues.

**CHECKED** sharpness. Take independent standard normals $X,G_1,\ldots,G_4$, let $\lambda=1/\sqrt3$, and put
\[
 M_i=\lambda X+\sqrt{2/3}\,G_i,\qquad
 Y=X/3+\sqrt{8/9}\,(G_1+\cdots+G_4)/2.
\]
The three pairwise covariances of $X,M_i,Y$ are $\lambda,\lambda,\lambda^2$ in path order. They give the stationary Gaussian path with transition $z\mapsto\lambda z+\sqrt{1-\lambda^2}G$. Conditional on $X$ the four midpoints are independent. The linear function attains the bound.

**CHECKED · One-path test.** On a single stationary path $(X,M,Y)$ let $B_f=\mathbb E\operatorname{Var}(f(M)\mid X,Y)$, so $A_f=\mathbb E\operatorname{Var}(f(M)\mid X)$. Projection of $\sum U_i$ on the endpoints gives
$16(A_f-B_f)\le4A_f+2c$. Therefore the coupling requires $B_f\ge3(1-\rho)A_f/4$. In fact $B_f\ge b A_f$ for every $f$, for any fixed $1/2<b<1$, suffices by itself for the squared spectral bound $(1-b)/b$ away from $\pm1$.

To see this, write $C_j=\langle f,P^j f\rangle$ for $j=0,1,2$ and center $f$. Predict $f(M)$ by $C_1(f(X)+f(Y))/(C_0+C_2)$ when $f$ is nonzero. The error gives
\[
 B_f\le C_0-2C_1^2/(C_0+C_2),\qquad A_f=C_0-C_2 .
\]
Along unit approximate eigenvectors with $|\lambda|<1$ this bounds the limiting upper ratio by $1/(1+\lambda^2)$. In particular $6C_1^2>(C_0+C_2)(C_0+2C_2)$ for even one test function refutes $b=2/3$ and the four-midpoint estimate with $\rho=1/9$.

## Limits

**CHECKED.** A chain with two closed classes can have the construction inside each class and keep two stationary modes. One must establish simplicity and rule out period two separately. Independent draws conditional on $(X,Y)$ have pair covariance $\mathbb E(\mathbb E[f(M)\mid X,Y]-Pf(X))^2$, which can be large. Pairwise independence alone gives no general triple factorization. The construction in the source, its triple estimates and its applications have not been replayed in Lean.

**CHECKED · Failure of the converse.** Even a strictly positive, positive definite stochastic matrix with all nonconstant eigenvalues below $1/20$ can have $2B_f<A_f$. On a finite projective plane two distinct points determine a unique common orthogonal point. This makes the midpoint predictable even after a small perturbation of the walk. The [worked counterexample](../work/anthropic/b03/transfer-test.md) gives the matrix and constants.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, worth testing.** Normalize a positive transfer matrix by the ground state and take one step of a fixed physical duration. Test the inequality first on a slow gauge-invariant mode. Every coupling must have $c/(6A_f)\ge(3x-1)/(3(1+x))$ on an eigenmode, tending to $1/3$ as $x\uparrow1$. Thus a massless control must defeat any strict uniform margin. This is a falsifier, not a construction. A direct pressure application also needs a bound on the sum of excited eigenvalue powers. See the batch's [transfer test](../work/anthropic/b03/transfer-test.md).
- **Critical slowing down for reversible dynamics (2026-12-22) · ARGUED, untested.** A sequence of centered modes with eigenvalues tending to one precludes the four-way coupling with a fixed margin. Try a low Fourier mode before seeking such couplings for an interacting system.
