---
name: A nonuniform offset table with four bijective projections
does: Build a histogram invisible to either signed coordinate correction but incompatible with short inactive lines.
use_when: Rotated tests need both signs and must still detect a constant local output.
kind: construction
field: Discrete Fourier analysis and tilings
status: proved
checked: Codex checked the character count and mixed-difference obstruction. Full layout and source Lean proof not replayed.
source: https://arxiv.org/pdf/2612.35666v1 §3.2 and https://slef.github.io/one-tile-paper/slop.pdf §6 (4) and Lemma 12 pp. 19–21
found: 2026-12-26
---

## Statement

PROVED. For distinct primes $a,b\equiv1\bmod4$ at least 13, let $P=\mathbb F_a\times\mathbb F_b$ and $\mu(i,j)=1+\chi_a(i)\chi_b(j)$ with quadratic characters zero at zero. Make a list of $ab$ entries $e=(i,j)$ with these multiplicities. One can attach offsets $\rho=(u,v)$ to occurrences so that each of $(i\pm u,j),(i,j\pm v)$ lists $P$ once. Yet if $0<L<b$ and $a\nmid L$, no nonnegative integer histogram $N$ of mass $L$ on $P$ has $N*\mu$ identically $L$.

## Why it works

PROVED. In a row of prime length $r$, multiplicities are $1+\sigma\chi_r$ with $\sigma=0,\pm1$. For zero use zero offsets. Otherwise index by $x$, put $e(0)=0$ and $e(x)=c_{\chi_r(x)}x$ off zero. Choose $c_+,c_-$ of characters $\sigma,-\sigma$ with $2c_\pm-1$ nonzero squares. Use offset $x-e(x)$. Addition recovers $x$, subtraction multiplies each character class by a square, and the original list hits each nonzero target of character $\sigma$ twice. Assign row and column offsets separately on the same occurrence set.

CHECKED. Counting $(z-y)(z+y)=1$ gives $\sum_y\chi_r(1+y^2)=-1$. Removing zero leaves sum $-2$ on $r-3$ nonzero terms, so $(1+y^2)/2$ realizes both characters for nonzero $y$. For the obstruction, each marginal character has nonzero Fourier transform off zero by scaling and Fourier inversion. Thus all mixed frequencies of $N$ vanish. All rectangular differences vanish, giving $N(i,j)=u_i+v_j$ with nonnegative integers by subtracting the minimal entry in column zero. Then $L=b\sum u_i+a\sum v_j$ is impossible.

## Limits

ARGUED. In the tiling application an inactive line would give the forbidden convolution after summing over monitored outputs. Establish that implication for the particular windows first. The histogram lemma alone does not supply the encoding.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. Integrality is critical. The constant real histogram $L/(ab)$ passes the convolution exactly.
- Connected single-polyomino undecidability (2026-12-26). ARGUED, open as a rotation-compatible activity gadget. Test whether the new geometry still realizes the four bijections.
