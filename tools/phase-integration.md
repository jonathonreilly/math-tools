---
name: Spectral averaging with a moving dissipative diagonal
does: Recover the integral of a projected inverse even when the real shift also changes absorption.
use_when: The derivative of each artificial loss is bounded by a constant times the square root of that loss.
kind: bound
field: Spectral averaging
status: proved
checked: Derived the explicit error and the passive limit (Codex, by hand)
source: OpenAI 261 [§3, phase integration and probe profile](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pure-Point-Spectrum-for-the-Two-Dimensional-Anderson-Model-at-Every-Positive-Disorder-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. For $d\times d$ complex $D(s)$ of class $C^1$ on $[a,b]$, use $\Im D=(D-D^*)/(2i)$. Suppose

$$
 -\Im D>0,\quad -\Im D\ge\tau\operatorname{diag}_J(a_i),\quad
 D'=P_J-i\tau\operatorname{diag}_J(a_i'),\quad
 0\le\tau\le1,\quad a_i\ge0,\quad |a_i'|^2\le C a_i .
$$

Here $P_J$ selects a fixed set of coordinates, with diagonals zero elsewhere. CHECKED with explicit constants,

$$
 \int_a^b\operatorname{Tr}_J\Im(D^{-1})\,ds
 \le 2\pi d+C\tau |J|(b-a).
$$

Strict positivity may be relaxed to semidefiniteness with almost everywhere invertibility.

## Why it works

CHECKED. Sum the arguments of eigenvalues in the lower half-plane with multiplicity to obtain a phase in $(-d\pi,0)$ with derivative $\Im\operatorname{Tr}(D'D^{-1})$. This choice avoids jumps of a principal scalar argument. For $G=D^{-1}$, $x_i=(\Im G)_{ii}$, use $\Im G=G^*(-\Im D)G$ to get $x_i\ge\tau a_i |G_{ii}|^2$. Hence the error per site is at most $\sqrt{C\tau x_i}\le(x_i+C\tau)/2$, including at zeros. Integrate, then use $D-i\epsilon I$ and Fatou for the passive case.

## Limits

ARGUED. A linear cutoff running to zero with nonzero slope fails the squared-derivative condition. A quadratic taper works. The phase budget grows with the full matrix dimension. I did not audit every profile restriction in the cell construction.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, diagnostic only. No direct physical-parameter average appears in the target. Smearing over coupling would require a separate argument back to the prescribed sequence. A volume-sized phase budget already fails the fixed-error test.
