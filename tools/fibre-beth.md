---
name: Beth bound for two-level extensional graphs
does: Decide when a diagram embeds in a well-founded extensional graph with a small upper carrier.
use_when: A witness is pinned up to isomorphism upstairs while downstairs cardinalities can grow.
kind: logic
field: Structural set theory
status: proved
checked: CHECKED by Codex by rebuilding the fibre induction and the disjoint rank construction
source: https://hexagonmath.org/2612.09504v1 Lemma 2.2 p. 8, Theorem 4.1 p. 10, Proposition 5.3 p. 13
found: 2026-12-29
---

## Statement

PROVED. Let M be a countable transitive model of ZFC with \(V=L\), W a set-forcing extension, \(\theta\) an infinite cardinal in W. Work in W with maps \(\rho_X:X^+\to X^-\) where \(X^-\in M\), and upper maps in M. Seek commuting injections into B equipped with relations \(R^\pm\), the upper graph in M well-founded and extensional there, edges mapping to edges, and \(b\mapsto(\rho_B b,\{c:cR^+b\})\) injective. These conditions give root well-foundedness and extensionality. Such a B with \(|B^-|\le\theta\) exists exactly when
\[
 |X^-|\le\theta,\qquad |X^+|<\beth_{\theta^+}.
\]
All sizes and beths are in W, starting at \(\beth_0=\aleph_0\).

## Why it works

For a fibre over b, the predecessor-set map injects it into the power set of the union of the predecessor fibres. The upper rank survives forcing. The bound is a strong limit of cofinality \(\theta^+\), so induction and a last union give strict inequality. Conversely inject the root into \(V_{\omega+\beta}\) by h for some \(\beta<\theta^+\). Map this hierarchy by rank into the ordinal \(\omega+\beta\), then append an ordinal copy of the upper set using a well-order in M. Add a fresh node per root point over its appended image with singleton predecessor h(x). The disjoint upper ranges prevent collisions even with existing singletons. Use membership and ordinal order on the old nodes.

## Limits

Injectivity concerns the pair. Equal predecessor sets in different fibres are harmless. External countability is irrelevant to W. In §5 the upper witness is chosen before forcing its size down, so its isomorphism type cannot adapt. I did not audit validation of the entire intuitionistic theory.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No use seen. A cardinality obstruction does not estimate the weight of a fibre in a cutoff measure.
