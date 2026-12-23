---
name: Surviving ancestors in a noisy voter chain
does: Bound chi-square mixing by an exponential moment of the number of distinct surviving inputs.
use_when: A change of variables turns a conserved local update into independent copies and refreshes.
kind: decay-and-gaps
field: Quantum circuits and Markov chains
status: proved
checked: Codex checked the injection count, marginal bound and a separate trace variant by hand
source: https://arxiv.org/abs/2612.34759 pp. 5–9, Appendix C.3–6, pp. 27–28 for the last step, especially (C101)–(C114)
found: 2026-12-22
---

## Statement

PROVED (chain part, restated). Fix even \(n\ge2\), \(q\ge2\) integral, end bits \(y_0=0,y_n=b\) fixed, and let \(a_i=y_{i-1}\oplus y_i\). Give the free bits law \(\pi(y)\propto(q+1)^{n-|a|}(q-1)^{|a|}\). Update all odd sites, then all even sites, alternating for \(L+1\) half-layers, \(L\ge0\). Independently at each updated site copy left or right with probability \(r/2\) each, else toss a fair bit, \(r=2q/(q^2+1)\). For the resulting kernel \(K\),
\[
\max_y\chi^2(K(y,\cdot)\Vert\pi)\le (1+c r^L)^{n/2}-1,\qquad c=((q+1)/(q-1))^2 .
\]
Here \(\chi^2(p\Vert s)=\sum p_i^2/s_i-1\). The layer count includes one final parity class which has waited one step.

## Why it works

Each update is a conditional resampling under \(\pi\) (equal neighbours give match probability \((1+r)/2\)). Expose the graph of choices, leaving tosses hidden. Compare both initial laws through the **same** graph. Joint convexity then data processing through its surviving input set \(A\) give cost \(1/\pi_A(y_A)-1\). Flipping a free bit changes at most two differences. Summing the resulting ratio bound \(c^d\) over Hamming distances gives cost at most \((1+c)^{|A|}-1\).

CHECKED. Only initial even sites can survive. To survive \(L\) transitions, \(k\) distinct roots must each have a descendant in the next active class, with distinct children since each child has one parent. At most \(2^k\) injections cost \((r/2)^k\) each. Iterate the union bound using layer independence and expand \((1+c)^{|A|}\) by subsets. This avoids assuming independent survival. Equivalently follow paths to the last two output classes, which require at least \(L\) copy edges.

CHECKED extension. Average the first cost over \(y\sim\pi\). It becomes \(|\operatorname{supp}\pi_A|-1\), hence the same bound with \(c=1\) for the mean. That mean is \(\operatorname{Tr}(K^*K)-1\) in stationary \(L^2\), by summing the squared kernel in an orthonormal point basis.

## Limits

Do not fix a graph and assume it preserves stationarity. This uses stationarity only after averaging. Exact continuous copies can have infinite cost. The quantum channel reduction and the paper's worst-case design optimization were not independently verified.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), open. Apply the averaged form to a ground-state normalized half-slab transfer. Require a finite or smoothing cost per surviving input and few surviving inputs on the physical slab. Kill the literal copy model on a continuous link by its infinite support, and reject any proposed decay mechanism that ignores the abelian comparison. The averaged divergence gives the exact excited trace at twice the time for a self-adjoint Markov kernel. The Wilson test accompanying the ledger identifies the missing comparison.
