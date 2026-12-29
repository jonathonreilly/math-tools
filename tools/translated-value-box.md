---
name: Controlling a rational relation by translated boxes
does: Near-minimal growth of translates of an independent box bounds both the denominator and the size of a new coordinate.
use_when: Dimension estimates control distinct additive costs but a small rational denominator alone gives no slope control.
kind: counting
field: Birational geometry
status: proved
checked: CHECKED by Codex with explicit constants and both signs of displacement
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-klt-complements-for-Fano-contractions-September-25-2026/build/sections/cheap-collapse.tex#L39-L91 (§ on translated boxes) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-klt-complements-for-Fano-contractions-September-25-2026/build/sections/rank-growth.tex#L491-L538 (§ on divisorial index)
found: 2026-12-26
---

## Statement

**PROVED, constants made explicit here.** Let $t_1,\ldots,t_r\in\mathbb R$ be rationally independent, $r\ge1$, $T,A\ge1$, $s\in\mathbb R$, $N$ an integer $> 2(A+1)^2$, $L=\lceil NT\rceil$. If
$$
 |\{as+\alpha\cdot t:0\le a<N,\ 0\le\alpha_j<L,\ a,\alpha_j\in\mathbb Z\}|\le A(NT)^r,
$$
then $s=\gamma\cdot t$ for unique rational $\gamma$. Its least common denominator $D$ satisfies $D\le A$ and $\|\gamma\|_\infty\le4(A-1)T$.

## Why it works

**CHECKED.** Outside the span one gets $NL^r$ distinct points. Inside it count the boxes $a\gamma+[0,L)^r\cap(a\gamma+\mathbb Z^r)$ in coefficient space. At least $\min(N,D)$ have distinct fractional parts, so $D\le A$. Use just $a=0,D,\ldots,qD$ for $q=\lfloor(N-1)/D\rfloor$. Project to coordinate $j$. The union has $L+q\min(L,D|\gamma_j|)$ integer positions, each with at least $L^{r-1}$ lifts. Since $qD\ge N-D>N/2$, $q>A-1$, the minimum cannot saturate. Now use $L\le2NT$.

## Limits

Distinct real values must be counted exactly. Coarse binning collapses irrational examples. The paper later counts entire cosets of integral probe values by multiplying each representative by a full probe box. This requires independence of initials within a box. I did not check the geometric section-count inputs.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED.** No direct use. Spectral energies need not add under products of observables, and an upper bound on the number of values misses their multiplicities.
