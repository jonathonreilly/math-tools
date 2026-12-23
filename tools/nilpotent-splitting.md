---
name: Cyclic nilpotent extension with independent end actions
does: Perturb repeated nilpotent blocks into one cyclic block while recovering two prescribed end operators by polynomials.
use_when: You need both communication between copies and nearly independent control on separated copies.
kind: construction
field: Operator theory
status: proved
checked: Codex reconstructed the cancellation, dimension count, reach argument and operator norm loss by hand.
source: https://github.com/anthropics/formal-math/blob/main/isp-hilbert-spaces/paper.tex §2 and Lemmas 3.1–3.2
found: 2026-12-22
---

## Statement

**PROVED.** Let $t$ be cyclic nilpotent on a complex Hilbert space $K$ of dimension $d\ge1$, $t^d=0$, and $0<\tau\le1-\|t\|$. Let $B_t$ be the operator unit ball in $t^2\mathbb C[t]$. Choose $L\ge1$ so each $A\in B_t$ can be written $t^2p(t)$ with $\sum(i+1)|p_i|\le L$ (finite by the cyclic basis and compactness).

There are $D\ge2d+1$, a cyclic nilpotent contraction $S$ on $K^D$, and $\mu>0$ with

* $\|S-I_D\otimes t\|\le\tau$,
* for any $A_-,A_+\in B_t$, some $G\in B_S$ is within $24L\tau$ of $\operatorname{diag}(A_-,0,\ldots,0,A_+)$,
* for $\|v\|,\|w\|\le2$, $\min(\|v_0\|,\|w_{D-1}\|)\ge1/(2\sqrt2)$, some $G\in B_S$ satisfies $\Re\langle Gv,w\rangle\ge\mu$.

## Why it works

**CHECKED.** Keep end multipliers $-1,1$. For integer $\nu\ge d\tau^{-d}$, truncate $(1-z^2)^{-1/\nu}$ below degree $d$ to $g$. Each nonconstant coefficient is at most $1/\nu$ by the binomial recurrence. The sum of their absolute contributions for $|z|\le1/\tau$ is at most $(d-1)\tau^{-d}/\nu<1$. Factor $g$ into $1-uz$ and insert $\nu$ copies of the list between the ends, padding with zeros. Thus all interior $|u|\le\tau$ and $\prod(1-u_jz)=1\bmod z^d$.

Put $x=I_D\otimes t$ and $(yv)_j=u_jtv_j+\tau v_{j-1}$ with zero incoming boundary. The commuting factors $y-u_jx$ kill successive slots, so expansion gives $y^D=0$. The vectors $x^iy^je_0$ ($i<d,j<D$, cyclic seed in slot zero) are a basis by triangularity with diagonal coefficient $\tau^j$. Link the end of each $x$ chain to the next start with weight $\epsilon>0$ small in this **fixed** basis. This gives $S^d=\epsilon y$ and the norm tolerance.

For $\sigma=E_+-E_-$, the signed difference of end projections, $\|y-x\sigma\|\le2\tau$. Hence $(y^2\pm Sy)/2$ are in $S^2\mathbb C[S]$ and approximate $x^2E_\pm$ within $(6+3)\tau/2$. Multiplying by $p_\pm(S)$ costs at most $L$ and replacing $p_\pm(x)$ costs $L\tau$ per end by telescoping. Total error $\le11L\tau$. Divide by $1+12L\tau$ to restore the unit ball.

The range of $S^{d^2}$ misses vectors with nonzero first slot and its kernel contains the last slot. In a single chain the latter kernel is the range of $S^{dD-d^2}$. Since $dD-d^2\ge d^2+1$, $S^2\mathbb C[S]v$ contains the last slot. Send $v$ to the last component of $w$, normalize, then use compactness of the allowed pairs to obtain $\mu$.

## Limits

$D$ can be $\nu(d-1)+2d+1$. Neither the polynomial coefficients nor $\mu^{-1}$ have dimension-free control here. Positive self-adjoint nilpotents are zero. The contrast with normal operators is essential.

## Tried on

- **Yang–Mills (2026-12-22) — CHECKED, failed for direct transfer.** A positive self-adjoint transfer matrix cannot have the nonzero nilpotent chains required here. No uniform spectral estimate follows from the construction.
