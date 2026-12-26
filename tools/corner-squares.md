---
name: Separate costs for a shared corner
does: Majorize a signed two-support interaction by one quadratic allowance per incident support.
use_when: Independent face estimates double-count a moving intersection and strictness must persist for arbitrarily small surplus.
kind: bound
field: Convex geometry
status: proved
checked: CHECKED by Codex in Lean 4.33.1 for the four algebraic steps only
source: https://hexagonmath.org/2612.08344v1 · §4, local surplus bound, passage from cost to area
found: 2026-12-26
---

## Statement

PROVED. For real $a,b,k,\ell,A,B,u,v$ write
$$P=1+ka,\quad Q=1+\ell b,\quad h=Pu-kv,\quad f=Qv-\ell u,$$
$$d=P-kA,\quad e=Q-\ell B,\quad z=AQ-\ell,\quad q=PQ-k\ell.$$
If $d,e,z,q>0$ and $AB\ge1$, then
$$h(v-au)+f(u-bv)\le (A-a)h^2/d+(B-b)f^2/e.$$
Equality holds precisely when $Au=v$ and either $AB=1$ or $f=0$.

## Why it works

CHECKED. With $w=Au-v$, $t=Bv-u$, the slack is $hw/d+ft/e$ by the two single-side identities. Substitute $zh=df+qw$ and $zt=(AB-1)f-ew$. The mixed terms cancel, leaving
$$qw^2/(dz)+(AB-1)f^2/(ez).$$
[Lean source](../work/2026-12-26/b01/Corner.lean) and kernel log cover the side identity (used twice), both substitutions and cleared assembly. Positivity and equality here follow by hand. The paper uses this to sum actual geometric costs and retain a strictly cheaper coefficient on excess area.

## Limits

The coefficients of the individual allowances need not be positive under these hypotheses. A vanishing denominator requires a different formula. I did not replay the geometric placement, subdivision certificates or global equality classification.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No specific Wilson application. For a coupled quadratic boundary term first check the signs of all four denominating or determinant factors. A degenerating determinant loses strictness.
