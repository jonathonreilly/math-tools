---
name: Racah ball bounds by disk overlap
does: Bound symmetric code dimension even with degenerate errors by taking the planar limit of a squared twirl.
use_when: Low-degree sectors multiply with bounded support and the normalized spectral kernels have a Bessel limit.
kind: bound
field: Quantum error correction
status: proved
checked: Codex checked the double evaluation, disk Fourier factors and endpoint comparison, correcting two normalizations.
source: https://arxiv.org/pdf/2612.37222 §§II–III, Lemmas II.1, III.2–3 and Theorem III.1, pp. 2–4
found: 2026-12-29
---

## Statement

PROVED using CITED SU(2) twirl eigenvalues. In $\operatorname{Sym}^n(\mathbb C^2)$ let $P$ project onto a $K$-dimensional code, with $PEP$ scalar on the code for every operator in spin sectors $0,\ldots,2\ell$ of conjugation, $2\ell\le n$. Put $N=n+1$, $d_r=2r+1$, $x_r=r(r+1)$ and
\[
 R_r(a)=\sum_{k=0}^{\min(r,a)}\frac{(-1)^k}{(k!)^2}
 \prod_{j<k,\,j\ge0}\frac{(x_r-x_j)(x_a-x_j)}{n(n+2)-j(j+2)}.
\]
Set $h=\sum_{r\le\ell}d_rR_r$, $h^2=\sum_{r\le2\ell}g_rd_rR_r$. If $h$ has no zero on $0,\ldots,2\ell$ then $K\le N\max_{a\le2\ell}g_a/h(a)^2$. For fixed $K\ge2$, detection through $2t$ forces $\liminf n/t^2\ge K$ as $t\to\infty$.

## Why it works

For a Hilbert–Schmidt orthonormal basis of sector $r$ put $T_r X=\sum_E E^*XE$. It acts on sector $a$ by $d_rR_r(a)/N$. With $A_a$ the squared norm of the sector of $P$, detection gives $\langle P,T_rP\rangle=A_r/K$. Evaluating $\|(\sum_{r\le\ell}T_r)P\|^2$ spectrally and by expanding the square gives $\sum h(a)^2 A_a=(N/K)\sum g_a A_a$. The scalar term makes division safe.

For $n/\ell^2\to c\ge\sqrt3$ finite, the factorial series converges uniformly on bounded scaled windows to $J_0(2ra/(c\ell^2))$. Thus $h(a)/\ell^2$ approaches $H(u)=2J_1(2u/c)/(2u/c)$ at $u=a/\ell$. Orthogonality makes $d_a h(a)^2/[N^2(\ell+1)^2]$ a probability. Its scaled density limit $2uH(u)^2/c^2$ has mass one by Plancherel, giving tightness. With $|R_r|\le1$ (normalized unital positive twirl), the inverse transform gives $g_r/\ell^2$ tending uniformly for $r\le2\ell$ to the fractional unit-disk overlap $L(r/\ell)$.

CHECKED. For $f=1_D/\pi$ and transform $\int e^{-ix\cdot\xi}f(x)\,dx$, $L=\pi f*f$, so $\widehat L=\pi\hat f^2$, correcting the factor and missing square on p. 4. Radial inversion indeed yields $\frac12\int_0^\infty z\hat f(z)^2J_0(uz)\,dz$. Convexity gives $L(u)\le1-u/2$ on $[0,2]$. The disk coordinate variance $1/4$ gives $H\ge1-u^2/(2c^2)>0$. Its squared lower bound exceeds the chord since $1/2-u/3+u^3/36\ge1/18$. For a violating sequence choose $\max(\sqrt3,\limsup n/t^2)<c<K$ after extraction and $\ell=\lfloor\sqrt{n/c}\rfloor$. With the paper's $M=\max \ell^2g_a/h(a)^2\to1$ the final bound uses $NM/\ell^2$, correcting the last denominator.

## Limits

The kernel limit uses the stated scaling. A zero in the finite denominator blocks the ratio argument. I did not rederive the representation-theoretic identification of physical errors or the general qudit extension.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Open diagnostic for a fixed-spin Wilson block. First test the analogue of scalar compression on every allowed boundary multiplicity. If it fails, the double evaluation supplies no bound. This is especially relevant to the unresolved leading constant for shortest permutation-invariant codes.
