---
name: Conditional affine walks with delayed wrap tests
does: Expand a walk on a pinned slice into permutations chosen before the pin is known.
use_when: A rare retention event makes rejection costly and the identifier becomes available late.
kind: construction
field: Space complexity
status: proved
checked: CHECKED by Codex by solving for the missing column and the unique integer lift
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Derandomization-of-Logarithmic-Space-L-equals-RL-equals-BPL-September-23-2026/paper.pdf §6, conditional averaging and validated walk variants
found: 2026-12-22
---

## Statement

PROVED · Fix $H\ge3,\ 0\le r<H$, prime $P$, $1\le L\le P$ integral. Sample a uniform matrix $A=[b,F]$ over $\mathbb F_P$ with $H$ rows and $F$ of column rank $r$. Pin $v=(1,u)^t$ by requiring the least nonnegative coordinates $w=Av$ to lie in $[0,L)^H$. On the conditional law take a half-lazy uniform walk on the elementary unit shears with both signs and unit translations with both signs. On coordinates $(F,w)$ apply $(M,c)$ by
$$
 (MF\bmod P,\ Mw+c\bmod L).
$$
For fixed $2\le s<\infty$ the averaging operator satisfies
$\|K^d-\Pi\|_{s\to s}\le2^{1-2/s}(1-\gamma_H)^{2d/s}$
for a positive constant independent of the pin and moduli. Each word expands into at most $C_H^d$ full-law permutations independent of $v$, with exactly one passing the delayed tests for each allowed input.

## Why it works

CHECKED · Given $F,w$, recover $b=w-Fu$ uniquely, so the slice is a product. A spare column makes the determinant of a frame change adjustable to one. Translations finish transitivity even for different moduli. CITED · Shalom's linear and relative Kazhdan bounds give a uniform gap, via the paper's projection onto common translation invariants. Interpolation gives the displayed norm.

For each generator guess bounded $z\in\mathbb Z^H$ and permute $A\mapsto MA+(c+Lz)e_1^t\bmod P$. Test $0\le Mw+c+Lz<L$ in integers when the pin becomes available. Exactly $z=-\lfloor(Mw+c)/L\rfloor$ works. Give every surviving word its original probability. Sum valid branches before taking the norm.

## Limits

CHECKED · Averaging over the guesses would lose mass. At $r=H$ the determinant is conserved. Multiple pins on one frame need a different transitivity proof. I did not replay the external group bounds or the nested workspace implementation.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No direct use. Even a uniform gap for permutations of auxiliary variables would need a comparison of Dirichlet forms to physical time. Test the distinction on one unconstrained Haar link, where arbitrary resampling has gap one regardless of the time coupling.
