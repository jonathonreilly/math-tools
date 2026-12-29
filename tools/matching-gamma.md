---
name: Gamma rescaling from partial to perfect matchings
does: Transfer a zero-free disk for a centered interaction to the perfect matching polynomial by one scalar saddle.
use_when: The unconditioned pairing sum is tractable but conditioning on completion couples every edge.
kind: counting
field: Probabilistic combinatorics
status: proved
checked: CHECKED by Codex by inverse gamma moments and counting the powers left after tree differentiation.
source: https://doi.org/10.5281/zenodo.25650699 Lemma 7.1 and §§7.2–7.5, pp. 15–17
found: 2026-12-26
---

## Statement

**PROVED.** For sufficiently large even $N$ and simple $j$-regular $H$ on $[N]$, $j\ge\lfloor N^{1/200}\rfloor$, put $p=j/(N-1)$, $Y_{aa}=0$, $Y_{ab}=\mathbf1_{ab\in H}/p-1$ off diagonal, $B=Y/N$. If $\|B\|_{\rm op}\le2j^{-1/3}$, then for a uniform perfect matching $M$ of $K_N$,
$$
W(t)=\mathbb E\prod_{e\in M}(1+tY_e)
$$
has no zero on $|t|\le j^{10^{-5}}$. For fixed $L$ with $10^{-5}(L+1)>1200$, the Taylor polynomial of $\log W$ at zero through $L$ approximates $\log W(1)$ to $O(N^{-4})$, taking the branch zero at zero.

## Why it works

**CHECKED.** If $R(z)=\sum_{S\ \mathrm{matching}}\prod_{e\in S}zB_e$ and $X$ is gamma with shape $(N+1)/2$ and rate $N/2$, then $W(t)=\mathbb E R(t/X)$. Indeed $\mathbb E X^{-k}=\prod_{i=1}^k N/(N-2i+1)$, exactly the completion probability times $N^k$.

**PROVED.** Write $R$ by Wick pairing with covariance $zB$. Zero row sums permit insertion of $\exp(-\sum \xi_a)$. Complete the quadratic, leaving the vertex function $(1+w)e^{-w+w^2/2}-1=O(w^3)$. A tree on $v$ vertices uses $2(v-1)$ derivatives, leaving at least $v+2$ powers, enough to pay the absolute row sums in the paper. This gives $\log R=o(N)$ on a disk of twice the exponent. In the central gamma integral the exponent per site is $(\log x-x+1)/2+N^{-1}\log R(t/x)$. Shift the contour through its perturbed saddle near one. Bound the tails separately by tilted inverse moments for $k\le N/32$ and coefficient decay beyond.

## Limits

Averages of nonvanishing complex numbers may vanish. The saddle and tails are essential. I did not rederive all cluster bounds or the uniform complex contour error. The enormous fixed Taylor order is a proof device.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct matching formula. Test the method of removing the linear and quadratic local terms on a blocked measure. A surviving linear coupling to a gauge zero mode defeats this particular expansion.
