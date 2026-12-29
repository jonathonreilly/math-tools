---
name: Forcing Separation by reflecting the failure of every candidate trace
does: Derives existential Separation from one-way reflection by including the entire candidate power set among the parameters.
use_when: Reflection permits bounded quantification outside unbounded quantifiers and one needs a trace of an unbounded search.
kind: logic
field: Foundations of set theory
status: proved
checked: Codex verified transitivity, placement of the bounded quantifiers and the first missing initial segment argument.
source: https://hexagonmath.org/pdf/2612.07568v1 §§8.1 and 9.1, Lemmas 9.1–9.2 and Proposition 9.3, pp. 32–33 and 36–38
found: 2026-12-28
---

## Statement

PROVED. In the paper's background of Mac Lane set theory with ranks and local reflection, one-way reflection of true Lévy \(\Pi_2\) formulas with parameters to a transitive set containing the parameters gives \(\Delta_0\)-Collection and Separation for each \(\exists u\,\phi_0(x,u,p)\) with bounded \(\phi_0\).

CHECKED minimal version of the Separation step. Assume Power Set, bounded Separation, bounded absoluteness for transitive sets, and reflection just for the following sentence whenever true, with \(a,b=\mathcal P(a),p\) all included as elements of the reflecting set:
\[
 \forall z\in b\ \exists x\in a\
 [(x\in z\land\forall v\,\neg\phi_0(x,v,p))\lor
 (x\notin z\land\exists u\,\phi_0(x,u,p))].
\]
Then the desired existential predicate cuts out a subset of \(a\) in the ambient universe.

## Why it works

CHECKED. If the subset were missing, every candidate would make a mistake, exactly the displayed sentence. Reflect it to \(t\). Outside \(t\), form
\(z_*=\{x\in a:\exists u\in t\,\phi_0(x,u,p)\}\)
by bounded Separation. Now \(z_*\in b\subseteq t\). The semantics inside \(t\) give exactly this answer at every \(x\in a\). Thus the reflected sentence fails on this one candidate. The inclusion of **the power set itself** prevents escape.

PROVED. For Collection, reflect \(\forall x\exists y\,(x\notin a\lor\phi_0(x,y,p))\). Transitivity includes all inputs, so the reflecting set bounds the witnesses. This part requires only the strict prenex scheme.

PROVED use with a single predicate. In the source background with bounded Collection, for a given set well-order separate the points whose strict predecessor orders have ordinal types. An ordinal and an isomorphism are one existential certificate. At the first missed point collect certificates for all earlier points and recover the map sending each to its unique type. Restricting isomorphisms shows its range is downward closed and the map is an order isomorphism, contradicting the omission. Apply the same construction on the full domain. Thus this one Separation instance per order suffices to realize order types.

## Limits

The bounded quantifiers over candidates and errors precede the unbounded tests. Strict prenex reflection of a universal block followed by an existential block and then a bounded matrix does not directly include them. The paper constructs cuts distinguishing these schemes. I checked the contradiction and the order-type application, not the whole relative consistency proof.

## Tried on

- **Yang–Mills, 2026-12-28. ARGUED · no direct use.** A finite family of tests would have to contain the trace defined by the very restriction being used. The power-set inclusion has no automatic counterpart for bounded-degree Wilson observables.
