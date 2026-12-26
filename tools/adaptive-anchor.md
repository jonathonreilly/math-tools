---
name: An idempotent anchor for adaptive convex returns
does: Choose approximate fixed-point images at history-dependent tolerances whose convex average returns to one fixed point of reference.
use_when: Future tolerances depend on earlier samples and convex weights must be assigned only after sampling.
kind: local-to-global
field: Nonlinear functional analysis
status: proved
checked: Codex checked composition in pointwise weak closure and the cyclic stopping argument by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Fixed-Points-of-Nonexpansive-Maps-in-Reflexive-Banach-Spaces-September-24-2026/paper.pdf §3, anchor proposition and adaptive selection lemma
found: 2026-12-22
---

## Statement

**PROVED.** Let \(K\) be a nonempty weakly compact convex subset of a real Banach space, weakly metrizable, of diameter one, and \(T:K\to K\) nonexpansive. Define \(R_n(a)\) as the unique solution \(u=a/n+(1-1/n)Tu\), \(n\ge1\). Generate \(\mathcal G\) from these maps and the identity by finite compositions and pointwise convex combinations. Put \(\mathcal H_m=\{R_n\circ G:n\ge m,G\in\mathcal G\}\).

There is \(x\in K\) such that for every \(\tau>0\) one can choose \(G_i\in\mathcal H_{m_i}\) successively, with each finite integer \(m_i\ge1\) prescribed before that choice using all earlier data, stopping after finitely many choices with
\[
 \left\|\sum_{i=1}^M\beta_iG_i(x)-x\right\|<\tau,\qquad
 \beta_i\ge0,\quad\sum\beta_i=1.
\]
Each image has defect \(\|TG_i(x)-G_i(x)\|\le1/m_i\). Every fixed \(G\in\mathcal G\) moves any \(a\) by at most \(c_G\|Ta-a\|\), where generator costs are \(0,n-1\), averaged under convex combination and added under composition.

## Why it works

**CHECKED** by hand. The resolvent equation is contractive in the unknown and gives the bounds directly. Close \(\operatorname{conv}\mathcal H_m\) in the pointwise weak topology. On any finite tuple, separation converts weak approximation to simultaneous norm approximation of the output tuple by one map. To compose \(h,k\) in the closure, approximate \(k\) on the original arguments and \(h\) on their actual \(k\)-images. Nonexpansiveness controls the error. Precomposition distributes over the outer convex sum. This avoids assuming nonlinear maps are weakly continuous.

The nested intersection is a compact semigroup with continuous right translations. A minimal compact subsemigroup \(C\) has \(Cc=C\) for \(c\in C\), then the nonempty compact subsemigroup \(\{a\in C:ac=c\}\) equals \(C\), giving an idempotent \(P\). Set \(x=P(a)\). Every functional reaches at least its value at \(x\) somewhere in each weak closure of \(\mathcal H_m(x)\), hence in their intersection by compactness. Separation puts \(x\) in its norm-closed convex hull.

Approximate \(x\) to \(\tau/2\) by finitely many targets there. Cycle through them, approaching the current target to weak metric error \(<1/i\) inside the newly prescribed tail. An infinite run would place all targets in the norm-closed convex hull of the samples by weak closedness, contradicting failure of every finite prefix.

## Limits

No bound on the stopping time or individual weights. Nonlinearity prevents inferring a small defect for the average. The paper supplies weak metrizability via a separable reflexive reduction. I did not audit all foundational compactness results.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), no gap implication.** A convex return might synchronize error budgets in an iteration of effective actions. Test whether a single weakly compact domain and nonexpansive map exist at all cutoffs. Identity dynamics pass the lemma exactly.
- **ARGUED — fixed points under weaker compactness (2026-12-22), limited.** The anchor survives for a weakly compact metrizable set in a nonreflexive ambient space. The last compactness step in [tree switching](tree-switch.md) can fail there.
