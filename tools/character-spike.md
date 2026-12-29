---
name: Packing projected characters by one exceptional linear coefficient
does: Bound an obtuse family of near-regular virtual characters by the order of the abelianization.
use_when: Projected integral vectors attain a sharp norm and only their linear coordinates are accessible.
kind: bound
field: Integral representation theory
status: proved
checked: CHECKED by Codex (deriving the sector variance recurrence and comparing the two forbidden inner products).
source: https://hexagonmath.org/2612.07475v1 Distance from the regular-character line and Endotriviality and the family bound
found: 2026-12-27
---

## Statement

PROVED. Let $D$ be a nontrivial finite $p$-group of order $q$, $\ell=|D/D'|$, $\rho$ its regular character. For an integral virtual ordinary character $\chi$ of degree $r$ prime to $p$, put $v=\chi-(r/q)\rho$ with the usual character inner product. Then $\|v\|^2\ge1-1/q$. At equality the multiplicities on the linear characters are constant except for a single deviation by $\pm1$. A family attaining equality with pairwise nonpositive projected inner products has at most $\ell$ members, sharply. More than two require a common sign and distinct exceptional labels.

## Why it works

CHECKED. Nonconstant integer lists of length $m$ have centered square sum at least $1-1/m$ by pairing minima with other entries, with equality only for one unit deviation. This handles the abelian case. Otherwise take central $Z\le D'$ of order $p$, $q'=q/p$. In each central character sector $\theta$ the regular piece $d_\theta$ has squared norm $q'$. Project first inside sectors of degrees $r_\theta$. The leftover is $(1/q')\sum_\theta(r_\theta-r/p)^2$. Nontrivial sectors have degrees divisible by $p$ since they contain only nonlinear irreducibles. The trivial sector therefore contributes at least $1-1/q'$ by induction on $D/Z$, and the leftover adds at least $(1-1/p)/q'$. Equality propagates the linear label.

Project onto centered linear coordinates. The images are $\pm(e_i-\mathbf1/\ell)$ and the residual squared norm is $1/\ell-1/q$. Same sign and label gives inner product $1-1/\ell$, opposite signs with different labels give $1/\ell$. Both exceed possible residual cancellation. All linear characters attain the bound.

## Limits

The prime-to-$p$ hypothesis excludes the regular line. The source derives the needed inequalities for lattices by reducing norm maps, with the diagonal rounded via $q h-r^2\not\equiv0\bmod q$. Integral lifting and the relative variant were not independently checked.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, no use seen. The finite character lattice and congruence supply the strict margins. SU(2) has only one linear character.
