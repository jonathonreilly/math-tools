---
name: Bounding a rare profile by several exposure orders
does: Combine overlapping generation orders with uniform conditional costs to beat a product of local weight gains.
use_when: Each order covers too few interactions and counting the same shared pair repeatedly loses the desired exponent.
kind: bound
field: Probabilistic combinatorics
status: proved
checked: Author of this entry checked the incidence coefficients, separation counts and large-defect propagation by hand and generated six orders by script.
source: §2 bit classes https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/complex.tex#L29-L140 | §5.3 conditional costs https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/orbits.tex#L264-L284 | §7.1–2 exposure and slack https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/tail.tex#L37-L138 | §7.3 propagation https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/tail.tex#L346-L434
found: 2026-12-22
---

## Statement

**PROVED** for three bits on the [22 faces](half-rank-parity.md). **CHECKED** general form. Let each pair of points occurring in a finite system of distinct triples belong to exactly two faces. Label faces by \(k\ge1\) bits. For each bit and each value suppose the corresponding nonempty class has an ordering starting at one face and adjoining faces along an earlier pair with a fresh third point. Give points independent labels. Let \(A\) require one specified event per face. Suppose for \(q\to\infty\) each root event costs probability \(O(q^{-C_j})\), and a subsequent event on \(j\) given the full past costs at most \(O(q^{-C_j+B_e})\) when added on pair \(e\), uniformly for compatible histories. Let \(B_e\ge0\) and \(a_e\) be the fraction of differing bits on the two faces of \(e\). For a fixed system and nonnegative factors \(F_j=O(q^{g_j})\) pointwise on \(A\),
\[
 \mathbb E[1_A\prod_j F_j]=O(q^{\sum_jg_j-\mathcal C}),\qquad
 \mathcal C=\tfrac12\left(\sum_j C_j-\sum_e(1-a_e)B_e\right).
\]

## Why it works

**CHECKED.** Condition successively within one order. At worst subtract the cost \(B_e\) of every internal pair once. The full event is contained in each of the \(2k\) class events, so use the geometric mean of their bounds. Each face appears \(k\) times, each internal pair \(k(1-a_e)\) times. Class independence is unnecessary. Six orders give separations of one, two and three bits on 28, 4 and 1 pairs respectively.

**PROVED.** For independent uniform Lagrangians in symplectic dimension \(2D\), set \(h_e\) to the intersection dimension for pair \(e\), \(c_j\) to the common dimension on \(j\), and \(b(h)=h(h+1)/2\). Then \(B_e=b(h_e)\), \(C_j=(D+1)c_j+\sum_{e\subset j} b(h_e-c_j)\). Pair transitivity gives the uniform conditional cost. With \(a_e\ge1/3\), the savings include \(\frac12\sum_e(a_e-1/3)b(h_e)\) beyond the cost at \(1/3\).

**CHECKED.** If a nonpositive saving forces this excess to be \(O(M)\) and pair dimensions on any one face to differ by at most \(K\sqrt M\), \(M=\max h_e\), then \(M\) is bounded on a fixed connected face graph with one \(a_e>1/3\). A path of length at most the diameter carries \(M-O(\sqrt M)\) to that pair, making the excess quadratic for large \(M\).

## Limits

**ARGUED.** Uniformity over the full exposed past is essential. Separate work must supply the local gains, the two propagation hypotheses and a count for the bounded equality cases. The paper uses a quadratic estimate with coefficient \(1/342\), which I have not audited throughout. Constants depending on the number of faces or diameter can ruin a scaling limit.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — Open. Use several fixed-size block orders to bound a bad set under the paired Wilson law. First condition on every previously exposed link, including shared seams. Reject if even one necessary completion cost loses the proposed exponent or if the separation only appears across a path of length growing with the cutoff. The counting inequality alone is group blind.
