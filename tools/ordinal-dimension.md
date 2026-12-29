---
name: Latent dimension from complete separation of cuts
does: Rule out low-dimensional nonlinear coordinates by strict column rankings alone.
use_when: Both upper and lower level sets are convex but column scales are incomparable.
kind: rigidity
field: Convex geometry and statistics
status: proved
checked: Codex derived the affine dependence witness and the perturbation margin.
source: https://hexagonmath.org/2612.06699v1 §4 Theorems 3A–3B
found: 2026-12-26
---

## Statement

PROVED. Suppose $Y_{ij}=F_j(u_i)$ with $u_i\in\mathbb R^r$ and both strict sublevel and strict superlevel sets convex on the convex hull of the inputs. If on some $d+1$ rows, $d\ge2$, each nonempty proper cut is strictly separated in either direction by some column, then $r\ge d$. It suffices to test $2^d-1$ unordered cuts, allowing different thresholds even in a single column.

## Why it works

CHECKED. If $r<d$, the augmented vectors $(u_i,1)$ are dependent. Separate positive and negative coefficients and normalize to get a common point of two convex hulls. Assign unused rows arbitrarily. A separating threshold places that point simultaneously above and below it. This is the Radon argument with the column chosen after the dependence. If errors are at most $\epsilon$ entrywise, observed gaps greater than $2\epsilon$ suffice.

## Limits

One missing cut defeats this certificate. For fixed thresholds avoiding ties, ordinary affine separation instead gives sign rank at most $r+1$ on the thresholded matrix. No claim that either bound is tight for arbitrary observations.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. This could disprove a finite-coordinate model of boundary responses with convex level sets but gives no size for the remaining trace.
