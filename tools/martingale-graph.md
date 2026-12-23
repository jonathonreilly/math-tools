---
name: Linearity from a martingale transform bound
does: Force a scalar symbol to be linear from an endpoint estimate uniform in independent signs.
use_when: A nonlinear directional response appears bounded in L¹ on arbitrary finite martingale tests.
kind: rigidity
field: Banach spaces and functions of bounded variation
status: proved
checked: CHECKED by Codex — verified the concatenation and recession argument, including the evenness step.
source: https://hexagonmath.org/2612.05714v1 — §2, linearity proposition, Passage to martingales and An envelope argument
found: 2026-12-22
---

## Statement

PROVED (inner argument). Suppose $b:\mathbb R^n\to\mathbb R$ and $C<\infty$, $C\ge0$, satisfy for all finite deterministic lists $v_j$, independent fair signs $\epsilon_j$ and real $a_j$ depending on preceding signs only,
$$E|\sum b(v_j)a_j\epsilon_j|\le C E|\sum v_j a_j\epsilon_j|.$$
Then $b$ is linear. In the paper the estimate arises first for continuous odd degree-one symbols using independent torus phases with frequencies scaled by $s^j$ and amplitudes $s^{-j}$. On each Fourier mode only the last active frequency survives as $s\to\infty$. Approximate the signs by zero-mean trigonometric polynomials with periodic primitives.

## Why it works

Take $B(x,t)$ to be the infimum over tests of $E[C|x+\sum v_ja_j\epsilon_j|-|t+\sum b(v_j)a_j\epsilon_j|]$. The bound at zero makes this finite and Lipschitz. It is even and positively homogeneous. Prepend a sign split along any graph direction $d=(v,b(v))$ and concatenate the two continuation lists, zeroing unused coefficients. This gives convexity along $d$.

CHECKED. If graph directions span, choose a basis among them. For each in turn replace $H$, starting at $B$, by $\lim_{s\to\infty}[H(z+sd)-sH(d)]$. Convexity and limiting slope make the bracket decreasing, Lipschitz continuity bounds it below. The limit lies below $H$ and preserves prior constant directional slopes. The final linear minorant and evenness of **the original** $B$ imply $B\ge0$, impossible at $(0,1)$. A proper span projecting onto all of $\mathbb R^n$ is a linear graph.

## Limits

Deterministic coefficients alone miss the branch argument. The paper smooths measurable symbols by random near-identity matrices and then obtains almost-everywhere linearity. The full BV localization and singular-gradient input were not checked.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No direct mass-gap use seen. A test for a proposed nonlinear first-order renormalization map would require a uniform endpoint martingale inequality, currently absent.
