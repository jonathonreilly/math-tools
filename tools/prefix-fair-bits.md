---
name: Constant expected rejection overhead from binary prefixes
does: Sample a uniformly coded finite set within a constant number of bits of its entropy.
use_when: Full-word rejection wastes long suffixes and all congruences can be split off before sampling.
kind: construction
field: Randomized algorithms
status: proved
checked: CHECKED by Codex for the last incomplete field, rare straddling and restart accounting
source: https://hexagonmath.org/2612.08361v1 · Appendix A, unresolved-row lemma and fair-bit proof
found: 2026-12-26
---

## Statement

PROVED. Suppose each element of a nonempty F has one accepted word among $2^q$, success probability at least a fixed c>0. A bounded header chooses a box, then prescribed zeros pad to a fixed total length, then independent uniform binary fields of possibly different lengths remain. Each box has bounded dimension d and a bounded list of linear inequalities on its integer fields, with bounded ratio R of largest to smallest nonzero absolute coefficient in each row. With fresh restarts one can draw uniformly with expected $\log_2|F|+O(1)$ fair bits. For fixed integer coefficient lists and all lengths and threshold bit sizes $O(L)$, expected bit time is $O(L)$ given linear-time decoding.

## Why it works

Reject bad headers and stop at the first forbidden padding bit. Reveal one most significant remaining bit per field each round. Compute minima and maxima of each linear form over current completion intervals. Reject if any minimum exceeds its threshold, accept and fill freely when all maxima pass.

CHECKED. For row a and field lengths $k_j$ set $B=\max_j |a_j|2^{k_j}$. After r rounds a straddling row forces the original complete value within $dB2^{-r}$ of threshold. Condition on every field except a maximizing field under the original product law. The probability is at most $2d2^{-r}+2^{-k_*}$. If any relevant field is unfinished then $2^{-k_*}\le R2^{-r}$, even if the maximizer is finished. Sum over rows and r. Failure costs bounded expected bits per trial including padding. The one successful trial reads q bits. Independent restarts multiply the expected failed-bit cost by at most $1/c$.

## Limits

A raw parity check may need the very last bit on every trial. First split residue classes and reparameterize by integer quotients. Uniformity requires one code per output and independent fresh bits. I did not check the full Presburger conversion.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use in the Wilson inequality. This reduces randomness for an exact finite proposal, without controlling its unknown partition function.
