---
name: Adaptive width cutoffs along first arrivals
does: Bounds discarded path mass by paying for predecessor choices per end instead of all starting points.
use_when: Repeated visits are unrestricted but first discoveries have bounded branching at a chosen width threshold.
kind: multiscale
field: Extremal length and complex dynamics
status: proved
checked: CHECKED by the reader for the backward count, threshold recursion and constants.
source: https://github.com/elliotglazer/mlc-audit/blob/242eef79a65955d26c7975f92cfb57486daa4030/manuscript/geometry.pdf Volume II chapter II.21 PDF p. 117 (printed p. 115), overlap calculation pp. 119–120
found: 2026-12-26
---

## Statement

PROVED (counting part). Fix integers $d,m\ge1$, $b_1=1400dm$, $b_{s+1}=b_s(1+2db_s)$, $M_s=b_s/b_1$. Classify paths by first rejection at stage $1\le s\le m$ counting distinct disks, including the start. Assume that per base end, candidate disks for this rejection can be recovered by a strictly decreasing subsequence of indices $j<s$ with at most $2b_j$ incoming choices and $d$ lift choices at each included index, and a unique start once specified. Suppose the rejected mass per candidate at end $a$ is bounded by $\kappa d\,u_{s,a}$, with $1\le\kappa\le7/6$, $u_{s,a}\ge0$, $\sum_a u_{s,a}\le51p+W+6pw/b_s$, $p,w,W\ge0$. Then total rejection costs at most
\[
pw/200+2d(64p+W)\sum_{s=1}^m M_s .
\]

## Why it works

CHECKED. Trace back the first arrival to the last new disk, then to its predecessor at that arrival. Previously visited disks can recur in the full walk but discovery times in the backward code strictly decrease. Summing over optional indices gives $\prod_{j<s}(1+2db_j)=M_s$. Now $6\kappa dM_s/b_s\le7d/b_1=1/(200m)$. In the source the selected classes have width at least $w/b_j$ against a total at that end at most $\kappa w$. Counting separately for every start would insert a spurious factor of the period.

## Limits

The recurrence grows very rapidly. A large additive cost remains. The estimate requires a local degree and control of paths surviving to $m$ distinct visits by separate arguments. The audit's covering geometry and the full primitive amplification theorem were not independently checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested. For a multiscale loop expansion first test whether first discoveries determine the charged contribution after summing returns. If returns need a cost per traversal or if $m$ grows with cutoff, this estimate alone is ineffective.
