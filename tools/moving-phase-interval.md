---
name: Excluding long moving alignments by a large-prime tail
does: Force finiteness of exact phase coincidences when an interval product identity clears to a polynomial relation.
use_when: The lower index is free to move and a large prime in a prefix could occur before that index.
kind: rigidity
field: Analytic number theory and scattering
status: proved
checked: CHECKED by Codex. Checked the divisibility, the direction of the cutoff comparison and the multiplicative separation.
source: https://hexagonmath.org/2612.10683v1 §4, finite alignment. Retitled paper only, original record https://hexagonmath.org/2612.09647v1 withdrawn.
found: 2026-12-28
---

## Statement

PROVED using CITED prime estimates. Fix $b>0$, $\gamma=ib/2$. There are only finitely many pairs of integers $0\le j<h$ with
\[
\prod_{m=j+1}^h(\gamma-m)=\prod_{m=j+1}^h(\gamma+m).
\]
These are the coincidences modulo $\pi$ of the Coulomb phases in [phase completion](phase-completion.md).

## Why it works

CHECKED. A single coincidence gives a nonzero integer polynomial annihilating $\gamma$ (the next-to-leading coefficient is nonzero). Its primitive minimal polynomial $g$ has degree $D\ge2$. By Gauss's lemma, evaluating each identity at $j<n\le h$ forces $g(n)\mid\prod_{m=j+1}^h(n+m)$. Thus this interval contributes nothing to
\[
L(h)=\sum_{p>2h}v_p\big(\prod_{n=1}^h |g(n)|\big)\log p,
\]
so $L(h)\le L(j)$ with $L(0)=0$.

CITED input from Sah, Propositions 2.1 and 3.1 as used in §4. Prime contributions up to $N$ are asymptotic to $N\log N$ and those between $N$ and $2N$ are $O_g(N)$. Subtract from $DN\log N+O_g(N)$ to get $L(N)\sim(D-1)N\log N$. The sum of $\arctan(b/(2m))$ on the interval is a positive multiple of $\pi/2$ by the phase identity. For $j>0$ it is at most $(b/2)\log(h/j)$. Therefore $j/h\le e^{-\pi/b}<1$, contradicting the tail comparison along any unbounded sequence.

## Limits

ARGUED. The fixed polynomial and a uniform ratio gap are essential. An asymptotic without a remainder need not exclude $j/h\to1$. I did not verify the cited prime theorems or infer an effective bound.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no use seen. No fixed algebraic parameter with an exact interval product identity has been exhibited on the Wilson trajectory.
