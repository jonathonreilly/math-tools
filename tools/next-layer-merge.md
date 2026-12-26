---
name: One-layer lookahead for Poisson mergers
does: Bound a first connection that stays small at the next scale using a truncated second moment.
use_when: A first-moment tail has a borderline inverse-size singularity and a fresh layer is available.
kind: multiscale
field: Long-range percolation
status: proved
checked: Codex rederived the cut bound, insertion direction and moment integral
source: https://hexagonmath.org/2612.08042v1 §§2.2–2.5, Mass joined by one layer through Removing the terminal block
found: 2026-12-26
---

## Statement

**PROVED** (local form of §2). Fix finite \(P\subset P'\), \(V=|P|\). On top of any independent background graph, possibly with paths outside both sets, open independent Poisson clocks on every unordered pair in \(P\) at rate \(\lambda>0\) for unit time and then in \(P'\) at rate \(\lambda'>0\) for unit time. Sample \(x,y\) independently of the graph and clocks, each uniform in \(P\), with arbitrary dependence between them. Put \(t=\lambda^{-1/2}\), \(e=t/V\). Suppose \(t'\le A t,\ \lambda'\ge\lambda/B\) for positive \(A,B\). The probability that the sites start disconnected, join during the first layer, and the joined component contains fewer than \(t\) sites of \(P\) after that layer and fewer than \(t'\) of \(P'\) after both is at most \((A+2CB)e\) for a universal \(C\).

## Why it works

**CHECKED** Collect disjoint connected pieces of size at least \(q\) in \(P\) at time \(s\) of the first layer. For total mass \(W>0\), if mass outside the largest joined piece after sprinkling exceeds \(u\le W/2\), a union of components has smaller cut side at least \(u/2\) (accumulate small pieces if necessary). The union bound is \(2^{W/q}\exp(-\lambda'uW/4)\). Integrate starting at \(8/(\lambda'q)\), bounding the portion beyond \(W/2\) by monotonicity. This gives mean missed mass at most \(C/(\lambda'q)\), also when \(W\le16/(\lambda'q)\).

For either root let \(K\) be its current mass in \(P\), \(K'\) its final mass in \(P'\). Uniform sampling gives
\[
 \Pr(K\ge q,K'<t')\le (t'+C/(\lambda'q))/V.
\]
Insert the unique joining clock. Deleting it leaves pre-join masses unchanged and only decreases final masses. Bound its intensity by \(\lambda\) times the product of the two pre-join masses truncated at \(t\), with both final restrictions. Half the sum of squares suffices. For each marginal integrate \(2q(t'+C/(\lambda'q))/V\) from 0 to \(t\) and multiply by \(\lambda\). This gives exactly the stated cost.

## Limits

**PROVED** The paper also tracks previously large pieces through a tree of blocks. One still needs summability of the scale costs and control of the terminal block. **CITED** Subcritical susceptibility and uniqueness enter the infinite-lattice conclusion. I did not verify the separate internal-cluster estimates.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). A positive connectivity expansion with a reserved all-pairs layer could price the first winding connection. Reject if recoupling gives signed weights or if the next layer cannot be reserved uniformly. No such Wilson representation established. Open.
- **ARGUED** Critical long-range percolation at the logarithmic-square endpoint. The direct sum costs \(\sum 1/j\) there, so this bound alone fails.
