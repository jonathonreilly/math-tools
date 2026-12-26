---
name: Two endpoint bounds for an infinite convolution tail
does: Exclude exact cancellations using a finite coefficient and conditional failure bounds that need no summation over modes.
use_when: A tail multiplier is usually small but the exceptional set depends on the mode and the two factors see different endpoints.
kind: bound
field: Operator theory and couplings
status: proved
checked: Codex checked the index convention and both masks by hand and kernel-checked their finite weighted pairing bound.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Invariant-projection-counterexamples-for-every-irrational-rotation-September-27-2026/paper.pdf §§2, 4–5, finite convolution, conditional labels and conditional obstruction
found: 2026-12-22
---

## Statement

PROVED. Let $x,y$ be coupled endpoints, with arbitrary extra randomness. Take measurable unit-ball vectors $\xi(x),\gamma(y)\in\ell^2(\mathbb Z)$ and positive finite functions $F_k$ with $F_0=1$. Write
\[
 A_v=\xi_v(x)/F_v(x),\quad B_w=F_{-w}(y)\overline{\gamma_{-w}(y)},\qquad R_k=F_k(y)/F_k(x).
\]
Fix an integer $K\ge1$. Almost surely for $0\le n\le2K$ assume
\[
 \sum_v A_v B_{-n-v}=0,\qquad
 F_{n+v}(y)/F_v(x)\le\min(R_v,R_{n+v})\le1\quad(\forall v).
\]
On an event $E$ of probability at least $c>0$, both truncated sequences on $[-K,K]$ have moduli at most $D$ and constant coefficients of modulus at least $a>0$, $D\ge a$. For every $|k|>K$, assume on $E$ that $R_k\le\eta+1_{H_k}+1_{J_k}$, with $\eta,\delta\ge0$ and **full-law** bounds $\Pr(H_k\mid x),\Pr(J_k\mid y)\le\delta$ almost surely. Then
\[
 c\,\varepsilon(K,D,a)\le(2K+1)(\eta+2\sqrt\delta).
\]
Here $\varepsilon$ is the minimum over all such truncated Laurent polynomials of the maximum modulus among product coefficients indexed $-2K,\ldots,0$. It is positive by compactness since the lowest two exponents sum to a nonpositive index with nonzero coefficient.

## Why it works

CHECKED. For an omitted $v$ use $k=v$ if outside the window, otherwise $k=n+v$. The exact convolution equates its truncated sum with minus its tail. The unmasked absolute sum of $\xi_v\gamma_{n+v}$ is at most one. Drop $1_E$ from the positive exceptional terms. Cauchy–Schwarz over probability times counting measure gives for the first mask
\[
 \left(\mathbb E\sum_v|\xi_v(x)|^2 1_{H_{k(v)}}\right)^{1/2}
 \left(\mathbb E\sum_v|\gamma_{n+v}(y)|^2\right)^{1/2}\le\sqrt\delta .
\]
Move the mask to the second factor for $J$. Sum over $n$. Absolute convergence follows from the same unmasked bound.

CHECKED. [Endpoint.maskedPair](../work/openai/b20/endpoints.lean) proves the finite pairing bound with arbitrary nonnegative weights. It takes the masked squared norm bound as an input. Summing $w_i(x_i-a y_i)^2$ and taking $a$ equal to the pairing proves the estimate even at zero tolerance. Monotone convergence for absolute summands handles the countable sum by hand.

PROVED construction principle. For ordered coordinates $X_i\le Y_i$, consider the event that no coordinate crosses its threshold, where a crossing means $X_i<c_i\le Y_i$. Split that event according as at least half the lower endpoints are below threshold or more than half the upper endpoints are at or above. With $m$ coordinates and conditionally independent crossing-forcing labels of posterior probability at least $p$ per eligible coordinate given the respective whole endpoint, both failure bounds are $\le(1-p)^{m/2}$. The paper obtains these labels from [independent mixed-radix digits](ordered-digits.md), despite dependence of the character coordinates.

## Limits

The mask index must be deterministic for each summand or the posterior bound must hold after selection. Compactness supplies no useful rate for $\varepsilon$. I did not verify all scale choices in the circle or product constructions.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open and worth testing. Resolve the normalized row projectors of the half-period operator into orthogonal blocks. Charge angular error to the smaller block weight and use the appropriate boundary law on each exceptional set. Check first for a winding channel whose failure is predictable from either boundary. See [the quantitative test](../coverage/openai.md) for the difference between a few bad endpoints and a mode chosen after observing them.
- Invariant subspace problem (2026-12-22) — ARGUED. The mechanism applies when a projection field and exact convolution identities are forced. The unrestricted problem lacks that implication.
