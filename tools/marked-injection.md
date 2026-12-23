---
name: Dominating a random injection by independent marked choices
does: Transfer a nonnegative expectation from sampling without replacement to independent insertions at a cost per marked value.
use_when: Only a few target symbols matter and an observable extends to maps with repeats.
kind: comparison
field: Combinatorial probability
status: proved
checked: Codex compared the exact point masses and checked the constant at one sixth by hand
source: Note 000082 [Lemma 7.4, pp. 16–17](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000082-key-agreement-vs-small-memory/key-agreement-vs-small-memory.pdf)
found: 2026-12-22
---

## Statement

**PROVED.** Let $n$ labeled positions take values in $[N]$, of which $m$ are marked, $0\le m\le\min(N-n,n/6)$, $n\ge1$. Let $I$ be a uniform injection. Independently draw a uniform injection into the unmarked values, and at each position independently with probability $m/n$ overwrite its value by a fresh uniform marked value. Call the resulting map $J$ (no change if $m=0$). For every nonnegative function $f$ of a map,
$$\mathbb E f(I)\le (1-m/n)^{-n}\mathbb E f(J)\le3^m\mathbb E f(J).$$

## Why it works

For a fixed injection with $\ell$ marked images the new probability is
$$\frac{(1-m/n)^{n-\ell}}{n^\ell(N-m)_{n-\ell}},$$
where the falling factorial comes from ignoring the overwritten positions of the unmarked injection. Since $\ell\le m\le N-n$, $n^\ell\le(N)_\ell$ and $(N-m)_{n-\ell}\le(N-\ell)_{n-\ell}$. The original probability is $1/(N)_n$.

**CHECKED.** Concavity on $[0,1/6]$ gives $\log(1-x)\ge6x\log(5/6)$, and $3\cdot5^6>6^6$. Sum the pointwise comparison over injections and use nonnegativity off them.

## Limits

The output law permits repeated marked values. It retains dependence among unmarked positions. Signed averages require a bound on the absolute error or a separate positive comparison. The $3^m$ cost can overwhelm a weak tail. No full proof replay.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, untested.** For a permutation of boundary labels, compare a nonnegative event involving very few distinguished destinations after restricting to a subset of starting points. Test the spare-destination condition first. A full seam permutation has $n=N$ and fails it for every $m>0$. No direct application seen.
