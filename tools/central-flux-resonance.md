---
name: A near-alternating mode that breaks a projection bound
does: Exhibit linear growth of a central-trace projection constant despite invertibility on every odd grid.
use_when: An interface recurrence has a cyclic shift near minus one and cellwise smoothness is the only regularity assumed.
kind: counterexample
field: Discontinuous Galerkin approximation
status: proved
checked: CHECKED by Codex via the sine and cosine modes of the shift and the scaling of the broken seminorm.
source: https://arxiv.org/pdf/2612.36040v1 Appendix B, pp. 31–33, (B.9)–(B.16)
found: 2026-12-26
---

## Statement

PROVED. On the periodic unit interval use $N\ge3$ odd equal cells of width $h=1/N$ and even degree $k\ge2$. Let $Qv$ be cellwise degree at most $k$, matching moments against degrees below $k$ and the arithmetic mean of the two traces at every interface. There is no $N$-independent bound
$$\|v-Qv\|_2\le C h^{k+1}|v|_{H^{k+1}(\mathcal T_h)}$$
on all piecewise $H^{k+1}$ functions, where the seminorm sums the squared cellwise top derivatives. The best constant grows at least as a positive $k$-dependent multiple of $\cot(\pi/(2N))$.

## Why it works

CHECKED. Write $L_j$ for the Legendre polynomial normalized at one. On each cell, in the affine coordinate on $[-1,1]$, set $v_i=c_iL_{k+1}$. Orthogonality forces $(Qv)_i=a_iL_k$. Endpoint parity gives $(I+S)a=(I-S)c$ for the cyclic shift $S$. Choose $c_i=\cos(2\pi i(N-1)/(2N))$. The shift acts by rotation on its sine-cosine plane so the ratio of the two chord lengths gives $\|a\|/\|c\|=\cot(\pi/(2N))$. Orthogonality contributes $h\|a\|^2/(2k+1)$ to squared error while the proposed squared right side without $C$ is a fixed multiple of $h\|c\|^2$.

## Limits

ARGUED. This uses jumps. It cannot refute the smoother global estimate in Appendix C. With fixed bias $\theta\in[0,1]$ away from $1/2$, the left matrix $\theta I+(1-\theta)S$ has least singular value at least $|2\theta-1|$. I did not audit the LDG applications.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, untested diagnostic. If a multiscale matching proposal inverts a temporal adjacent-slice average, feed it the highest periodic frequency before accepting any uniform inverse estimate. Even periods have an exact alternating kernel. One must first show the mode belongs to the proposed physical subspace.
