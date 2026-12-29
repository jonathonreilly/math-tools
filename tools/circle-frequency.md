---
name: Dyadic detection of large annihilator frequencies
does: Bounds a half-turn displacement by cheap subgroup shifts and first differences on dyadic scales.
use_when: A subgroup kills all low total frequencies detecting a target translation.
kind: multiscale
field: Fourier analysis on finite groups
status: proved
checked: Codex checked the dyadic constants and the excluded-coordinate branching threshold
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-Circle-Obstructions-Binary-Codes-and-Histogram-Embeddings-for-Edit-Distance-September-27-2026/paper.pdf §§3 and 6, Weighted finite-circle inequality and Large total leaf frequency
found: 2026-12-26
---

## Statement

**PROVED.** Let $M\ge2$ be even, $V=((M^{-1}\mathbb Z)/\mathbb Z)^r$, $r\ge1$, $H\le V$, $w=(1/2,\ldots,1/2)$. Use centered integer frequency representatives $\alpha_i$ of modulus at most $M/2$. Suppose every character trivial on $H$ and nontrivial on $w$ satisfies $\sum_i|\alpha_i|\ge B>0$. For any $F:V\to\ell_1$ put $\Delta(z)=\mathbb E_{x\in V}\|F(x+z)-F(x)\|_1$. Then
\[
\Delta(w)\le2\mathbb E_{z\in H}\Delta(z)
 +B^{-1}\sum_{i=1}^r\sum_{a=1,2,4,\dots\le M/2}(M/a)\Delta((a/M)e_i).
\]

## Why it works

Boolean cuts and Parseval express $\Delta$ as a nonnegative combination of $|1-\chi_\alpha|^2$. Subgroup averaging gives 2 outside the annihilator. **CHECKED** for $\alpha_i\ne0$ the largest dyadic $a\le M/(2|\alpha_i|)$ puts $a|\alpha_i|/M$ in $(1/4,1/2]$. Its multiplier is at least 2 and $M/a\ge2|\alpha_i|$. The target multiplier is at most 4.

**PROVED** example. Use the $m^m$ leaves of an $m$-ary tree of height $m$ for large $m$. Assign distinct primes $p_{\ell i}\in(m^3,m^5]$ to height and child index. Take $M$ twice their product. At every node generate a shift by $1/p_{\ell i}$ on all descendant leaves except those of child $i$, zero elsewhere. For frequency sums $s_v$ below nodes, annihilation implies $s_v\equiv s_{vi}\pmod{p_{\ell i}}$. The root sum is odd. If total magnitude is below $B=m^{3m/4}$, fewer than $m/4$ primes per node can divide a nonzero sum. Iteration gives at least $(3m/4)^m\ge B$ nonzero leaves, impossible.

## Limits

The dyadic sum can cost $\log M$ even on Lipschitz data. These are averages over base states. The example needs each node shift available separately. Controlling one synchronous translation cannot substitute for the subgroup average.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use yet. A single global parity test permits a character on just one leaf. Independent excluded-child tests at order two would instead force every child of an odd parent to be odd, impossible at even branching. First check whether these individual shifts are available at low cost on the Wilson measure. The center alone gives no such bound.
