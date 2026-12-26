---
name: Entropy cost of forgetting edge orientation
does: Bound residual uncertainty about a directed edge by dependence of its endpoints and entropy of the second endpoint.
use_when: Each observed pair is unordered and its entries must differ, even conditional on other data.
kind: bound
field: Entropy inequalities and Lorentzian polynomials
status: proved
checked: Norm-to-entropy conversion, tensorization and sharpness at the uniform law (Codex, by hand)
source: https://hexagonmath.org/2612.08279v1 Theorem 2, Lemma 3 and §§2–4
found: 2026-12-26
---

## Statement

PROVED. For strings $X,Y$ of the same finite length over $s\ge3$ letters assume $X_i\ne Y_i$ almost surely. Reveal $U=(\{X_i,Y_i\})_i$. With $b_j=(j-1)\log 2/\log j$, $k=b_{s-1}$, $K=b_s$,
$$H(X\mid U)\le k I(X;Y)+(K-k)H(Y).$$
No independence across positions is needed. One can condition all quantities on common side information.

## Why it works

The source proves $\|(x_i y_j+x_j y_i)_{i<j}\|_Q\le\|x\|_Q\|y\|_{Q/r}$ for nonnegative vectors, $Q=1+1/k,\ r=K/k$. It bounds the cross term in a binary power by $2(2^{Q-1}-1)(uv)^{Q/2}$, then reduces a diagonal minus rank-one form to a scalar rational inequality, isolating large atoms.

CHECKED. Set $x_i=P_X(i)^{1/Q}$ and $y_j=P_Y(j)^{r/Q}$. Apply the variational inequality for log-sums to the $Q$-powers with law $U$, and within each pair with the conditional orientation law. This gives $H(U)+QH(X|U)\le H(X)+rH(Y)$. Multiply by $k$ and use $H(X|U)=H(X,Y)-H(U)$. Apply $(k+1)H(X,Y)\le kH(X)+KH(Y)+H(U)$ at each coordinate given both pasts. Dropping extra history on the right gives exactly the string inequality. A uniform directed edge attains equality since $b_s\log s-b_{s-1}\log(s-1)=\log2$.

## Limits

The full scalar estimates for the norm inequality, particularly the small-alphabet cases, were not rechecked. Self-loops invalidate the norm argument. The information term couples entire strings.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. A forced distinct unordered pair at every site does not arise from two unconstrained gauge replicas.
