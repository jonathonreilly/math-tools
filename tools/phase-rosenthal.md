---
name: Gaussian comparison by a phase defect
does: Bound a centered sum's fractional moment by the single-jump cost plus the matching Gaussian moment with coefficient one.
use_when: Independence is available but symmetry of the individual summands is missing.
kind: bound
field: Probability inequalities
status: proved
checked: Codex checked the Jensen shift, product induction, integral signs and sharpness budgets.
source: https://hexagonmath.org/2612.07589v1 §§1–2, 4–5, direct comparison and sharpness
found: 2026-12-28
---

## Statement

PROVED — For independent centered real $X_i$, $1\le i\le n$, with finite $p$-moments, $2<p\le4$, put $A=\sum\mathbb E|X_i|^p$, $B=\sum\mathbb E X_i^2$. Then
$$\mathbb E|\sum X_i|^p\le A+B^{p/2}2^{p/2}\Gamma((p+1)/2)/\sqrt\pi.$$
For any prescribed positive $A,B$ this is the supremum when $n$ is free. For $2<p<4$ a reusable scalar lemma for centered real $\xi$ with $\omega=\mathbb E\xi^2/2<\infty$ is
$$|\mathbb E e^{i\xi}|+\mathbb E(1-\cos\xi)\le e^{-\omega}+\omega.$$

## Why it works

PROVED — Choose the sign to give characteristic phase $\gamma\in[0,\pi]$, put $k=(\pi-\gamma)/2$. The left side is $1-2\cos k\,\mathbb E\cos(\xi+k)$. Jensen for $-\cos\sqrt r$ continued constantly after $\pi^2$ reduces it to $1-\cos(s-k)-\cos(s+k)$ for $s=\sqrt{2\omega+k^2}\le\pi$. The paper proves $\cos x+\cos y+e^{-xy/2}-1+xy/2\ge0$ for $x,y\ge0$ by splitting at $\pi/2$, using the cosine product on the smaller argument. CHECKED — Here $(s-k)(s+k)/2=\omega$. Above $\pi$ the crude bound three suffices.

For $\xi_i=tX_i$ let $a_i=\mathbb E(1-\cos\xi_i)$ and $w=\sum\omega_i$. CHECKED — The excess of the product of moduli over $e^{-w}$ is at most $\sum(\omega_i-a_i)$ by telescoping products of contractions with nonnegative error allowances. Integrate the compensated cosine $\cos z-1+z^2/2$ against $|t|^{-1-p}dt$ at $z=tX$. Scaling gives the moment times a common positive constant. At four expand directly. For sharpness use $n$ fair signs of size $\sqrt{b/n}$ and a symmetric jump of size $n$ with probability $an^{-p}$. Solve $b+an^{2-p}=B$, $a+n^{1-p/2}b^{p/2}=A$ by continuity for large $n$. Then $a\to A,b\to B$ and the sign sum has uniformly bounded sixth moment.

## Limits

I did not independently prove every trigonometric estimate. The integral needs both strict endpoints. Additional asymmetric shifts cannot simply be inserted (§6). Perfectly correlated copies of a single fair sign grow like $n^p$ and violate the scale.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Open as a local error estimate only. Given the complement, Wilson links with no common plaquette factorize under product Haar measure. For a sum of conditionally centered independent terms apply the bound conditionally and retain the expectation of the conditional variance to power $p/2$. Kill if this fluctuating variance or the conditional means carry the full volume cost. It also works for U(1) and gives no group separation.
