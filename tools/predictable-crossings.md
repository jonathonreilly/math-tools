---
name: Protected blocks of predictable crossing levels
does: Bounds an adaptive path event by retaining many simultaneous small windows after bounded conflict deletions.
use_when: Later probes depend on earlier thresholds and only a random subset of constraints survives.
kind: multiscale
field: Spin glass dynamics
status: proved
checked: Codex checked the suffix invariant, Gram bound and reverse conditioning by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Stretched-exponential-barriers-for-typical-SK-initial-states-September-24-2026/paper.pdf §8, backwards searches and predictable thresholds, with §7
found: 2026-12-22
---

## Statement

**PROVED** in the overlap argument. **CHECKED** abstract version. Let $p$ be divisible by $B\ge1$. Given initial data $\mathcal F_0$ including a path indexed by $0,\ldots,m$, successively draw $r_i$ uniformly on a predictable interval of length $\rho>0$ given $\mathcal F_{i-1}$, adding it to the filtration. Each array $a_i(k)$ must be $\mathcal F_{i-1}$-measurable even on aborted runs. On an event $E$ outside an exception of probability at most $\xi$, suppose one appends levels $1,\ldots,p$ in order, deleting only before a new block of $B$ begins and then only a suffix of at most $H<B$ old levels. At some common index $k$, every final survivor satisfies $|a_i(k)-r_i|\le w$. For $2w<\rho$, $s=p/B$,
\[
 \Pr(E)\le\xi+(m+1){p\choose s}(2w/\rho)^s.
\]

## Why it works

**CHECKED.** The preceding complete block absorbs each deletion, protecting its first member and everything older. Fix a deterministic $k$ and a deterministic $s$-subset. Integrate its latest threshold first. Each removal costs at most $2w/\rho$, even if future centers use the past. Sum only after elimination. Conditioning on the successful search would bias the draws.

**PROVED** in SK. Search backward from a previous crossing using a new reference near that point. Triple-overlap estimates prevent compatible earlier overlaps from escaping narrow windows, since the first exit would hit a forbidden annulus. Separated thresholds force conflicts into a suffix. For unit references of pairwise absolute product at most $a<b^2$, the number $d$ with absolute product above $b$ against a new unit vector satisfies $d^2b^2<d+ad(d-1)$ if positive, by signing and summing. Within a block the last reference is compatible, excluding any suffix. With $w=6p\rho^{20}$ and $p$ of order $1/\rho$, the per-window cost is $O(\rho^{18})$.

## Limits

I did not rederive the three-replica pressure loss or all bank probabilities. The protected count alone does nothing unless the path forces simultaneous windows. Permitting $a_i(k)=r_i$ voids the bound.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · no direct use.** A barrier to Glauber updates supplies the wrong operator and direction. A proposed winding-event application would need a gauge-invariant locking estimate across shells. A smooth low-cost passage without simultaneous crossings kills it.
- **ARGUED · Low-temperature spin glass dynamics (2026-12-22) · open.** Seek sharper barrier exponents by widening the range where triples lock and reducing accumulated window drift.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Transported the weight through each subtraction and normalized the sum on the first actual turns. Outcome: PROVED (213)–(221). The whole first pass is small on long fresh continuations assigned to the histories. It does not pay for a sum over all unassigned continuations or for the averaging part. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
