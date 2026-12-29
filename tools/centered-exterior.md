---
name: Centering a cubic constraint before restricting a quartic
does: Converts a coupled system into a linear kernel and a quadric and gives the component count in size four.
use_when: A graded recurrence gives cubic and quartic equations on tensors with two alternating index sets.
kind: algebraic
field: Algebraic geometry
status: proved
checked: CHECKED by Codex by a dual rank computation, restriction of the top pairing and a separate orbit argument.
source: https://doi.org/10.5281/zenodo.25652332 §§4.1, 4.5.3–4.6, Theorems 4.18–4.24 and Remark 4.27, pp. 30–33
found: 2026-12-26
---

## Statement

**PROVED.** Over an algebraically closed field of characteristic zero take four-spaces $U,V$ and $X_i=\Lambda^iU\otimes\Lambda^i V$. Multiply by wedging in both factors, so multiplication commutes. For $S\in X_1,D\in X_2$ impose $c_3=c_4=0$, where $c_0=1,c_1=S$ and
$$(j+2)c_{j+2}=S c_{j+1}-2D c_j.$$
Write $a=S^2/2$ and $y=a/3-D$. Equivalently
$$y\in K_S=\ker(S\cdot:X_2\to X_3),\qquad 9y^2=2a^2\in X_4.$$
For $\operatorname{rank}S=0,1,2,3,4$ the fibre dimensions are $35,26,22,19,19$. The reduced affine variety has dimension 35.

## Why it works

**CHECKED.** $c_2=a-D$, $c_3=Sy$, and then $2c_4=-D(a-D)$ with $ay=0$. To compute the kernel, dualize via the perfect complementary pairings. The transpose multiplies $T\in X_1$ by $S$. Put $S$ into diagonal form with $r$ ones and zeros elsewhere, denoting the entries by $s_i$. Each $T_{ij}$ for $i\ne j$ vanishes in this transpose kernel if any active index lies outside $\{i,j\}$. The remaining equations are $s_iT_{jj}+s_jT_{ii}=0$ for $i\ne j$. The nullities are $16,7,3,0,0$. Thus $\dim K_S=36-16+\text{nullity}$.

The symmetric pairing on $X_2$ is perfect in dimension 36. Its restriction has rank at least $2\dim K_S-36\ge4$. Hence the quadric has points, drops one dimension and is irreducible, since any product of two affine linear polynomials has quadratic part of rank at most two. Add $r(8-r)$ for the base to get $35,33,34,34,35$.

## Limits

**CHECKED hand extension.** Each stratum is the image of $\mathrm{GL}(U)\times\mathrm{GL}(V)$ times the fibre at a fixed rank representative, by equivariance of both exterior products. Hence each is irreducible. **CITED** height gives every component dimension at least $52-17=35$. Only the rank-zero and rank-four closures can be components. Both have dimension 35 and are distinct since rank zero is closed. Thus there are exactly two for this reduced variety. The paper explicitly stops short of that count. I did not formalize the extension, replay its stronger rank-12 certificates or establish multiplicities.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No immediate use. The useful ingredient here is a perfect middle-degree pairing in fixed dimension. An analogous change of variables would still need a uniform integral bound.
