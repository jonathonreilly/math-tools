---
name: Two norms for a perturbed star average
does: Control the maximum norm of a semigroup by paying the dimension factor only after many small spectral errors.
use_when: A generator is a sum of local averages plus an error small in Euclidean norm but only bounded in row sum.
kind: multiscale
field: Random greedy processes
status: proved
checked: CHECKED by Codex by factoring the incidence operators and bounding the ordered integral remainder. Prefix hypotheses not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Sharp-Terminal-Leave-in-Random-Triangle-Removal-September-25-2026/The-Sharp-Terminal-Leave-in-Random-Triangle-Removal-September-25-2026.pdf §4, semigroup proposition and bootstrap, especially §4.2
found: 2026-12-22
---

## Statement

PROVED (finite bound extracted from the proof). On the $m>0$ edges of a finite simple graph without isolated vertices let $P$ sum the orthogonal projections onto constants on each vertex star, extended by zero. Let $R=R^*$, $\|R\|_{2\to2}\le\delta$, $\|R\|_{\infty\to\infty}\le M$. For any integer $K\ge1$ and $s\ge0$,
$$\|e^{-s(P+R)}\|_{\infty\to\infty}
\le (1+2s)\sum_{j=0}^{K-1}\frac{[Ms(1+2s)]^j}{j!}
+\sqrt m\,e^{s\delta}\frac{(s\delta)^K}{K!}.$$
In particular if $m\le n^2$, $\delta=O(n^{-\gamma})$, $\gamma>0$ fixed, and $M=O(1)$, then up to $s=\log n$ any fixed $K>1/\gamma$ gives polylogarithmic growth.

## Why it works

CHECKED. Map vertices to edge endpoint sums by $U$ and edges to star means by $V$. Then $P=UV$ and $VU=I+W$ for a stochastic neighbor matrix $W$. Differentiate $I-U\int_0^s e^{-t(I+W)}dt\,V$ to verify it equals $e^{-sP}$. Its maximum norm is at most $1+2s$ since $e^{-t}\|e^{-tW}\|_\infty\le1$. Expand Duhamel $K$ times. Each completed term uses the row bound. In the last integral take the Euclidean norm throughout, use $P\ge0$, $P+R\ge-\delta I$, simplex volume $s^K/K!$, and convert once at the end.

PROVED application. Triangle adjacency divided by triangles per edge decomposes over vertex links. If each link differs from its mean projection by $\eta$ in Euclidean norm, the sum has error at most $2\eta$ by quadratic forms, since every edge is in two stars. Even link walks supply that hypothesis. CITED early random graph control comes from Joos and Kühn.

## Limits

The fixed exponent can be huge. A logarithmically small perturbation need not pay for $\sqrt m$. Polylogarithmic growth still has to multiply a vanishing error. Neither a spectral gap nor decay follows.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open as an error estimate only. For a finite list of blocked loop responses indexed by edges, isolate a positive incidence average and estimate the rest in both norms. Kill if the residual has an order-one coherent mode, the list grows exponentially in cutoff, or the leading logarithmic loss multiplies an order-one source. The incidence identity alone also holds for abelian data.
