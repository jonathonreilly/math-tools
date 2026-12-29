---
name: Two endpoint bounds for equal-volume trihedra
does: Gives the sharp solid-angle ratio when two face angles and the absolute determinant are fixed across a pair.
use_when: A reflected ray can preserve volume while changing one face angle.
kind: bound
field: Spherical geometry
status: proved
checked: CHECKED by Codex — checked the ellipse identity, endpoint sign argument and two limiting families.
source: https://hexagonmath.org/2612.09641v1 §5 and §1, also https://hexagonmath.org/2612.09644v1 §§2–4
found: 2026-12-28
---

## Statement

PROVED. Take two ordered triples of unit vectors in $\mathbb R^3$ with equal nonzero absolute determinant, matching two pairwise cosines $c,d\ge0$. If the third angles satisfy $0<y<x\le\beta<\pi$, the supremum over these pairs of the larger-angle cone area divided by the smaller-angle cone area is
$$\max\{\sec(\beta/2),\,\beta/(\pi-\beta)\}.$$
The acute case of the earlier paper is included.

PROVED in the Euclid analysis (§§1–2). The missing datum can be recovered without finding angles. For base unit rays $U=(1,0,0), V=(c,s,0)$ with $s>0$ and an elevated vector $W=(a,b,h)$ put $q=V\cdot W$. For feet $C=aU,B=qV,K=(a,b,0)$ one gets $b=(q-ca)/s$ and $(B-C)\cdot(K-C)=q(q-ca)$. Even if $a,q>0$ the latter can be negative. CHECKED at $(c,s)=(3/5,4/5)$, $W=(4,-1,8)$, giving $-32/25$. Keeping only $|b|$ allows two placements with equal volume.

## Why it works

Write $D$ for the common absolute determinant, $p=c+d$, $r=\cos(x/2),s=\sin(x/2)$. The cosine sum is $2cd$ by subtracting the Gram determinants. CHECKED by substitution,
$D^2+s^2p^2=4r^2s^2-r^2(c-d)^2$.
Half-areas are $\arctan(D/(1+p+\cos\theta))$ for $\theta=x,y$ (classical formula, also derived in §5). Their sum is $\operatorname{atan2}(D,p)$. Moving outward along a ray in $(p,D)$ increases the first at fixed sum. At $(2r\cos t,2rs\sin t)$ on the bounding ellipse the first is $F=\arctan(s\sin t/(r+\cos t))$, sum $T=\arctan(s\tan t)$ by continuity. For $k=\max(1/r,x/(\pi-x))$, $(1+k)F-kT$ is nonpositive at both endpoints. Its derivative has sign of $(1+k)(s^2+r^2z^2)-k(1+rz)$ for $z=\cos t$. Convexity and value $1-kr\le0$ at 1 exclude a positive then negative derivative.

## Limits

CHECKED. For the first branch put $r=\cos(\beta/2)$ and take rays $e_1,(r,s,0),(r,\pm s\cos h,s\sin h)$ as $h\downarrow0$. The arctangent denominators give limiting ratio $1/r$. For the second use $c=d=0$, $x=\beta$, $y=\pi-\beta$ when $\beta>\pi/2$. Volume alone does not fix the area. I did not replay the source formalizations.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen. Equality of two local determinants does not give an extensive cancellation bound.
