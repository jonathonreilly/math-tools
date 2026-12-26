---
name: Eliminating pair correlations by complementary purities
does: Turn four marginal identities into a sharp spinor moment bound and identify its rank threshold.
use_when: Four SU(2) doublets have a real symmetry and the remaining channels span a small real space.
kind: bound
field: Gauge theory and geometric analysis
status: proved
checked: Codex checked norms, charged spectator examples and extremizers by hand. Lean checked the scalar steps of the paper bound and of the separate four-spin extension.
source: "[Sharp moment theorem](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-monopole-degrees-and-infinitely-many-exotic-four-spheres-December-4-2026/build/D-purity.tex#L10-L146) · [Curvature application](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-exact-Yamabe-invariant-of-an-exotic-four-sphere-December-4-2026/build/E-calibration.tex#L130-L163)"
found: 2026-12-26
---

## Statement

PROVED. Let $\psi$ be a unit vector in $(\mathbb C^2)^{\otimes4}\otimes\mathbb C^r$ fixed by $J^{\otimes4}\otimes\mathrm{conj}$ with $J(z,w)=(-\bar w,\bar z)$, $r\ge1$. Number doublets $0,\ldots,3$ and call the last factor $D$. Use Hermitian Pauli matrices $\sigma_h$ of eigenvalues $\pm1$, $Z_{ab}=2i(E_{ab}-E_{ba})$ on $D$, and write $\langle B\rangle=\psi^* B\psi$. Set
$$t_{ij}=\sum_{h,k=1}^3\langle\sigma_h^{(i)}\sigma_k^{(j)}\rangle^2,\quad
d_i=\sum_{h=1}^3\sum_{a<b}\langle\sigma_h^{(i)}Z_{ab}\rangle^2,\quad
m=(t_{01}+t_{02}+t_{03}+d_0)/8.$$
This $m$ is the squared moment in the paper's normalization. Then
$$8m=4\operatorname{tr}\rho_D^2-1+(3d_0+d_1+d_2+d_3)/4,\qquad
\min m=\tfrac18\max(4/r-1,0).$$
Here $\rho_I$ is the reduced density matrix. For $r\le4$ equality holds precisely if every $\rho_{iD}=I_{2r}/(2r)$.

## Why it works

CHECKED. Odd Pauli strings on the complementary triple change sign under the real symmetry. On $iD$ only the scalar part and Pauli times imaginary skew coefficients survive. The squared Hilbert–Schmidt norms on these mixed terms are $2\cdot8=16$. Equal singular values on complementary cuts give
$$(1+\sum_{j<k,\ j,k\ne i}t_{jk})/8=\operatorname{tr}\rho_D^2/2+d_i/16.$$
Add the last three rows and subtract the first. Use $\operatorname{tr}\rho_D^2\ge1/r$. For sharpness pair doublets into two real four-spaces using the fixed forms of $J\otimes J$. Take $\min(r,4)=l$ orthogonal diagonal matrix units $E_{aa}/\sqrt l$ as the first $l$ slices and zeros thereafter. A single $i\sigma_h$ acts by a skew rotation on one side of the matrix, so diagonal slices have zero pairings with its images. Thus $d_i=0$ and purity is $1/l$.

### CHECKED · A four-spin test with charged spectators

This extension is my calculation. Take **any** four-doublet density matrix, including a reduction of a larger system. No reality or purity assumption is required for this part. Keep $T=t_{01}+t_{02}+t_{03}$ and measure the total squared Pauli charge
$$E=\sum_{h=1}^3\left\langle\left(\sum_{i=0}^3\sigma_h^{(i)}\right)^2\right\rangle.$$
For $0\le E\le24$ the exact lower envelope over all states at that value is
$$\boxed{\min T=\frac{\operatorname{dist}(E,[6,18])^2}{36}}.$$
In particular a singlet on these four legs gives $T\ge1$ and hence $m\ge1/8$ in the original setting, independent of spectator dimension. A general invariant density need not be supported on singlets.

**Lower bound.** Let $B$ be the same squared charge expectation on legs 1,2,3. The two-spin identity $\sum_h\sigma_h\otimes\sigma_h=2S-I$ follows by applying the matrices to the four basis vectors, where $S$ swaps the factors. Hence $B=3+4\langle S_{12}+S_{13}+S_{23}\rangle$. The sum of swaps acts by 3 on words of weight zero or three. On each of weights one and two it is the all-ones matrix of size three. This proves $3\le B\le15$. On four legs each of the six pair dot products is at most one, so $E\le12+12$. Writing $x_{jh}=\langle\sigma_h^{(0)}\sigma_h^{(j)}\rangle$ for $j=1,2,3$ gives
$$E=3+B+2\sum_{j,h}x_{jh},\qquad T\ge\sum x_{jh}^2\ge(\sum x_{jh})^2/9.$$
Thus $2\sum x_{jh}\le E-6$ at the low end and $2\sum x_{jh}\ge E-18$ at the high end. As a separate check for a singlet, multiply each vanishing total generator by $\sigma_h^{(0)}$. This gives $\sum_j x_{jh}=-1$ for each of the three axes.

**Sharp examples.** Mix the following states linearly between adjacent endpoints. At $E=0$ take equal weights on the three pairings into two singlets. Each partner of leg zero occurs once, so its correlation matrix is $-I_3/3$. At $E=6$ put a singlet on 1,2 and independent maximally mixed spins on 0,3. At $E=18$ take an independent maximally mixed spin 0 and the other three aligned in one uniformly chosen direction among the six signed coordinate axes. Both middle states have zero correlations with spin 0. At $E=24$ align all four along the same such random direction. The three pair matrices are now $I_3/3$. Charge is affine in the state, the matrices interpolate linearly and their squared norms give the displayed envelope. The first mixture can also be purified with three real spectator labels on the three pairings. The Pauli matrices have zero matrix elements between singlets by rotation symmetry, so $d_0=0$ there.

**Scope of verification.** The swap quadratic forms and the scalar implications from $3\le B\le15$, the expansion of $E$ and the nine-square budget are kernel-checked over an ordered commutative ring in [Singlet.lean](../work/openai/b33/Singlet.lean) (log). I checked the Pauli reduction, partial traces and attaining states by hand. The sharp envelope is not attributed to the paper.

## Limits

At $r=3$ one gets $m\ge1/24$ and at $r=4$ the explicit tensor gives zero. The identities need a pure state with the stated symmetry. The [original elimination check](../work/openai/b33/Purity.lean) covers rational scalar algebra only (log). I did not verify the compactification or metric construction.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED, joint gauge invariance alone fails. Couple each of the four legs to a distinct spectator doublet by a singlet. The eight-leg tensor is invariant but the four-leg marginal is $I_{16}/16$, with $E=12,T=0$. This is already a legal vertex intertwiner for four opposite pairs of fundamental strands in four dimensions. This falsifies a lower bound on $T$ from Gauss invariance alone. For a U(1) control the uniform diagonal mixture of the six weight-two bit strings obeys the one-axis constraint and gives $T=1/3$, with the other axes silent.
- Yang–Mills (2026-12-26) · ARGUED, worth testing. Compute $E$ on the actual positive normalized four-leg conditional state **after** one blocking step. A uniform $E\le6-\eta$ would force $T\ge\eta^2/36$. Inside $[6,18]$ charge alone certifies nothing. This test still needs control of the weight of such channels and a link from local correlations to propagation at positive physical time.
- Existence of highly entangled states with prescribed marginals (2026-12-26) · CHECKED in this symmetry class for the displayed marginals by the diagonal construction.
