---
name: Corner bounds for inverses of rank-one parameter families
does: Eliminate nuisance parameters from a uniform inverse bound by convex interpolation of vertex inverses.
use_when: A divided-difference secant matrix depends on reciprocal capacities through rank-one changes.
kind: computation-to-proof
field: Validated nonlinear inversion
status: proved
checked: Cofactor interpolation, rank-one columns and opposite-sign failure by Codex
source: https://github.com/wwLoverZP/math-drafts-ai-assisted/blob/29f9e10e53fa6648b5ef15b8de694bb1c08bccd2/03_MS03_V55/CollisionBound.pdf pp. 2–3, §2, Lemma 2 and preceding secant identity
found: 2026-12-26
---

## Statement

PROVED for two parameters, with the same proof on any finite box. Let $A(t)$ be a real square matrix on $\prod_i[l_i,u_i]$, $l_i<u_i$. In each coordinate separately, holding the others fixed, it is affine with slope of rank at most one. If all corner determinants have one strict sign, then throughout the box $A$ is invertible and, with $\lambda_v$ the usual multilinear corner weights,
$$A(t)^{-1}=\sum_v\frac{\lambda_v(t)\det A(v)}{\sum_w\lambda_w(t)\det A(w)}A(v)^{-1}.$$
Every convex norm of the inverse is bounded by its largest corner value.

## Why it works

CHECKED. Expand any minor in one parameter. Terms selecting two slope columns vanish because the columns are proportional. This works for the determinant and all cofactors. Interpolate both before dividing. Equal signs make the resulting weights probabilities.

In the paper put $Y_j=X(jt)$ at one reading and let $P=Y[a,b,c]$, $Q=Y[a,b,d]$ be divided differences, extended at ties. Put $s=a+b-c-d$, $w=d-c$. In the five-column secant system the two reciprocal capacities add multiples of $P(s/4+w/2,1)$ and $Q(s/4-w/2,1)$ in the final two columns. Across readings each is one outer product. Only four capacity corners remain, even at coincident exposures.

## Limits

Opposite determinant signs already fail for the scalar interval $[-1,1]$. A shared parameter affecting two independent columns can give an interior singularity despite equal endpoint signs, as for $\operatorname{diag}(t,t)$. The exposure boxes, inverse constant and final collision radius require numerical certificates I did not replay.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested for finite projected boundary matrices with rank-one changes. Check rank of one actual plaquette perturbation before attempting corner enumeration. Even exact control of a compression leaves the high modes open.
