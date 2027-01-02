---
name: Detecting failed descent by adding character orders
does: Rule out a contracted map by comparing the smallest equivariant vanishing order with its required pullback.
use_when: Two marked orbifold branches collide and diagonal stabilizer compatibility appears sufficient.
kind: counterexample
field: Orbifold Gromov–Witten theory
status: proved
checked: CHECKED by Codex on the local rings, including the residue and order obstruction for arbitrary root order.
source: https://arxiv.org/pdf/2612.36009v1 Theorem 6.4, Proposition 7.2 and (7.3.6)–(7.3.7), pp. 26, 43–46
found: 2026-12-26
---

## Statement

PROVED (order three). Over an algebraically closed field of characteristic zero, root the point $0$ of $\mathbb P^1$ to order three. In genus zero and coarse degree one take two weight-one markings at which the pulled-back tangent bundle has age $2/3$ each. The corresponding component of twisted stable maps has nonzero virtual class but no map admitting the simultaneous reduction to weights $(1/2,1/2)$ in the paper's sense.

CHECKED (local test). For $m\ge2$ put $A=k[[u,v]]/(u^m-v^m)$ with independent coordinate scalings by $\mu_m^2$ and substitute $u=v=t$. For character $(a,b)$ with $0\le a,b<m$, the image of its eigenspace is exactly
$$t^{a+b} k[[t^m]].$$
Thus a prescribed $t^j$ with $j\equiv a+b\bmod m$ still cannot descend if $j<a+b$.

## Why it works

CHECKED. Project a representative to that character by finite averaging. Only terms $u^{a+mi}v^{b+m\ell}$ remain. Conversely $u^av^b F(u^m)$ realizes the entire claimed image. PROVED. At the collapsed tail the two ages prescribe $(2,2)$. The uncontracted degree-one branch needs order one. The character matches on the diagonal, but the image begins at order four. This prevents the factorization. The paper first identifies the component with $B\mu_3$ and computes virtual dimension zero.

## Limits

ARGUED. Applies to this chart and diagonal substitution. Passing an order test does not prove global descent. I did not check deformation theory, the identification of the component, or the virtual pushforward theorem for the substack of maps that do contract.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, no direct use. The Wilson integrations do not supply the required ramified contraction or a holomorphic order filtration.
