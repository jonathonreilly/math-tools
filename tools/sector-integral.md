---
name: Angle comparison by common sector coordinates
does: Bounds a ratio of orthant integrals by the distortion of a two-dimensional polar map.
use_when: A varying quadratic cross term sits inside a kernel monotone in two nonnegative amplitudes.
kind: comparison
field: Convex geometry
status: proved
checked: CHECKED by Codex — checked the determinant, monotonicity and the extension through indefinite intermediate matrices.
source: https://hexagonmath.org/2612.09641v1 §§1–2 and 4
found: 2026-12-28
---

## Statement

PROVED. Put $Q_x=u^2+v^2+2uv\cos x$, $L(x)=x/\sin x$. For $0<x<\pi$ and measurable $H(E,u,v)$ nonincreasing separately in $u,v$ at fixed $E$, the quantity
$$ L(x)^{-1}\int_{u,v>0}H(Q_x,u,v)\,du\,dv $$
is nonincreasing wherever the integrals converge absolutely. For invertible real unit-column matrices $V_x,V_y$ whose Gram matrices agree except at one mirrored pair with angles $x>y>0$ (both below $\pi$), and all remaining off-diagonals nonnegative, set $J(V)$ equal to spherical cone fraction divided by $|\det V|$. Then $1<J(V_x)/J(V_y)\le L(x)/L(y)$. For several increased angles all angles must remain nonobtuse for the stated product version, with one factor per change.

## Why it works

CHECKED. Use $(u,v)=r(\sin((1-t)x),\sin(tx))/\sin x$, $r>0$, $0<t<1$. Their vector sum along the rays has polar coordinates $(r,tx)$, so the coefficient Jacobian is $rL(x)$. Each coefficient grows with $x$ since the derivative numerator for $\sin(tx)/\sin x$ starts at zero and has derivative $(1-t^2)\sin(tx)\sin x$. The Gaussian cone integral for $J$ has kernel $\pi^{-n/2}\exp(-Q_x-Au-Bv-C)$ with $A,B\ge0$ on each slice. Pointwise decrease of $Q_x$ gives the strict lower side. During successive changes even an indefinite intermediate Gram array dominates the identity on the orthant by entrywise signs.

## Limits

A negative coupling to another coordinate can reverse the required monotonicity. Retain the determinant ratio for unnormalized angles. The factor diverges at $\pi$. I did not check the full equality classification.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Try conditioning two radial modes of a positive action. A mixed term of either sign on allowed exterior fields defeats the direct comparison. Even when valid it pays a product over changes and gives no group distinction. No current gap use.
