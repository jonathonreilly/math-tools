---
name: Subtracting a shifted lattice in relative potentials
does: Replace a conditionally convergent long-range sum by a periodic term and an absolutely summable displacement error.
use_when: Points match a lattice in mean square while the uncorrected interaction gradient is nonsummable.
kind: comparison
field: Infinite particle systems
status: proved
checked: CHECKED by Codex on the frequency filter, two tail regimes and the spatial boundary loss
source: https://hexagonmath.org/2612.07445v1 §§4–5, reference lattice, correction tail and spatial principal values
found: 2026-12-28
---

## Statement

PROVED. For $0<a<1$ let $g(t)=-|t|^a$, $\delta(y)=g(x-y)-g(x'-y)$ and $y_j=j+U+q_j$, $j\in\mathbb Z$, $0\le U\le1$, $\sup_j E q_j^2\le K$. Put $D_j=\delta(y_j)-\delta(j+U)$. With supremum over $|x|,|x'|\le R$,
\[
 E\sum_{|j|>M}\|D_j\|_\infty\le C_{a,R}(\sqrt K\,M^{a-1}+K/M),\qquad M\ge16(R+2).
\]
The symmetric label sum of $\delta(y_j)$ is $g_1(x-U)-g_1(x'-U)+\sum D_j$, with $g_1(t)=g(t)+\sum_{m\ge1}[g(t+m)+g(t-m)-2g(m)]$. With uniform exponential tails $P(|q_j|>t)\le Ce^{-ct}$ for $c>0$, the same limit holds a.s. for spatial truncations $|y_j-z|\le L$ uniformly on bounded sets of $z,x,x'$.

## Why it works

The paired lattice terms have derivative $O(m^{a-2})$. On $|q_j|\le|j|/4$ integrate once in displacement and once in the observation coordinate, yielding $C|q_j||j|^{a-2}$. On the complement use the global Hölder bound $2|x-x'|^a$ and Chebyshev. For a circle of integer length $N$ with the periodized kernel, summing over $N$ unit shifts kills all but frequencies divisible by $N$. The coefficient $N N^a|Nm|^{-1-a}$ equals $|m|^{-1-a}$ exactly.

## Limits

CHECKED. Under the exponential assumption Borel–Cantelli bounds $|q_j|$ by a random constant plus $O(\log(2+|j|))$. The two truncations differ by $O(\log L)$ boundary terms of order $L^{a-1}$, hence a vanishing loss. I did not check consistency of all conditional kernels. A displacement bound alone does not make the original sum absolutely convergent.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. A Wilson comparison would need a common reference whose extensive contribution cancels on both tori and a summable mixed variation. Test a massless Fourier mode on the two period lattices for a residual finite-size term.
