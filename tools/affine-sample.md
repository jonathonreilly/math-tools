---
name: Short affine sampling of a low-difference law
does: Approximate two output laws on the same Boolean seed and count their descriptions independently of the original randomness.
use_when: The input group may be enormous but the outputs are finite and higher additive differences vanish.
kind: counting
field: Additive combinatorics
status: proved
checked: CHECKED by Codex by conditioning on two affine coefficients and expanding translation operators.
source: [119 · sampling and expansion lemmas](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000119-low-degree-dealers-exponential-shares/tex/proof.tex#L44-L75)
found: 2026-12-22
---

## Statement

**PROVED.** Let $G,H$ be finite abelian groups, $|H|\le2^M$ for integer $M\ge0$, and $g_0,g_1:G\to H$ of additive degree at most $d\ge0$. This means all products of $d+1$ differences $\Delta_ag(x)=g(x+a)-g(x)$ vanish. Let $0<\gamma\le1$, $m=M+\lceil\log_2(64/\gamma^2)\rceil$. For independent uniform $a_0,\ldots,a_m\in G$, set $\rho(u)=a_0+\sum u_i a_i$ on the Boolean cube. With probability at least $15/16$ over the coefficients,
$$
\sum_{s=0}^1 d_{\rm TV}(g_s(\rho(U)),g_s(R))<\gamma/2
$$
where $U,R$ are uniform on the cube and on $G$, with coefficients fixed. Each composite is a multilinear polynomial in the bits with coefficients in $H$ and degree at most $d$. At most $|H|^{2\sum_{j\le d}\binom mj}$ pairs can occur as $G$ varies.

## Why it works

**CHECKED.** For distinct seeds hold fixed everything except $a_0$ and one coefficient where they differ. The two evaluations are a bijective image of that pair, including for composite exponent. Thus the empirical frequency at $y$ has variance $p_y(1-p_y)2^{-m}$. Cauchy–Schwarz bounds each expected squared TV by $2^{M-m}/4$. The square of their sum has expectation at most $2^{M-m}$. Markov gives the stated probability. Translation by $u_i a_i$ is $1+u_i\Delta_{a_i}$. The product expansion truncates exactly and gives the count.

## Limits

The distributional bound alone needs no degree. Small output cardinality is essential. This does not preserve all individual input values. Applying the result to a gap between two distributions costs the sum of the TV errors. I did not check the extensions to different characteristics in the note.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), failed for continuous links.** A finite empirical law is singular relative to a nonatomic link marginal. Center signs give a finite group but smooth Wilson weights do not automatically give bounded additive degree. A possible use is counting finite sign probes after a separate truncation proof.
