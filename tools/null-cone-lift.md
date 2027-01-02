---
name: Polynomial lifting of a null screen identity
does: Turn pointwise longitudinal ambiguity on a Lorentz cone into polynomial longitudinal terms and a trace.
use_when: A two-slot symbol vanishes on transverse tests on shell and auxiliary-vector denominators would destroy locality.
kind: algebraic
field: Lorentzian geometry
status: proved
checked: Codex checked the two descents, degrees and dimension-three obstruction by hand.
source: https://arxiv.org/pdf/2612.35885v1 §III Thm. 1 and App. A Lemma 2, pp. 14–15
found: 2026-12-26
---

## Statement

PROVED. On a real Lorentz space of dimension $D\ge4$, write $x=\ell^\flat,\ q=g(\ell,\ell)$. Suppose a polynomial covariant two-tensor $T(\ell)$, with optional spectator indices, belongs to $x\otimes V^*+V^*\otimes x$ at every nonzero null $\ell$. Then identically
$$
T=x\otimes A+B\otimes x+qS
$$
with polynomial coefficients. In homogeneous degree $m$, the three degrees are $m-1,m-1,m-2$, negative meaning zero. In particular the cubic derivative of a quadratically transported screen tensor gives a coefficient identity by polarization.

## Why it works

CHECKED. Split by dilation. Wedge with $x$ separately in the two slots, writing $a,b$ for the commuting differentials. Divide $abT$ by $q$ in the time variable. Both signs of null time kill the linear remainder. Hence $abT=qU$, $aU=bU=0$. For polynomial degree $k$ and exterior degree $p$, contraction with the coordinate derivatives anticommutes with wedge up to $(k+D-p)I$, by Euler's formula. Thus closed implies exact in the degrees used.

Write $U=aV,\ bV=aY$. Now $abY=0$ and the first exterior degree of $Y$ is zero, so $bY=0$. Solve $Y=bZ$, giving $V-aZ=bS$. Then $X=T-qS$ satisfies $abX=0$. Write $bX=aP$, whence $bP=0,\ P=bA$ and $X-aA=bB$.

## Limits

The critical inversion for $Y$ costs $1/(m+D-4)$ when $m\ge1$. For $D=3$, $T_{ij}=\epsilon_{ijk}\ell^k$ vanishes on pairs in $\ell^\perp$, yet its antisymmetric linear part cannot be $x\wedge c$ with constant $c$, which vanishes somewhere away from zero. No norm estimate or curved global existence follows. I did not check the subsequent spacetime classifications.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Possible local use for removing longitudinal pieces in a polynomial Ward identity. Test the free symbol first. It obeys the same algebra in Maxwell theory, so a gap deduction from this identity alone fails. No control of interacting remainders.
