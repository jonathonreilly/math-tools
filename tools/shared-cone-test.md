---
name: A conditional correlation bound from coupled leaves
does: Control even a data-dependent vector test by many copies with a common input and nearly independent outputs.
use_when: Only the branch marginals and the joint leaf law are controlled, and the test may depend on the revealed instance.
kind: bound
field: Metric geometry and probability
status: proved
checked: CHECKED by Codex by a Hilbert-space second moment expansion and a scalar saturation test.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-hyperbolic-group-with-no-geometric-CAT0-action-September-25-2026/paper.pdf — §5.2, tangent cone means and conditional test (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-hyperbolic-group-with-no-geometric-CAT0-action-September-25-2026/build/sections/05-energy.tex#L166-L296)
found: 2026-12-26
---

## Statement

PROVED. On a finite law $\mu$ consider $h(I)$ and $v(e)$ in a complete CAT(0) Euclidean cone with vertex $0$, norms bounded by $B,M$ respectively. Put $2\langle a,b\rangle=\|a\|^2+\|b\|^2-d(a,b)^2$. Under a reference finite law $\lambda$ of $e$, assume $v$ has barycenter $0$ and second moment one. Suppose a coupling of $t$ copies has identical $I$ in all branches, branch laws within total variation $\eta$ of $\mu$, and joint leaves within $\eta$ of $\lambda^{\otimes t}$. Then
$$
 \mathbb E_\mu \langle h(I),v(e)\rangle
 \le B\sqrt{1/t+2M^2\eta}+2BM\eta .
$$
This holds uniformly over bounded choices made after the instance has been seen. In Hilbert space use $-h$ too to bound the absolute value.

## Why it works

Let $m_1=v_1$, then move from $m_{j-1}$ a fraction $1/j$ toward $v_j$. Along cone geodesics the radial square satisfies the exact Euclidean interpolation identity. Subtract the CAT(0) convexity inequality for distance squared to $h$. This makes pairing with $h$ concave, so the average branch test is at most $B\|m_t\|$ pointwise. The common input can depend arbitrarily on the leaves. For iid leaves the barycenter variance inequality gives $a_j\le(1-1/j)^2 a_{j-1}+1/j^2$ for $a_j=\mathbb E\|m_j\|^2$, hence $a_j\le1/j$. Transfer this bounded statistic and the branch tests by total variation.

CHECKED in Hilbert space all cross terms of the independent mean vanish. With iid fair signs and common $I=\sum_j v_j$, choose $h=\operatorname{sign}I$ and $\mu$ the one-branch marginal. Even at zero error the test equals $\mathbb E|I|/t$, on the scale $1/\sqrt t$.

## Limits

An exact conditional independent resampling given $I$ usually has correlated unconditional leaves. The joint comparison is essential. In a cone no additive inverse is assumed. I did not verify the paper's entire limiting configuration.

## Tried on

- Yang–Mills (2026-12-26). ARGUED try a bounded centered matrix coefficient on a remote slice against a shared boundary. CHECKED a necessary test in Hilbert space with exact branch laws. Jensen gives $\mathbb E\|\mathbb E[v\mid I]\|^2\le1/t+2M^2\eta$. If this lower bound on the required error is already too large, the coupling cannot help. A bound for one observable also omits trace multiplicities. No cutoff-uniform coupling obtained.
