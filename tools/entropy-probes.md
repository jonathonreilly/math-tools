---
name: Signed noisy-bit entropies for total variation
does: Approximate an even function of posterior bias by finitely many mutual informations with explicit error amplification.
use_when: Binary labels can be independently refreshed at chosen rates but the pointwise likelihood ratio is inaccessible.
kind: comparison
field: Information theory and polynomial approximation
status: proved
checked: CHECKED by Codex for posterior normalization, interpolation weights, the tail and a convex approximation.
source: [133 · entropy identities and density](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000133-statistical-difference-in-szk/tex/constant.tex#L17-L53) [133 · convex kernel and quantitative interpolation](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000133-statistical-difference-in-szk/tex/upper.tex#L6-L86)
found: 2026-12-22
---

## Statement

**PROVED.** Draw a fair bit $B$, then $S$ from a finite law $P_B$. Write $\theta=\mathbb E[(-1)^B\mid S]$, so $d_{\rm TV}(P_0,P_1)=\mathbb E|\theta|$. Keep $B$ with probability $\lambda$ and otherwise replace it by an independent fair bit, obtaining $B_\lambda$. With entropy in bits set $\varphi(x)=1-h_2((1+x)/2)$. Then $I(S;B_\lambda)=\mathbb E\varphi(\lambda\theta)$. The functions $\varphi(\lambda x)$ for dyadic $\lambda\in[0,1]$ span a uniformly dense subspace of the even continuous functions vanishing at zero on $[-1,1]$.

For an even rational polynomial $f(x)=\sum_{k\ge1}a_k x^{2k}$, $K\ge\max(1,\deg f)$ an integer, $\lambda_j=j/(64K)$, there are weights with
$$
\left|\mathbb E f(\theta)-\sum_{j=1}^K w_j I(S;B_{\lambda_j})\right|
\le 2^{-K}\|a\|_1,\qquad
\sum|w_j|\le 2^{11K+3}\|a\|_1 .
$$

## Why it works

**CHECKED.** For each observation of positive mixture mass, $\theta=(P_0-P_1)/(P_0+P_1)$. Refresh scales it by $\lambda$. The expansion $\varphi(x)=\sum_{k\ge1}c_k x^{2k}$ has $c_k=1/(2k(2k-1)\ln2)$, all positive and summing to one. Subtract earlier powers, divide by $c_k\lambda^{2k}$ and send dyadic $\lambda$ to zero. The remainder is uniformly bounded by $\lambda^2/c_k$. Polynomial approximation in $x^2$ proves density.

For the quantitative form take Lagrange functions $L_j(t)$ on $0,\lambda_1^2,\dots,\lambda_K^2$. Set $w_j=\sum_{k\le K/2}(a_k/c_k)[t^k]L_j(t)$ for $j>0$. Interpolation matches terms through $x^{2K}$. In $L_j(u/64^2)$ the numerator is a product of $K$ factors $K^2u-i^2$, $i\ne j$. The absolute denominator is $(K-j)!(K+j)!/2\ge(K/e)^{2K}/2$. Consequently $|[t^k]L_j|\le2\cdot960^K$ for $k\le K/2$. Use $1/c_k\le K^2$, $K^3\le2^{K+2}$, and bound the tail by $2^{-12(K+1)}\sum|w_j|$.

**PROVED · choosing $f$.** For odd $d\ge15$ let $q(t)=(T_d(t)/t)^4$ where $T_d$ is Chebyshev, and set $f(x)=\int_0^x(x-t)q(t)\,dt/\int_0^1(1-t)q(t)\,dt$. This even convex polynomial satisfies $(x-\delta)/(1-\delta)\le f(x)\le x$ for $0\le x\le1$, with $\delta=\int_0^1 tq/\int_0^1q\le7/d$. Indeed $q\le\min(d^4,t^{-4})$ and $q\ge d^4/7$ up to $1/d$ from the sine formula. Hence $f(\mathbb E|\theta|)\le\mathbb E f(\theta)\le\mathbb E|\theta|$. To distinguish two thresholds it suffices to separate these two envelopes at those thresholds.

## Limits

Signed coefficients are essential. A common error $\epsilon$ in the probes costs up to $\epsilon\sum |w_j|$. The quantitative nodes are rational and need not be dyadic. For integer multiples, a signed sum of entropies is a difference of entropies of independent products. That construction does not cancel measurement errors. No replay of the source's formal files.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Mark the two possible pairings of replicated slab ends by $B$, expose coarse endpoint observations as $S$, and estimate refreshed-label entropy differences. First test the error after multiplication by the weight norm. An ultraviolet-divergent absolute error or unresolved fine labels kills an inference to full trace purity. This could diagnose a chosen label without recovering the missing normalization.
