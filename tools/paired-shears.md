---
name: Paired integral shears with a quadratic correction
does: Adjust a lower block to first-order accuracy while preserving determinant and integral equivalence.
use_when: Large opposite shears cancel at leading order but a small reverse block feeds back at order one.
kind: construction
field: Arithmetic matrix approximation
status: proved
checked: CHECKED by Codex by expanding the two-block multiplication and propagating the rounding errors.
source: https://arxiv.org/pdf/2612.36054v1 §4.1, Lemma 6, pp. 16–17, (4.1)–(4.3)
found: 2026-12-26
---

## Statement

PROVED (two-block step). Use entrywise max norm. Let $X=\left(\begin{smallmatrix}A&U\\C&D\end{smallmatrix}\right)$ with fixed block sizes, $A=D_1+e(f_1D_1+E_1)$, $D=D_2+e(f_2D_2+E_2)$. Here $e\downarrow0$, $D_i$ fixed positive rational diagonal, $E_i,C,U/e^2$ uniformly bounded independently of the fixed shifts $f_i$. For bounded target $W$ put $G=W-C$, $\alpha=f_1-f_2$ and
$$R(B)=BD_1^{-1}E_1-E_2D_2^{-1}B-BD_1^{-1}(U/e^2)D_2^{-1}B.$$
Require $|\alpha|\ge\max(1,\|G\|+\sup_{\|B\|\le1}\|R(B)\|,2\,\mathrm{Lip}_{\|B\|\le1}R)$ uniformly. There exist integral lower unitriangular block multipliers on the left and right with off-diagonal blocks $O(1/e)$ bringing the lower block to $W+O(e)$ and keeping the diagonals $D_i+O(e)$ and $U$ unchanged.

## Why it works

CHECKED. With left block $P=JD_1^{-1}$ and right block $-Q=-D_2^{-1}J$, the increment is $PA-DQ-PUQ=\alpha B+R(B)$ for $B=eJ$. Iterate $(G-R(B))/\alpha$ from zero, rounding after each step to mesh $e$ and clipping to the unit box. The fixed-point error after $n$ steps is at most $2^{-n}+e$. Take $n=\lceil\log_2(1/e)\rceil$, round $B/e$ to multiples of a common denominator $m$ of both inverses, and use this as $J$. The error in $B$ is at most $(2+m/2)e$. Both diagonal changes contain $U$ times a single shear. Integral unimodular operations preserve Smith data whenever the starting matrix is integral after a common rescaling.

## Limits

ARGUED. The constant depends on the shifts and denominators. Dropping the quadratic term is unsafe even for $U=e^2$ in scalar blocks. I did not verify the full many-block induction or claimed global approximation rates.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, no direct use. These shears can change singular values dramatically. Preserving a determinant cannot control the normalized fourth trace.
