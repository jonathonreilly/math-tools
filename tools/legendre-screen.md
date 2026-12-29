---
name: Laplace–Legendre screening by a two-variable minorant
does: Replace a singular many-particle repulsion by a linear radial bound and a constant screen.
use_when: A pair penalty depends on two radii and an angle and the diagonal cost of a positive kernel is affordable.
kind: bound
field: Mathematical physics
status: proved
checked: CHECKED by Codex by hand for the kernel and constants and with Lean 4.36.0 for the integer digit tests on all eleven cells (Screen.digits, no axioms).
source: https://doi.org/10.5281/zenodo.25652566 §5, Lemmas 5.1–5.3 and Theorem 5.4, pp. 10–12
found: 2026-12-26
---

## Statement

**PROVED.** Let $x_1,\ldots,x_N$ be pairwise distinct in $\mathbb R^3$, $N\ge2$. Put $r_i=|x_i|$, $R=\sum r_i$, $d_{ij}=|x_i-x_j|$. Then
\[
\sum_{i<j}(r_i^2+r_j^2)/d_{ij}\ge(791N-1427)R/1000.
\]
For $N\ge7$ adding $1/2$ to every numerator and subtracting $4R$ from the sum gives at least $4N/7$.

## Why it works

For a pair set $s=r_i+r_j$, $v=4r_ir_j/s^2$, $t=\widehat x_i\cdot\widehat x_j$, $w=(1+t)/2$. Terms with $v=0$ need no angle. The quotient divided by $s$ is $(1-v/2)/\sqrt{1-vw}$. Minorize it by
\[
m=.791+.425vP_1(t)+.04vP_3(t)+(.0605v^2+.1105v^4)P_2(t)
\]
with $P_\ell$ the usual Legendre polynomials normalized at 1. For each of the four terms with $k\ge1$, the kernel $sv^kP_\ell$ is positive semidefinite. Set its value at a zero radius to zero, including on the diagonal. Represent $s^{1-2k}$ by the Laplace integral of $u^{2k-2}e^{-us}/(2k-2)!$ and use spherical harmonics. Its diagonal is $2r_i$, so off-diagonal unordered pairs cost at worst $-R$ per unit coefficient. The nonconstant coefficients sum to $.636$. Cauchy and $\sum d_{ij}\le(N-1)R$ give $\sum1/d_{ij}\ge N^2(N-1)/(4R)$. AM–GM closes since $(.791N-5.427)(N-1)\ge.66>32/49$ at and above seven.

**CHECKED** independently of the paper's Bernstein tables. On a cell with endpoints $(a,b;c,d)/8$, substitute $v=(a+bx)/V,w=(c+dy)/W$ with $V=8(1+x),W=8(1+y)$, $x,y\ge0$. Multiply $(1-v/2)^2-(1-vw)m^2$ by $4000^2 V^9 W^7$. In the resulting integer polynomial the degrees are at most $(9,7)$. Each coefficient has magnitude below $2^{92}$ by the coefficient sum norm (each linear numerator including $2(c+dy)-W$ costs at most 16, both cleared factors $4000mV^4W^3$ and $4000(1-v/2)V^4W^3$ cost less than $2^{41}$). Set $x=2^{100},y=x^{10}$. The first negative coefficient, if any, would give a base-$x$ digit above $x/2$, or a negative evaluation. The Lean file `work/Screen.lean` checks nonnegative evaluations and all 80 digits on each of the 11 rectangles of (56). For reproduction the endpoint quadruples $(a,b,c,d)$ are
$$
(0,4,0,8),\ (4,6,0,4),\ (6,8,0,2),\ (6,8,2,4),\ (4,6,4,6),\ (4,5,6,8),
$$
$$
(5,6,6,8),\ (6,7,4,6),\ (7,8,4,5),\ (7,8,5,6),\ (6,8,6,8).
$$
The substitutions cover their closures by continuity.

## Limits

The degree, norm estimate, cell coverage and analytic deduction are hand checks. The kernel test covers the encoded integers only. No many-electron operator proof was replayed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested. For SU(2) try normalized characters on relative holonomies in place of harmonics, with a radial Gram factor from the block scale. Reject a proposed minorant if its diagonal loss adds once per microscopic plaquette after the volume subtraction.
- Ionization conjecture (2026-12-26) · ARGUED, open. To obtain bounded excess as charge grows one would first need a linear coefficient approaching one. The fixed .791 slope cannot give this.
