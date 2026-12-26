---
name: One-sided blindness of finite persistence bars
does: Separate a guaranteed finite-bar response to a peak from total invisibility of a deepened minimum.
use_when: A time-series detector drops the essential connected component before summarizing sublevel persistence.
kind: counterexample
field: Topological data analysis
status: proved
checked: CHECKED by hand here, path cut, global minimum perturbation and an endpoint failure.
source: https://arxiv.org/pdf/2612.39945 §2.2.1, pp. 5–6 and Figure 2
found: 2026-12-26
---

## Statement

**PROVED.** Fix a finite real sequence of pairwise distinct values \(z_i\) on a path. Filter vertices at their values and edges at the larger endpoint value. Discard the essential bar in degree zero. An interior strict local maximum at \(i\) causes a finite death at \(z_i\) of persistence at least
\(z_i-\max(z_{i-1},z_{i+1})\).
Lowering the unique global minimum by any amount leaves the entire finite diagram unchanged. Negating the input reverses the roles.

## Why it works

**CHECKED.** Just before the maximum enters, its neighbors are in different components because the path has no bypass. Their birth times are at most the neighboring values, so the younger component obeys the stated bound. Lowering the oldest birth changes no edge time or merger order. Only its infinite bar moves. An endpoint maximum has just one neighbor and need not kill any older component.

## Limits

**ARGUED.** Compare diagrams in fixed units. Re-estimating the variance after the perturbation rescales every bar. The paper does not include the sign-reversed block in its detector. I did not rerun the classifier or its significance tests.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, diagnostic only.** If persistence is used to flag exceptional plaquette histories, inject a deeper minimum at fixed normalization. A single-sign finite-bar alarm will miss it. This has no bearing on a proof of a gap.
