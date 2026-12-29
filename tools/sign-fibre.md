---
name: Unique equivariant descent from opposite actions at a single degree
does: A one-degree overlap with opposite involutions removes ambiguity in a stable extension problem.
use_when: A restriction along a map of spectra has a known fibre and a truncated target.
kind: local-to-global
field: Equivariant stable homotopy
status: proved
checked: Codex checked the fibre exact sequence and the one-degree overlap via Postnikov truncation
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/freed-hopkins-fht.html §7, Proposition ES 7.2 and its use with ES 7.3
found: 2026-12-28
---

## Statement

PROVED. Work in the Borel homotopy category of spectra with involution (weak equivalences detected on underlying spectra). Let $m\ge0$, $\varphi:A\to B$ equivariant, $F=\operatorname{fib}\varphi$ and $Q\to F$ an equivariant underlying equivalence. Suppose $\pi_j F=0$ below $m$ and the involution on $\pi_m F$ is trivial. Suppose $\pi_jY=0$ above $m+1$ and $\pi_{m+1}Y$ is torsion free with involution $-1$. Then precomposition identifies $[B,Y]^{hC_2}$ bijectively with classes in $[A,Y]^{hC_2}$ vanishing after restriction to $Q$ via $F$.

## Why it works

CHECKED. The fibre sequence gives
$$[\Sigma F,Y]\longrightarrow[B,Y]\longrightarrow[A,Y]\longrightarrow[F,Y]$$
in that category. The first group sees only degree $m+1$ by the pointwise Postnikov truncations in spectra with action. It is the group of equivariant homomorphisms $\pi_mF\to\pi_{m+1}Y$. Every value is its own negative, hence zero. Exactness gives existence and uniqueness. The replacement $Q$ can be chosen to make testing vanishing easier.

## Limits

This is about components of equivariant mapping spaces. Taking fixed classes after forgetting the action can lose obstructions. With 2-torsion the sign argument fails, e.g. the map from a trivial $\mathbb Z$ to sign $\mathbb Z/2$. I did not check the construction of the stable span or its comparison with theories.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No use seen for a Hamiltonian gap. A truncation in stable homotopy does not control transfer energies.
