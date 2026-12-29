---
name: Purity from the length of a normalized transfer path
does: Bounds a doubled-time trace defect by integrating opposite-seam covariance with equal seam couplings.
use_when: Deleting a time step gives a rank-one kernel and the transfer trace is positive.
kind: bound
field: Statistical mechanics
status: claimed
checked: The source proves the two-cut bound in three dimensions. The diagonal path reduction in the scan was checked by hand only.
source: https://doi.org/10.5281/zenodo.25687462 §5.1 and arxiv-scan-2026-12-27.md §3
found: 2026-12-27
---

## Statement

CHECKED by hand. Let $T_k$ be a differentiable path of bounded self-adjoint transfers for $0\le k\le1$ with $T_0$ positive rank one and $T_1=T\ge0$. Let $l\ge2$ be integral. Assume $A_k=T^{(l-1)/2}T_kT^{(l-1)/2}$ is continuously differentiable in Hilbert–Schmidt norm and $Z(k,k')=\operatorname{Tr}(A_k A_{k'})>0$. Define
$$
 L=\int_0^1\sqrt{\partial_k\partial_{k'}\log Z(k,k')|_{k'=k}}\,dk .
$$
For $L<\pi/2$,
$$
 2\log\operatorname{Tr}T^{2l}-\log\operatorname{Tr}T^{4l}\le-4\log\cos L .
$$
In a periodic Wilson system of time $2l$ with two opposite temporal weights multiplied by $k,k'$, the integrand is $\beta\sqrt{\operatorname{Cov}_{k,k}(S_0,S_l)}$ for sums of plaquette action deficits across each cut.

## Why it works

Normalize $a_k=A_k/\|A_k\|_{\rm HS}$. Differentiating the log pairing gives the squared speed $\|a'_k\|^2$. Spherical distance bounds the overlap below by $\cos L$. The initial unit vector is a rank-one projector, so the overlap is at most $\|a_1\|_{\rm op}$. Raising to the fourth power and using $\operatorname{Tr}a_1^4$ gives the result.

## Limits

Motion within the path can be expensive even if the endpoints agree closely. A bad rank-one boundary can have arbitrarily small overlap with the largest eigenvector. No estimate for a single ordinary plaquette suffices.

## Tried on

- SU(2) Wilson one-fold (2026-12-27), ARGUED, open. Target $L\le\arccos e^{-1/400}$ at one fixed physical side for infinitely many prescribed cutoffs. A sum of endpoint angles on any finite mesh above that budget rules out this sufficient test on that box.

