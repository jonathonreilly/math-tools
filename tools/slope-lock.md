---
name: Joint concavity from discrete slice slopes
does: Upgrade two families of one-dimensional concavity inequalities to an exact finite minimum of affine functions.
use_when: Directional slopes are quantized and varying the other coordinate costs a uniform Lipschitz error.
kind: rigidity
field: Convex analysis
status: proved
checked: CHECKED here by an interior secant argument including the contact endpoint
source: https://arxiv.org/pdf/2612.36397 §§3–4, Prop 4 and Thm 8, pp. 8 and 10–11
found: 2026-12-27
---

## Statement

PROVED. On a bounded convex open set in $\mathbb R^2$ let $U$ be Euclidean $M$-Lipschitz, $M\ge1$. Suppose every horizontal and vertical restriction is concave piecewise affine with integer slopes. Then
$$U(x)=\min_{m\in\mathbb Z^2,\ |m|\le M}(m\cdot x+c_m),\qquad c_m=\sup_z(U(z)-m\cdot z).$$

## Why it works

CHECKED. Move a contact point to the origin. On $(-2a,0)$ at height zero take the last slope $k$. Moving to height $y$ costs at most $\delta=M|y|$ uniformly. At points more than $4\delta$ from either endpoint the secants to the ends squeeze every one-sided slope into $(k-1,k+1)$. Integrality locks it to $k$. For small $y$ this includes $-a$, so by horizontal concavity $U(x,y)\le kx+U(-a,y)+ka$ locally, with equality at the origin by continuity. (The tip lies in the closure of the open diamond on p. 11.) Taking a one-sided supporting slope at zero for the vertical term gives an integer plane. Its norm is at most $M$ by testing a short step opposite its gradient.

On a segment a positive maximum of chord minus function would be interior. There a supporting plane forces the maximum set to be relatively open, since the chord minus that plane is affine, bounded above by the maximum and attains it. Closedness and endpoint equality rule this out. Concavity globalizes each local plane.

## Limits

Without the gap between slopes, $U(x,y)=xy$ on a square satisfies both slice tests and fails the conclusion. I checked this step separately from the discrete convergence argument.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no use seen for a smooth pressure. A continuum of possible directional derivatives removes the locking step.
