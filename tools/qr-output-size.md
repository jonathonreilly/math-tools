---
name: Forcing large primitive orthogonalization outputs
does: Construct small integer matrices for which exact fixed-order orthogonalization must write many large entries.
use_when: A complexity claim counts exact output but may be relying on reduction of common factors.
kind: counterexample
field: Exact linear algebra
status: proved
checked: Primitive coordinate, growth and cancellation bound by hand (Codex)
source: https://hexagonmath.org/2612.08061v2 §7, Theorem 4, pp. 17–19
found: 2026-12-26
---

## Statement

PROVED. For $m\ge n\ge64$, $b\ge1$, $h=b+\lceil\log_2(2m)\rceil$, there is a full-column-rank integer $m\times n$ matrix with entries of absolute value at most $2^{b-1}$ such that any integer orthogonal columns preserving each prefix span require $\Omega(mn^2h)$ bits in separate binary entries. The reduced numerators of unnormalized Gram–Schmidt columns $W$ cost as much, and those of the strictly upper triangle of $U$ in $A=WU$, $U$ unit upper triangular, cost $\Omega(n^3h)$.

## Why it works

PROVED construction. Put $s=\lfloor n/32\rfloor$, $k=2s$, $\ell=4s$, $H=2^{b-1}$, $p$ the largest power of two at most $m/4$. Use consecutive row blocks $p,p,\ell+1$. In column $k$ put $H\mathbf1$ in the first block. In each other column through $\ell$ put a different orthogonal Hadamard sign column times $H$ in the second block. Give every such column including $k$ entries $f_j+f_{j+1}$ in the third block, with $f_j$ standard units. Other entries vanish. Complete using distinct coordinate vectors outside the first $\ell$ rows of the third block, using as many first-block rows as possible. The excluded triangular minor ensures independence.

CHECKED. The leading Gram matrix has diagonal $d=pH^2+2$ and adjacent diagonals one. Put $c_0=0,c_1=1,c_{u+1}=dc_u-c_{u-1}$. Then $z_j=\sum_{t\le j}(-1)^{j-t}c_t A[:,t]$ is orthogonal to earlier columns and primitive because its first third-block coordinate is $\pm1$. For $j=k+a$, $\lceil s/2\rceil\le a<s$, the first block repeats $\pm Hc_k$. The corresponding entries in $W$ and coefficients against added first-block units in $U$ have denominators before reduction $c_j,c_{j+1}$ respectively. For either index $q$ there, $c_q=c_{q-k}c_{k+1}-c_{q-k-1}c_k$ and consecutive terms are coprime. Thus cancellation leaves numerator at least $c_{2s}/c_s\ge(d-1)^s$. There are order $n$ such columns, order $m$ first-block coordinates and order $n$ added probes.

## Limits

This is an output lower bound with fixed order. A shared circuit for repeated entries or a different ordering changes the problem. I did not check the normalized-factor corollary.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. A size warning for explicit rational certificates only. Test for repeated coefficients that can be shared before concluding an intrinsic barrier. No physical estimate.
