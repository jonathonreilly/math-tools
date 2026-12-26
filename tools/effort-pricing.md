---
name: Effort-controlled sparse pricing
does: Adapt a temporary pricing graph by label counts while reserving stopping decisions for full pricing.
use_when: The number of labels needed for a reduced-cost search fluctuates with the current dual point.
kind: computation-to-proof
field: Integer optimization
status: tested-only
checked: CHECKED by hand here, the stopping safeguard and validity of the position-window cut, no timing tests.
source: https://arxiv.org/pdf/2612.39929 §§4.2–4.3, Algorithm 2 in §5, §§6–7, pp. 9–12
found: 2026-12-26
---

## Statement

**ARGUED, tested heuristic.** Use column generation on a finite layered network with a valid full pricing oracle, a restricted master and a current cutoff \(U\). For a minimization pass let \(c_*<U\) denote the best reduced cost on the latest search scale. Suppose backward bounds permit deleting arcs whose best possible completion exceeds a chosen threshold. Run a full pricing pass with label count \(L>0\). Temporarily filter at
\[
 \tau_k=c_*+\theta\max(0,1-k/K)(U-c_*),\quad 0<\theta<1,\quad K\in\mathbb N_{>0},
\]
where \(k\) counts productive passes this round. Add improving columns from this subgraph. Compare sparse label counts to a preset band \([\ell L,hL]\), \(0<\ell<h\). Refilter if both first and latest sparse counts exceed the band. Tighten \(\theta\) after an expensive first pass, loosen after a cheap one. When a sparse pass suggests stopping, restore the graph and reprice at the current dual. Accept the gap criterion only on a full pass.

## Why it works

**CHECKED.** Sparse columns remain feasible candidates. A sparse minimum bounds the full minimum from above, the wrong direction to certify the absence of negative columns. Thus only temporary deletion is safe here. For elementary routes a second safe filter is available.

**PROVED, §7.** In a depot-to-depot route ordering \(n\) customers exactly once, let \(C\ne\varnothing\) be a subset of the customers and \(P\) any circular interval of \(n+1-|C|\) customer positions. Flow into the rectangle \(C\times P\) from outside is at least one. Only \(|C|-1\) positions lie outside \(P\), and the depot starts outside. Linearity extends this cut to mixtures.

## Limits

**ARGUED.** The threshold schedule is tunable. The gap test needs a sound full-network bound with the actual dual and all valid restrictions. For elementary search, dominance based solely on reduced cost can discard the best true cost when cuts distinguish prefixes. No complexity improvement is proved. I did not reproduce the benchmarks.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, untested search aid.** In a finite witness search for a violated inequality, prioritize partial configurations by observed work. Plant an improving column outside the retained set. A false certificate would rule out the implementation. Even a successful search still needs kernel verification and a cutoff-uniform argument.
