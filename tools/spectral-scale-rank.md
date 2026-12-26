---
name: Ordered spectral comparison by a common separating scale
does: Compare each ordered small singular value at an interior point with its endpoint value using convex regularized matrices.
use_when: Resolvent-like eigenvalues below a moving scale can be detected but their eigenspaces rotate.
kind: comparison
field: Optimal transport and matrix analysis
status: proved
checked: CHECKED by Codex by an alternative finite mesh argument with explicit constants below.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Bi-Holder-Transport-from-Weak-MTW-September-25-2026/paper.pdf §3.4, interior-to-endpoint spectral comparison (spectral.tex)
found: 2026-12-22
---

## Statement

PROVED in the source for the ordered singular values of $d\exp_x$ on extended minimizing segments. CHECKED abstract version of its matrix step. Fix $a,S,c,C,\delta_0>0$, $n\ge1$, and functions $0<s_1(t)\le\cdots\le s_n(t)\le S$ for $-a\le t\le1$. For every $0<\delta\le\delta_0$ suppose a symmetric matrix $F_\delta(t)$ is convex in quadratic-form order and its decreasing eigenvalues satisfy
$$
 c\,\frac{\delta}{s_i(t)+\delta}-C\delta\le
 \lambda_i(F_\delta(t))\le C\,\frac{\delta}{s_i(t)+\delta}+C\delta .
$$
Then $s_j(0)\ge e^{-R_*}s_j(1)$ for every $j$, with the following sufficient constants. Put $B=2C$, $g=\min(c,C)/4$, $d=\min(1,\delta_0,g/(8C))$, $L=\log(1+8C/g)$, $\eta=\min(1/2,g/(8B))$. Choose an integer $M>8B/(g\min(a,\eta))$. Take
$$
 R_*=4\max\{L,\log(S/d),\,n(M+2)L\}+1.
$$

## Why it works

The paper extracts a convex limit on the interior. One logarithmic scale avoids every eigenvalue at each fixed point of a countable dense set, forcing a spectral gap and constant rank. Endpoint convexity prevents loss of rank.

CHECKED finite proof. Suppose $R=\log(s_j(1)/s_j(0))>R_*$. Use $M+1$ evenly spaced points from $0$ to $1-\eta$, plus $1$. In the middle half of the log interval avoid radius $L$ about all sampled $\log s_i$. This is possible since $2n(M+2)L<R/2$. The selected $\delta$ is below $d$. At every sample each eigenvalue is either at least $2g-g/8$ or at most $g/4$. The $j$th starts high and ends low. Yet $\|F_\delta\|\le B$ and scalar convexity bounds interior secants in norm by $2B/\min(a,\eta)$. Successive interior eigenvalues change by less than $g/4$. Finally $F_\delta(1-\eta)\le\eta F_\delta(0)+(1-\eta)F_\delta(1)$ implies $F_\delta(1)\ge F_\delta(1-\eta)-2B\eta I$. Impossible.

## Limits

In the paper $p+tq$ stays minimizing for $-a_0\le t\le1$, $p\cdot q>0$ and $|q|^2/(p\cdot q)\le B_0$. Restrict to $a=\min(a_0,1/(2B_0))$. Conjugating the shortened radial Hessian defect by $I+tqq^*/(p\cdot q)$ converts transverse MTW to full convexity using the radial kernel. Closed segments follow by shortening. I did not verify the geometric spectral profile. The explicit constant deteriorates exponentially with dimension.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, failed as a direct full-spectrum estimate. Using all modes loses uniformity in $n$. A fixed probe compression would need a separate estimate for the omitted low-energy states and uniform convexity along an extended parameter interval.
