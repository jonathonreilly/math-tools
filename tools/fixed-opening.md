---
name: Boundary contact with a fixed paraboloid opening
does: Trade a small approximation error for arbitrarily small bad measure without increasing the contact opening.
use_when: A dyadic iteration must beat a growth constant that itself depends on the opening.
kind: local-to-global
field: Fully nonlinear elliptic PDE
status: proved
checked: CHECKED by Codex by extending local supports and tracking the order of choices.
source: https://arxiv.org/pdf/2612.41043v1 — Lemma 3.20, (3.22)–(3.23), Lemma 3.26 and (3.41)
found: 2026-12-26
---

## Statement

PROVED within the boundary density estimate. Here is a sufficient geometric version with the PDE inputs exposed. Let $Q=(-1/2,1/2)^{n-1}\times(0,1)$ lie in a bounded domain $D$. A lower contact of opening $M$ at $x$ on $E$ means $u(y)\ge u(x)+p\cdot(y-x)-M|y-x|^2/2$ for all $y\in E$ and some $p$. Write $A_M$ for points lacking either lower or upper contact (apply the lower test to $-u$ too).

Suppose $u=h+v$, $\|v\|_{\infty,D}\le\zeta$ and $h$ has both contacts on $D$ at every $x\in Q$, opening $C_h$. Cover $Q\cap\{x_n\ge d\}$ by at most $C r^{-n}$ balls $B_{r/2}(z)$ with $B_r(z)\subset D$, $0<d<1$, $r=d/4$. Suppose on each ball
$$|A_1(v,B_r)\cap B_{r/2}|\le C r^n(\zeta/r^2)^\sigma,\qquad \sigma>0.$$
If $\zeta\le r^2$, then for $M=C_h+16+36\sqrt n$,
$$ |A_M(u,D)\cap Q|\le d+C^2(\zeta/r^2)^\sigma.$$

## Why it works

CHECKED. Test a lower support of $v$ at $x\pm re_i/4$ to get $|p_i|\le 8\zeta/r+r/8\le9r$. Outside the ball $s=|x-y|\ge r/2$, hence $2\zeta+|p|s\le(8+18\sqrt n)s^2$. The same enlargement works for $-v$. Add the supports of $h$ and sum the exceptional volumes. Choose the opening first, the strip width second, and the perturbation last. In the paper a frozen comparison supplies $h$. Rescaling makes lower-order coefficients small and a weighted covering estimate feeds a geometric series against the Orlicz growth.

## Limits

The local weak estimate and global control of the comparison supports are inputs. An interior approximation with no control beyond its ball is insufficient. The viscosity approximation and transformed boundary coefficients were not independently checked.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use. One could test whether a bad-block iteration can keep its enlargement fixed while shrinking bad measure. A cutoff-dependent curvature bound for the comparison already kills that use. No contact inequality on the Wilson measure is known here.
