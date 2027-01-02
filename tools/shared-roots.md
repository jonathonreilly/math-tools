---
name: Shared generators from dense partial knowledge
does: Force every label of a Latin multiplication table from a dense known region and logarithmically many common extra labels.
use_when: Any two entries of a product triple determine the third but simultaneous propagation is costly.
kind: local-to-global
field: Quasigroup algorithms
status: proved
checked: CHECKED by Codex by counting misses in the Latin square and tracing both division inputs.
source: https://arxiv.org/pdf/2612.35992v1 §2.4 and Lemma 7.3, pp. 6 and 32
found: 2026-12-26
---

## Statement

PROVED. Partition a finite nonempty quasigroup $T$ into batches. Each triple $a*b=c$ permits inference of any one batch label from the other two (including the case of two inputs in a single known batch). If initially known batches cover at least $2^{-h}|T|$ points for an integer $h\ge0$, there are at most $h$ further batches, common to all targets, after whose disclosure each target can be inferred using at most $2h+1$ triple rules. Here the labels are data on whole batches. The rule must genuinely be available for every triple.

## Why it works

CHECKED. From covered points $A$ choose $x$ minimizing the complement of $A\cup xA$ and disclose its batch. For each missed point $z$, exactly $|A|$ choices of $x$ hit it, by right division. The mean missed fraction after the union is the old fraction squared. After $h$ rounds the complement has fraction at most $(1-2^{-h})^{2^h}\le e^{-1}$. Each reached point has a history of at most $h$ rows. Given $v$, the sets $A$ and $vA$ now overlap by left cancellation, so some $y,v*y$ are both covered. Trace both histories and divide once.

## Limits

ARGUED. Density is point-weighted. This is exact recovery with extra answers supplied, with no bound on accumulated noise or on finding a globally consistent set of answers. I did not check the lifting algorithm built on these rows.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, failed as a direct propagation rule. Two SU(2) conjugacy classes do not fix the product class. Two traceless elements can square to $-I$ or multiply to $I$ by reversing the second.
