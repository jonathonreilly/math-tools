---
name: Localization cost charged to pivotal labels
does: Bound the kinetic cost of observing a partition by the probability of exceptional label configurations.
use_when: Measuring every microscopic label costs volume, while a phase boundary can pay only in proportion to its occurrence.
kind: comparison
field: Quantum statistical mechanics
status: proved
checked: CHECKED by Codex by hand for grouped Fisher information and a discrete transfer-kernel variant.
source: https://doi.org/10.5281/zenodo.25657239 §4, pp. 13–15, Lemma 4.1 and Prop. 4.2, especially (4.1)
found: 2026-12-26
---

## Statement

PROVED mechanism, CHECKED finite abstraction. Given \(x\in\mathbb R^d\), draw finitely many independent finite labels \(g_b\) with strictly positive smooth probabilities \(p_{bi}(m_b(x))\), \(|p_{bi}'|\le B_b p_{bi}\). Smooth \(m_b\) have at most r nonzero derivatives per coordinate. Observe only a fixed finite-valued function \(Y(g)\). For each b let \(V_b\) be an event such that, with all other labels fixed, all choices of \(g_b\) outside \(V_b\) give the same Y. Put \(\chi_y=\sqrt{\Pr_x(Y=y)}\). Then
\[
 \sum_y|\nabla\chi_y|^2\le
 \tfrac r2\sum_b B_b^2|\nabla m_b|^2\Pr_x(V_b).
\]
For \(K\int|\nabla f|^2\) the extra summed kinetic energy of the states \(\chi_y f\) is exactly K times the integral of the left side against \(|f|^2\), assuming the products lie in the form domain.

## Why it works

CHECKED. Freeze the other labels and group the probabilities into masses q by output y. Then \(|q'|\le B_b\min(q,1-q)\) by differentiating the complementary group too. All groups except possibly one are contained in \(V_b\), so \(\sum_y(q')^2/q\le2 B_b^2\Pr(V_b\mid g_{-b})\) with zero groups omitted. Convexity of \(u^2/v\) survives averaging. The square root contributes 1/4 and coordinatewise Cauchy costs r. Cross terms cancel since the squares sum to one.

PROVED application. The gas paper measures only the partition after suppressing small walls. If one label changes it, a visible wall must be nearby in at least one realization. This makes the cost proportional to wall density even when exponentially rare.

## Limits

The map Y must be fixed as x varies. Choosing it from the same sample with unaccounted explicit x-dependence breaks differentiation. The paper chooses its wall threshold from the law. I did not check the complete wall topology, entropy gluing or phase-transition theorem. The existing gentle-cell estimate controls local operator measurements directly and noisy-conditioning conditions on one event. Neither asks which microscopic labels the observed partition forgets.

## Tried on

- Yang–Mills mass gap (2026-12-26). CHECKED discrete variant, open for the Wilson estimate. For a symmetric nonnegative kernel measure \(J(dx,dx')\) define \(\mathcal E(f)=\frac12\int(f-f')^2dJ\) for real f. Then
\[
 \sum_y\mathcal E(\chi_y f)-\mathcal E(f)=\int ff'(1-\sum_y\chi_y\chi_y')\,dJ .
\]
For any coupling of the two output laws the parentheses are at most the mismatch probability since \(\sqrt{pq}\ge\min(p,q)\). Couple endpoint labels, replace them one by one, and bound mismatch by the sum over b of probabilities of a changed label **and** \(V_b\) at either adjacent hybrid. This uses no local-hop hypothesis. Test on a gauge-invariant output of a vacuum-transformed transfer step. Kill this route if hybrid walls are common despite rare endpoint walls, or the localization price for unit states is not small compared with the available physical-time budget. A separate lower bound inside each region and control of transitions between them are essential.
