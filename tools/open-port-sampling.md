---
name: Leave-one-out heralding
does: A uniform product overlap gives a one-copy success branch despite correlated simulator outputs.
use_when: Only destructive informationally complete measurements on the other outputs are available.
kind: local-to-global
field: Quantum information
status: proved
checked: Leave-one-out error and overlap conversion by Codex (hand check)
source: https://hexagonmath.org/2612.05795v1 §7.1, Lemma 15, pp. 15–16
found: 2026-12-22
---

## Statement

PROVED. Fix finite dimension $d$, a unitary channel $U$ and its trace-one Choi projector $\phi$ using the normalized maximally entangled input. For physical channels on $n$ copies let $\sigma_n$ be their normalized Choi states. Assume Bell-pair preparation, a fixed finite informationally complete POVM on a pair, random routing, outcome-dependent acceptance, discarding and the required parallel and sequential compositions. If along $n\to\infty$ either $\liminf\operatorname{Tr}(\sigma_n\phi^{\otimes n})\ge p$ or $\limsup\|\sigma_n-\phi^{\otimes n}\|_1/2\le1-p$ with $0\le p\le1$, the closure of physical binary instruments contains a success map $cU$, $c\ge p$.

## Why it works

CHECKED. With ideal readout law $q$, accept empirical law $f$ with probability $(1-\|f-q\|_1/\tau)_+$, $\tau=n^{-1/4}$. Ideal rejection $\eta=o(1)$ follows from finite variance. Actual acceptance $c_n$ has lower limit at least $p$ by trace distance or $\sqrt{\mathrm{overlap}}\le\sqrt{c_n}+\sqrt\eta$ (split at the effect). Keep a uniform random input open and test the other pairs. Omitting one result changes acceptance by at most $2/(n\tau)$. Thus the successful pair's subnormalized readout is within $\tau+2/(n\tau)$ of $c_n q$ in $\ell^1$. Invert the fixed measurement and take a compact subsequence of both branches.

## Limits

The inverse measurement norm multiplies the error. A growing local dimension or only marginal overlap removes the guarantee. I did not verify all of Theorem 14.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. A large overlap with a specified product vacuum is already a strong unproved assumption, and the reconstruction constant could grow with the cutoff.
