---
name: Replacing the last power sum by a logarithmic moment
does: Identify n nonnegative nodes using the first n−1 power sums and one order-two logarithmic moment.
use_when: The top power sum is inaccessible but a log correction is measured at low order.
kind: rigidity
field: Finite moment problems
status: proved
checked: Integral sign, endpoints and n = 2 failure by Codex
source: https://github.com/wwLoverZP/math-drafts-ai-assisted/blob/29f9e10e53fa6648b5ef15b8de694bb1c08bccd2/02_MS02/MS02.pdf pp. 10–11, Theorem 8 and equation (16)
found: 2026-12-26
---

## Statement

PROVED. For a known length $n\ge3$ a multiset of nonnegative real numbers is determined by the sums of powers $1,\ldots,n-1$ and $\sum x_i^2\log x_i$ with value zero at zero. Repetitions are allowed.

## Why it works

If two lists agree on those powers, Newton's identities give $P_x-P_y=(\prod x_i-\prod y_i)u^n$ for $P_x(u)=\prod_i(1+ux_i)$. Thus $D=\log(P_x/P_y)$ has a strict constant sign on $u>0$ unless the last coefficient agrees. CHECKED. Integration by parts gives
$$2\int_0^\infty D(u)u^{-3}du=\int_0^\infty D'(u)u^{-2}du=\Delta\sum x_i^2\log x_i.$$
Indeed $D=O(u^n)$ at zero and $O(1+\log u)$ at infinity. Cancel the first powers to integrate $-\Delta\sum x_i^2/[u(1+ux_i)]$. The divergent logarithms cancel by equality of second powers. All coefficients must agree.

## Limits

The lists $(0,1/2)$ and $(1/4,1/4)$ agree for $n=2$. The sign relies on only one free coefficient. I checked this implication separately from the paper's kinetic extraction.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested on finite transfer truncations. The logarithmic moment is a time derivative of a power trace. Check the discarded tail first. Unknown cardinality prevents the final-coefficient argument.
