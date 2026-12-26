---
name: Shell bound by removal and unit refill
does: Estimate relative boundary mass of weighted multiplicity vectors without a lattice spacing hypothesis.
use_when: Many additive presentations must survive a small shift of the weight cutoff.
kind: counting
field: Additive asymptotics
status: proved
checked: Reader reconstructed the move counts and distinguished-type collision case. Rank recovery thresholds not checked.
source: https://arxiv.org/pdf/2612.40058v1 §6, Lemma 6.7, equation (7)
found: 2026-12-26
---

## Statement

PROVED. Let a locally finite list of real weights b≥1 include a distinguished weight 1. Count types with multiplicity by A(u), the number with b≤u. Let G(u) count nonnegative integer vectors of total weight ≤u, including zero. For 0<k<u,
\[
 1-G(u-k)/G(u)\le \frac{2A(u)(\lfloor k\rfloor+1)}{u-k}.
\]

## Why it works

CHECKED. A vector in the shell of weight w has labelled moves removing r copies of one occupied type b, 1≤r≤ν_b, and adding j distinguished units, 0≤j<⌊b⌋. There are at least w/2 choices. For fixed image and b, losses rb−j lie in an interval of length k and are spaced by at least one, including between successive r blocks. Each loss determines the labels and hence the preimage, even if b is the distinguished unit. Count both ways.

## Limits

Counting presentations is essential. Identifying equal totals, imposing exclusion, or using Boltzmann weights changes the count. Useful if the type count is small compared with u/(1+k).

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Independent additive occupations would allow a trace truncation check, but Gauss constraints need not survive one removal and the numerator counts weighted states.
