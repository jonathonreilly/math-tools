---
name: Count crossings in a centered transfer moment
does: Bound the entire excited trace by two within-cell moments and two different norms of the intervening block.
use_when: Two modes of concentration have controlled local spectra and small interaction but no global short-time trace estimate.
kind: decay-and-gaps
field: Operator theory and lattice field theory
status: conditional
checked: CHECKED by Codex by rank-one subtraction, closed block walks and a commuting equality test. Lean checks the degree-eight count, polynomial and scalar budget only. The Wilson estimates are open.
source: [Inspiration only, successive form costs](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-scalar-curvature-and-uniform-codimension-two-width-September-23-2026/build/appendices/shield-global.tex#L235-L329)
found: 2026-12-22
---

## Statement

CHECKED · Hand derivation here from the question raised by [form maximum](form-maximum.md). The paper does not state this trace comparison. Let $A$ be nonzero compact positive semidefinite, $m\ge2$ an integer with $\operatorname{Tr} A^m<\infty$, and $0<L\le\|A\|$. Choose $0\le R\le A$ of rank at most one, put $S=(A-R)/L$, and split the Hilbert space orthogonally into two cells. Write
$$
S=\begin{pmatrix}V&C\\ C^*&W\end{pmatrix},\qquad
\max(\|V\|,\|W\|)\le a,\quad\|C\|\le b,\quad \|C\|_{\rm HS}^2\le s .
$$
Assume the three bounds finite and nonnegative. Then, counting every eigenvalue with multiplicity,
$$
M_m=\frac{\operatorname{Tr}A^m}{\|A\|^m}-1
\le\operatorname{Tr} S^m
\le\operatorname{Tr} V^m+\operatorname{Tr} W^m+
2s\sum_{j=1}^{\lfloor m/2\rfloor}\binom m{2j} a^{m-2j} b^{2j-2}.
$$
Use $0^0=1$. For $m=8$ it suffices to have $a\le1/4,\ b\le1/16,\ s\le1/128$ and $\operatorname{Tr} V^8+\operatorname{Tr} W^8\le1/5000$ to get $M_8\le1/3000$.

## Why it works

By min–max, restricting one more direction to the kernel of $R$ yields $\lambda_{i+1}(A)\le\lambda_i(A-R)$ with indexing from 1. No known vacuum vector is needed. In the trace expansion the two words with no change of cell give the pure moments. Every other closed word has $2j$ crossings. Place any two crossing factors in Hilbert–Schmidt norm and every other factor in operator norm. The trace ideal inequality bounds the absolute trace by $sa^{m-2j}b^{2j-2}$. Choose the initial cell and the positions of the changes. This also works for $m=2$. A sharper version uses each cell's own bound at its stays, retaining the same two crossing costs. For scalar blocks $V=W=a$, $C=b\in[0,a]$, $s=b^2$, the upper bound is exact by the eigenvalues $a\pm b$.

CHECKED · A simultaneous example has six coordinates in either cell, $V=W=I/4$, and $C$ diagonal with two entries $1/16$ and the rest zero. Append an orthogonal top coordinate of $A$ with value 1 and subtract it exactly, taking $L=1$. Then $s=1/128$, the pure sum is $12/4^8<1/5000$, and the mixed bound is attained. Diagonalizing the two coupled pairs gives exactly $2[(5/16)^8+(3/16)^8]+8/4^8$ for the total.

CHECKED · For an integral kernel there is an explicit trial. Take $h$ with $z=\langle h,Ah\rangle>0$, $f=Ah$, $R=|f\rangle\langle f|/z$, $L=\|f\|^2/z$. Cauchy for the positive form gives $R\le A$, and $L=\|R\|$. For real positive $f$ almost everywhere, multiplication by $f/\|f\|$ is a unitary from $L^2(d\nu)$ to the original $L^2(dx)$ for $d\nu=f^2dx/\|f\|^2$. The residual kernel in this new measure is
$$
S_\nu(x,y)=zA(x,y)/(f(x)f(y))-1.
$$
When $h>0$ the first term is the joint density of the two ends of the $h$-weighted slab divided by the product of its marginals. Use the **new** measure for the block norms. In particular $s$ is bounded by the integral of the squared centered kernel over the cross rectangle, without any supremum over boundary conditions.

## Limits

A poor trial makes $L$ too small. An unrestricted short-time Hilbert–Schmidt cost may diverge. For $A=\operatorname{diag}(1,1/2,\ldots,1/2)$ with $N$ copies of $1/2$, perfect separation and exact removal still leave $N2^{-m}$ in the pure moments. Norm contraction alone cannot certify a trace. A direct check of a trial is the Rayleigh quotient of a single cell indicator in $S_\nu$ normalized by its cell probability. A value above $a$ invalidates that calibration.

CHECKED · [Lean source](../work/openai/b22/Transfer.lean) and kernel log cover the counts at length eight, the polynomial identity and the rational threshold. The min–max and operator arguments are by hand.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED Open, worth trying. On each of the four rectangular shapes take $A=T^t$, $8t\le D$. Normalized eigenvalue powers decrease, so the bound gives a doubling cost at most $2/3000$ on that shape. Use a trial obtained by evolving a positive boundary function. Test the mixed Hilbert–Schmidt cost before the eighth powers. A split by raw straight loops alone is nearly proportional on slow modes, as [loop compression](loop-compression.md) shows. No cutoff-independent estimates on the remaining cells are supplied.
- ARGUED · For exponential mixing at phase coexistence, a second near-unit eigenvalue forces failure of these bounds regardless of the trial, which is a useful diagnostic.
