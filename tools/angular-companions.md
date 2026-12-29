---
name: A common companion hyperplane from truncated tail directions
does: Force all independent projection tests through one hyperplane without any finite covariance.
use_when: Every linear functional has an independent partner but the second moment diverges.
kind: rigidity
field: Probability
status: proved
checked: CHECKED by Codex via a tail split with one subsequence for all pairs and a compactness argument. No audit of the finite-moment classification.
source: https://hexagonmath.org/2612.07516v1 — Infinite-second-moment section, plane lemma and subsequent splitting argument · [TeX 22](../work/22.txt) lines 215, 254
found: 2026-12-27
---

## Statement

PROVED for dimension three. CHECKED same argument in every finite \(d\ge2\). Let \(X\in\mathbb R^d\), \(\mathbb E|X|^2=\infty\). Suppose for each nonzero \(a\) some unit \(b\) gives \(a^TX\) independent of \(b^TX\). There is a fixed hyperplane \(W\) containing such a \(b\) for every \(a\), and every companion of each \(a\notin W\) belongs to \(W\).

## Why it works

Tilt the direction law by \(\min(|X|^2,R^2)\), normalized by its expectation \(L_R\to\infty\). Take one weak subsequential limit on the sphere. For independent unit directions \(a,b\), the mean under the tilt of \(\min(|a^Tu|^2,|b^Tu|^2)\) is bounded by
\[
 L_R^{-1}\int_0^{R^2}\Pr(|a^TX|^2>t)\Pr(|b^TX|^2>t)\,dt.
\]
CHECKED. Above a fixed \(T\) the second factor is at most \(\epsilon\), hence this is \(\le T/L_R+\epsilon\). The nonnegative continuous test therefore vanishes on the limit support. Fix any support point \(h\). Then \(a\notin h^\perp\) forces \(b\in h^\perp\). Approximate \(a\in h^\perp\) by \(a+h/n\), take a converging subsequence of partners, and pass independence by characteristic functions.

## Limits

A hyperplane of partners need not itself give an independent block. In dimension three the paper next uses the bivariate classification and the Hessian of a squared characteristic function to obtain the splitting. The tilt argument requires divergent normalization.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. No direct use. The bounded link variables do not have the required divergent moment.
- Rao's independent projection problem in dimension four (2026-12-27) · ARGUED, open in the source. Test the induced three-dimensional hyperplane law for degeneracy before applying the lower-dimensional classification.
