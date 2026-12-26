---
name: Entropy allocation after choosing an address
does: Bounds the total conditional bias in disjoint selected blocks by the selection cost plus the description length of their locations.
use_when: An exceptional sample chooses its own witnesses and treating their blocks as fresh would be invalid.
kind: concentration
field: Probability and random geometry
status: proved
checked: CHECKED here by both chain-rule orders and the cost of choosing a favorable bit.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Metric-measure-limits-of-subcritical-FK-and-spanning-tree-planar-maps-September-24-2026/main.pdf — Part I, §10, Arm estimates and multiscale address entropy, entropy allocation lemma and rank credit proposition
found: 2026-12-22
---

## Statement

**PROVED** (Part I, natural logarithms). Start with a product word law $P$ and selected law $Q\le e^\kappa P$. Under $Q$ a countable code $C$ may depend on the word and extra randomness. Let $\sum_c e^{-\ell(c)}\le1$. Given the code, fix finitely many disjoint deterministic intervals in chronological order, with blocks $W_i$ and entire raw past $\mathcal F_{i-}$ before each. Let $P_{i,c}$ denote the fresh reference law for those coordinates. Then
$$\mathbb E_Q\sum_i D\big(Q(W_i\mid C,\mathcal F_{i-})\ \|\ P_{i,C}\big)
\le\kappa+\mathbb E_Q\ell(C).$$
An independent grid shift sampled after selection of the word can be included by conditioning and averaging, with the code inequality for each such shift.

## Why it works

**CHECKED.** Complete $\pi_c=e^{-\ell(c)}$ with a dummy symbol. Relative to $\pi\otimes P$ the joint entropy is $D(Q_W\|P)+\mathbb E\ell(C)-H(C\mid W)$. In the opposite order first pay for the code distribution, then expose word gaps and slots in chronological order. Dropping all non-slot terms leaves the stated sum. For $m$ slots the expected total variation at a uniformly sampled slot is at most $\sqrt{(\kappa+\mathbb E\ell(C))/(2m)}$ by Pinsker and Jensen. The same derivation works for dependent $P$ if the comparison is to its **past-conditional** blocks for each fixed code, without conditioning the reference word on having selected that code.

**PROVED** the FK application budgets locations against rank costs. For $v$ occupied boxes in $c$ connected components, summed color ranks $e\ge v-c$ give $v-\beta e\le\beta c-(\beta-1)v$. A component of summed rank at least its size earns a strict saving when $\beta>1$. A displaced grid can be averaged freely only before conditioning on a favorable shift. The arm estimates supplying this margin are not checked here.

## Limits

Repeatedly charging overlapping slots double counts information. **CHECKED** choose the first bit if it is one, the second otherwise, in a fair two-bit word. Observing the first index forces success and costs $\log2$ conditionally even with $Q=P$. The index charge is essential. Short expected length must be established under the selected law.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** For a rare pair of endpoint fields with large transfer-kernel minor, encode a sequence of separated blocking regions under the conditioned measure. The budget is $\log(1/P(E))+\mathbb E\ell(C)$. Divide by the number of genuinely disjoint trials. Stop if this is not small per trial or if even fresh past-conditional Wilson blocks have no nonabelian improvement. This controls selection bias only.
- **ARGUED · Critical percolation on dependent media (2026-12-22), untested.** A random bottleneck may select where an arm event is observed. Check the cost of describing its location against the arm exponent.
