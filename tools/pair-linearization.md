---
name: Affine restriction preserving a prescribed pair
does: Propagate one coincidence at late gates to a flat of constant directional difference.
use_when: Products are Boolean and linear combinations between products are unrestricted.
kind: rigidity
field: Boolean function complexity
status: proved
checked: Codex by hand, checked the three restrictions and induction
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000144-multiplicative-complexity-lower-bound/tex/pair.tex#L39-L52 (Two inputs at once, two-point lemma)
found: 2026-12-22
---

## Statement

PROVED. Let $f:\mathbb F_2^n\to\mathbb F_2$ be computed by $A$ binary multiplications with arbitrary intervening affine operations. For an integer $0\le t\le A$, $2t<n$, some $d\ne0$ and affine flat $F=F+d$ of codimension at most $A-t$ satisfy $f(x+d)+f(x)=$ constant on $F$.

## Why it works

CHECKED. Record both inputs of each of the last $t$ products. Two points have the same record by counting. Retain both. For each earlier gate in order its inputs $u,v$ are now affine. One of $u,v,u+v$ agrees at the pair. Fix it, spending at most one equation. In the sum case $uv=(1+c)u$ when $u+v=c$. The pair difference $d$ is still tangent. At each late gate the input differences are constant by induction, hence vanish by the record. Thus its product difference vanishes too.

## Limits

Reversing the order need not yield a flat. Over larger fields the sum case uses a square, which need not be affine over the field. I did not check the separate average-case or monomial results.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. The Wilson action is real and its conditional product integrals do not have Boolean idempotence.
- Explicit Boolean circuit lower bounds (2026-12-22) — ARGUED, open. The dimension guarantee becomes vacuous near $3n/2$ products. Improving it requires more structure than the pair alone.
