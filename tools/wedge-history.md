---
name: Short prediction histories from two conditional copies
does: Replace a bounded observation by a short transcript while controlling its correlation with a common conditioning variable.
use_when: A point and its neighbor share information but two points sampled through that neighbor share much less.
kind: concentration
field: Information theory and incidence geometry
status: proved
checked: Codex checked the entropy accounting and derived a deterministic uniform variant and a finite transfer test.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-planar-unit-distances-September-23-2026/paper.pdf (§3, prediction lemma and strict crosses) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-planar-unit-distances-September-23-2026/build/sections/02-prediction.tex#L78-L361
found: 2026-12-28
---

## Statement

PROVED. Let \((X,Q)\) have a finite joint law and \(X,Y\) be independent copies given \(Q\), with common marginal \(\mu\). Write \(D=I(X;Y)\) in nats. A random test \(T\) independent of these variables specifies a code \(c_T:X\to[M]\), vector \(f_T(c)\) of norm at most \(B\), and vector \(g_T(Q)\) of norm at most \(B'\) in the same Euclidean space. For integer \(K\ge1\) one can fix fewer than \(K\) earlier iid tests, forming their code transcript \(H(X)\), so that for a fresh test, with \(U_T=f_T(c_T(X))-\mathbb E_\mu[f_T(c_T(X))\mid H(X)]\),
\[
 \mathbb E_T|\mathbb E\langle U_T,g_T(Q)\rangle|\le4BB'(D/K)^{1/4}.
\]
There are at most \(M^{K-1}\) transcript values. The posterior is under the point marginal, with each test fixed.

## Why it works

Compare the two transcripts to independent marginal transcripts. Data processing and the entropy chain rule charge at most \(D\) in total conditional relative entropy. At a step costing \(d\) on average, Pinsker and Cauchy–Schwarz bound the mean conditional total variation by \(\sqrt{d/2}\). In the reference product the two residuals, each centered on its own prefix, have zero inner product in expectation. Their norms are at most \(2B\). Under the actual law
\[
 \mathbb E\|\mathbb E[U_T\mid Q]\|^2
 =\mathbb E\langle U_T(X),U_T(Y)\rangle\le8 B^2\sqrt{d/2}.
\]
Average the step and take a square root. Freshness permits fixing a prefix.

CHECKED extension. For **all** functions \(0\le f\le1\) at once, use binary codes. At each stage pick the event maximizing \(\|\mathbb E[f(X)-\mathbb E(f\mid H)\mid Q]\|_2\) for the current transcript map. A maximum occurs at an indicator by convexity on a finite cube. This fixes a deterministic list, with no sample-dependent choice. The same chain rule applies. For the cheapest step \(d\le D/K\), the scalar residuals have modulus at most one, giving a uniform norm bound \((2D/K)^{1/4}\) at its strict prefix.

## Limits

Conditional independence is given the center, never inferred from two prefixes. A transcript can retain an entire slow mode. Bounded tests miss concentrated high-density tails. No independent verification of the subsequent height estimates.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open. Use a reversible slab kernel for the common center. The uniform version gives a finite-history term plus an explicit kernel tail in the [transfer calculation](../work/transfer.md). Reject the bounded-test shortcut on the noisy identity example there. Neither of the needed Wilson bounds has been supplied.
- Erdős unit distances (2026-12-28) — PROVED use in §3. Hash two labels separately into \(L\) bins and test equality of exactly one via indicators of each match minus twice the double match. The feature norms are \(\sqrt3,\sqrt6\). Comparing true and hashed versions twice costs at most \(4/L\) in addition to \(18(D/K)^{1/4}\).
