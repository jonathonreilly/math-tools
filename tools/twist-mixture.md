---
name: Dominating a product law with a symmetric mixture of small shifts
does: Return from an average over a common phase to the unshifted expectation of any nonnegative observable.
use_when: A compactly supported product law is shifted by one real parameter across many coordinates.
kind: comparison
field: Probability and spectral averaging
status: proved
checked: Computed the Jacobian, density expansion, half-interval mass and dimensional cost (Codex, by hand)
source: OpenAI 261 [§9, bounded twist and §10, mixture domination](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pure-Point-Spectrum-for-the-Two-Dimensional-Anderson-Model-at-Every-Positive-Disorder-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED at area scale. CHECKED generalization. Let $\mu$ be uniform on $[-h,h]$, $h>0$, let $\vartheta\in C^{1,1}$ vanish at both endpoints and put $T_s(v)=v+s\vartheta(v)$. On $n\ge1$ independent coordinates apply the same shift to each. Write $P=\mu^{\otimes n}$. For small $|s|$, the product pushforward density $D_s$ relative to $P$ satisfies $\int D_s^2dP\le\exp(Cns^2)$. Moreover for $b=c/\sqrt n$ with fixed sufficiently small $c>0$, any symmetric probability law $\lambda$ on $\mathbb R$ and any nonnegative observable $X$ defined also at shifted points,

$$
 \int\mathbb E_P X(T_s^{\otimes n}v)\,d\lambda(s)
 \ge \tfrac12 e^{-Cc^2}\lambda([-b,b])\,\mathbb E_P X(v).
$$

The integral on the left can be restricted to $[-b,b]$. Constants depend only on the profile and interval. For Cauchy scale $\tau>0$, the mass is $2\arctan(b/\tau)/\pi$.

## Why it works

CHECKED. The one-site density at $y$ equals $r_s(y)=(1+s\vartheta'(T_s^{-1}y))^{-1}$. Its integral is one and $|r_s-1|=O(|s|)$, giving the second moment. Lipschitz continuity of the derivative gives uniformly

$$
 \log D_s(y)=-s\sum_i\vartheta'(y_i)+O(ns^2).
$$

For each *output* $y$, at least one half interval has nonnegative linear term. Integrate the density over that half before integrating $X(y)$. This yields a lower bound even if the fixed-sign density has deep troughs.

## Limits

CHECKED. In dimension two an annular volume $n\asymp R^2$ allows $\tau=C_0/R$ at a fixed comparison cost. For $n\asymp R^4$ the same proof loses order $R$ in the reciprocal mixture mass. Boundaries fixed by the profile are essential to the density argument. A selection rule depending on the variables must be recomputed after changing them. I did not audit the entire status invariance proof.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, diagnostic only. A four-dimensional volume twist at scale $R^{-1}$ fails the displayed test even with independent coordinates. A codimension-two support restores the count, but one must first bound the *interacting* action change and relate the twist to a physical trace. No such comparison is established.
