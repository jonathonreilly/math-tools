---
name: A trace test using conditional information across shells
does: Bounds a doubled-period trace defect by a sum of local block-to-shell conditional mutual informations under the periodic law.
use_when: A long surface can be revealed in a fixed number of large patches with a Markov separator about each.
kind: local-to-global
field: Statistical mechanics and information theory
status: conditional
checked: Checked the finite-kernel argument, data processing, numerical budget and parity example by hand. The conditional information bound is open.
source: https://hexagonmath.org/2612.09449v1, Hübner, Lemmas 3 and 6 for the patch comparison. The entropy version is a hand calculation in §§13 and 17 of the 27 December 2026 scan.
found: 2026-12-27
---

## Statement

CHECKED by hand. Let $X,Y$ have joint density $J=K^2/\|K\|_{\rm HS}^2$ pointwise for a nonzero symmetric nonnegative Hilbert–Schmidt kernel with respect to a common probability reference on a standard Borel space. Suppose $Y=(Y_1,\ldots,Y_n)$ and on a common probability space $Y_i$ and $X$ are conditionally independent given $S_i,H_i$ with $H_i=(Y_1,\ldots,Y_{i-1})$. With natural logarithms,
$$
 -\log(\operatorname{Tr}K^4/\|K\|_{\rm HS}^4)
 \le 2 I(X;Y)\le 2\sum_i I(S_i;Y_i\mid H_i).
$$
Infinite information is allowed, giving a vacuous upper bound.

## Why it works

For the product $R$ of the marginals, $A=\int\sqrt{JR}$ is a unit-vector matrix element of $K/\|K\|_{\rm HS}$ using the square root of the marginal as trial vector. Its fourth power is bounded by normalized fourth trace. Jensen gives $\log A\ge-I(X;Y)/2$. Apply the chain rule and conditional data processing. In a finite graph with clique factors a separating shell gives the required independence even after earlier individual coordinates are pinned.

## Limits

Pins must be retained. For two independent signs and their product, either sign individually is independent of the product but the second conditional information is $\log 2$. Shell information can exceed the far-slice information substantially.

## Tried on

- Yang–Mills (2026-12-27), ARGUED. For $K=T^{D/2}$, even $D\ge4$ and spatial side $2D$, use 64 patches of side $D/2$ on one slice, with radius $\lfloor D/4\rfloor$ shells in the plaquette adjacency graph. A mean cost $\le1/12800$ nats would give $h_D\le1/100$. Open. Test the last patch with the other 63 pinned. A cost $>1/200$ there kills this sufficient bound.

