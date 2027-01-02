---
name: Excursion normalization by the constant displacement coefficient
does: Compute a first nonzero line contact law with arbitrary earlier returns to the origin.
use_when: A transverse bridge can tie at its minimum and longitudinal displacement must survive cyclic shifts.
kind: counting
field: Random walks
status: proved
checked: Indexed rotation weights and formal division by Codex (hand check)
source: https://hexagonmath.org/2612.09516v1 §3, first-contact decomposition
found: 2026-12-29
---

## Statement

PROVED. For iid finitely supported increments in $\mathbb Z^2$, start at zero and fix a primitive vector $d$. Write $p_k(v)=P(S_k=v)$ and
$$B(z,x)=\sum_{k\ge1,a\ne0}p_k(ad)z^k x^a/k.$$
Let $[z^kx^a]M$ be the probability that the first visit to a nonzero point of $\mathbb Zd$ occurs at time $k$, at $ad$, with all previous $\det(d,S_i)\ge0$. Earlier visits to zero are allowed. As formal time series,
$$1-M(z,x)=\frac{\exp(-B(z,x))}{[x^0]\exp(-B(z,x))},\qquad 0\le[z^kx^a]M\le p_k(ad)/k\quad(a\ne0).$$

## Why it works

CHECKED. Let $F$ count bridges to the line strictly above it at intermediate times, $F_0=[x^0]F$. Marking displacement is multiplicative. Each length-$k$ transverse bridge with $t$ indexed minima has $t$ legal rotations with $t$ excursions each. In $-\log(1-F)$ their weights $1/t$ cancel the count, even for periodic increments. Averaging over all $k$ starts gives $B+\sum p_k(0)z^k/k$. Now $M=(F-F_0)/(1-F_0)$. Take the constant Laurent coefficient **after** exponentiating to remove all zero returns. Positivity of the powers in $-\log(1-M)$ gives the inequality for each nonzero mark.

## Limits

A zero net mark need not come from zero-mark pieces. Setting $x=1$ too early loses the denominator. Convergence at unit time and the paper's numerical constants were not checked here.

## Tried on

- Yang–Mills (2026-12-29), ARGUED, untested. Try a signed winding label in a path expansion. Test whether cutting at successive returns gives independent weights and whether ordered noncommuting factors respect the same rotation and factorization. Cyclic trace alone does not imply either independence or positivity.
