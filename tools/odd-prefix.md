---
name: Paying for odd invariant prefixes by overshoot
does: Strengthen a displacement lower bound for affine signed swaps by a parity charge on every preserved prefix.
use_when: A swap must cross an interval boundary to change a hidden parity.
kind: bound
field: Coxeter combinatorics
status: proved
checked: Codex by hand, prefix parity and the per-coordinate charge
source: https://hexagonmath.org/2612.08157v1 §2 lemma and proposition, §3 case A1
found: 2026-12-26
---

## Statement

PROVED. Fix $n\ge1,\ N=2n+2$. Take bijections $w$ of $\mathbb Z$ with $w(-i)=-w(i)$ and $w(i+N)=w(i)+N$. Write $D(w)=\sum_{i=1}^n|w(i)-i|$. Count in $b(w)$ those $1\le j<n$ where $w$ preserves $\{\pm1,\ldots,\pm j\}$ and sends an odd number of $1,\ldots,j$ below zero. Choose distinct $x,y$ outside $(n+1)\mathbb Z$. Require either $x\not\equiv\pm y\bmod N$ or $x+y$ an odd multiple of $N$. A reflection $t$ swaps them and their simultaneous sign and period translates, fixing all other classes. Then
$$
D(wt)/2+b(wt)\le D(w)/2+b(w)+D(t)/2 .
$$
Hence any such factorization from the identity costs at least $D(w)/2+b(w)$ with reflection cost $D(t)/2$.

## Why it works

CHECKED. Put $u=wt$. If a newly counted prefix stayed inside under $t$, the swap there would be trivial, unsigned, or paired with two sign changes. A lone sign flip inside is forbidden. Thus some $i\le j$ satisfies $|u(i)|\le j<|t(i)|$. For that $i$ the number of possible cuts is at most $(|t(i)|-\max(i,|u(i)|))_+$. This is bounded by half the slack along $i\to t(i)\to u(i)$ by projecting onto the interval between the endpoints. The second legs sum to $D(w)$ because $t(1),\ldots,t(n)$ represent the free classes modulo sign and period.

## Limits

The allowed reflections matter. A lone flip can change parity with no such excursion. PROVED in §3, the matching upper bound for elements with even global parity uses a case split that I did not verify in full.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. The temporal transfer spectrum carries no ordering whose invariant prefixes have this swap law.
