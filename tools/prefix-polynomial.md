---
name: A characteristic polynomial forces two-sided growth gaps
does: Force extensions above and below mean growth after every prefix of a finite automaton.
use_when: All states have the same total outdegree but the mean branching per symbol is nonintegral.
kind: bound
field: Digit partitions and matrix products
status: proved
checked: Normalized cylinder martingale and both deviations by hand (Codex)
source: https://hexagonmath.org/2612.07617v2 §6.1–6.2, Theorem 6.1, pp. 27–28
found: 2026-12-26
---

## Statement

PROVED for carries. CHECKED extension. Let $A_e$ be nonnegative integer $J\times J$ matrices for $\ell\ge2$ letters, $\sum A_e\mathbf1=d\mathbf1$. Put $y=d/\ell>0$, $f(x)=\det(xI-A_0)=\sum f_jx^j$ with $f(y)\ne0$ (automatic for nonintegral $y$). For any probability row $p$, the numbers $pA_w\mathbf1/y^J$ over words of length $J$ include one at most $1-\eta$ and one at least $1+\eta$, where
\[
 \eta=\frac{|f(y)|}{2\ell^J\sum_j |f_j|y^j}.
\]
If every row of every letter has a positive entry, repeat from the normalized row after each block. This gives lower and upper extremal exponential rates separated from $y$ by factors $(1\mp\eta)^{1/J}$.

## Why it works

CHECKED. The normalized counts $R(w)$ average to the prefix value over all extensions. By Cayley–Hamilton, $\sum f_j y^j(1-R(0^j))=f(y)$. Some prefix therefore deviates by $2\ell^J\eta$ or more. Extend it preserving the sign and magnitude of deviation. The mean at depth $J$ is one, so the opposite deviation costs at worst division by $\ell^J-1$.

PROVED. With digits $D\supseteq\{0,\ldots,\ell-1\}$ finite and nonnegative, set $A_e(s,t)=1_{e+\ell t-s\in D}$ on carries $0,\ldots,\lceil\max D/(\ell-1)\rceil$. Append a fixed high part at least the maximum carry to turn unrestricted path counts into representation counts up to a fixed factor.

## Limits

This is an existence bound for words chosen adaptively. Uniformity can be lost exponentially with the state size. I did not check the paper's lists of spectral certificates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. A real Wilson transfer kernel lacks the nonintegral rational obstruction. A growing matrix truncation also loses the margin.
