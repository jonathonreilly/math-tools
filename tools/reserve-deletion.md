---
name: Threshold reserves under worst-case job deletion
does: Compute the least initial resource robust to k unavailable operations and construct matching marginal lists with almost maximal robustness gap.
use_when: Tasks are optional, consume no permanent capacity beyond a known drain and unlock one another through net gains.
kind: counterexample
field: Combinatorial scheduling
status: proved
checked: CHECKED by Codex by hand for the order of quantifiers, the first unlocked job and the matching source lists.
source: https://doi.org/10.5281/zenodo.25657286 pp. 3–6, Theorems 1–2 and level test
found: 2026-12-26
---

## Statement

PROVED. A finite list of independent one-use jobs has nonnegative integer workspace s, saving g and drain b. At balance \(F\ge a=s+b\) a job changes F by \(g-b\). Observe the survivors of at most k deletions before scheduling sequentially and optionally. For integer \(D,k\ge0\), at each integer \(0\le x\le D\) form credits \((g-b)_+{\bf1}_{a<x}\). Let \(L_k(x)\) sum all but the k largest (zero if k exceeds the count). The minimum initial balance guaranteeing D is \(\max_x(x-L_k(x))\). At k=0 the credits may instead be \((x-a)_+-(x-e)_+\) with \(e=a+(g-b)_+\), so only the two endpoint multisets matter.

## Why it works

CHECKED. Before first crossing x only jobs starting below x help. For capped credits their contribution is at most the interval length below x. Conversely at \(x=F+1\) a positive-credit job is available, and its gain covers the credit removed at every level. Induct. Universal quantification over x and the deleted set commutes, so the worst deletions may vary with x.

PROVED example. For integers \(n,h\ge1\) put \(u_i=1+ih,T=u_{n+1},D=T+h+1,b=0\). Write triples (start, gain A, gain B). Use \((1,h,h),(1,h+1,T)\), then \((u_i,h+1,1),(T,u_{i+1},h+1),(T+h,1,u_i)\) for each \(1\le i\le n\). Gains permute, the first nonhelper and steps permute their endpoints, and the last two endpoints swap within i. A survives one deletion starting at 1 because each early gain is ≥h. B with its T-gain job missing must finance \(T-h-n\) to reach T, which suffices by running helper then steps. Thus reserves differ by \(n(h-1)\), asymptotically all of D as n,h grow together.

## Limits

Negative-gain jobs can be skipped. Mandatory tasks, a precommitted order or dependent deletions can invalidate the formula. The fixed-list-length extremal theorem later in the paper was not checked.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. A positive-gain schedule with independent deletions has no identified analogue for signed Wilson contributions.
