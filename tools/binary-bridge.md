---
name: Binary returns for bounded excess
does: Test the exponential rate of additive covariance excess by returning to one event after alternating conditional draws.
use_when: Uniform maximal correlation is too expensive on rare fibers.
kind: decay-and-gaps
field: Probability
status: proved
checked: Scan author derived both bounds and checked the Gaussian sign test by hand
source: [2026-12-19 L85–108](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L85-L108)
found: 2026-12-19
---

## Statement

For a pair $(X,Y)$ admitting conditional draws, let $e=\sup_{|f|,|g|\le1}(|\operatorname{Cov}(f(X),g(Y))|-c\sigma_f\sigma_g)_+$, $0<c<1$. Start at stationarity and draw $Y|X,X'|Y$ for $m$ rounds. Put $H_m=4\sup_B\operatorname{Cov}(1_B(X_0),1_B(X_m))$. Then $\sqrt{H_m}\le c^m+\sqrt e/(1-c)$ and $e\le\eta+\sqrt{H_m}/(c+\eta)^m$ for $0<\eta<1-c$. Thus on a fixed subsequence with iterated upper limits $L$ of endpoint averages, $L(e)=0$ iff $\limsup_m L(H_m)^{1/(2m)}\le c$.

## Why it works

Successive conditional standard deviations satisfy $y'^2\le cyy'+e$. Iterate on sign tests. Conversely express any bounded real test as a mixture of signs. For conditional expectation $A$, spectral Jensen bounds the $m$th moment of $A^*A$ below by the $m$th power of its normalized first moment.

## Limits

Choose events within each fiber before averaging. A single fast event gives no upper bound on the supremum.

## Tried on

- Yang–Mills mass gap (2026-12-19): Worked on a scalar Gaussian chain. With $q=e^{-Md}$, bridge correlation $s=q/(1+q^2)$ gives sign return $2\arcsin(s^{2m})/\pi$. Slow signs veto the target in [three slabs](three-slab-excess.md). Open for Wilson slices.
