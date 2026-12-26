---
name: Freezing a moving atom by its weight spectrum
does: Rule out a strictly moving statistic on a positive-mass family of threshold-selected states.
use_when: Ergodicity fixes the multiset of atom weights but does not label the atoms across parameters.
kind: rigidity
field: Disordered systems and ergodic theory
status: proved
checked: Plateau extraction and the fixed-fibre contradiction by hand (Codex)
source: https://hexagonmath.org/2612.08044v1 Propositions 6.1, 7.1 and Lemma 8.2, pp. 15–20
found: 2026-12-26
---

## Statement

PROVED in the one-bond lift. CHECKED abstraction. Let the parameter law $\nu$ on $\mathbb R$ be atomless with full support. On a fixed probability space let one label be selected at $t$ on the event $F_t=\{A,\ C\le t\}$ with $C$ finite real. Suppose for $\nu$-almost all $t$ its mass belongs to $W\cup\{0\}$ for $W\subset(0,1]$ finite above each positive threshold. Suppose whenever the mass is positive the mean $g(t)$ of a bounded measurable statistic $f_t$ over $F_t$ belongs, for almost all $t$, to a fixed countable set. Then the measure $\Pr(A,C\in\cdot)$ is purely atomic. At each atom $c$ there is an interval $(c,c+\epsilon)$ on which $F_t=F_c$ modulo null sets. On no such interval can $f_t$ be nondecreasing on that fibre and increase strictly on positive fibre mass for every ordered pair of good parameters from a full-measure set.

## Why it works

CHECKED. The mass function is right continuous, and the good parameters are dense. Its allowed range is closed. After any strictly positive mass is reached only finitely many levels remain, so only finitely many jumps can follow. Exhaust from above the infimum of positive mass, including that endpoint if finite. On a resulting plateau the denominator and fibre are fixed. Strict increase of the integral would inject a set of positive atomless measure into a countable set.

PROVED application. A spatially invariant histogram records the mass of each atom and a second one records its conditional mean of a bounded transform of flexibilities. Disorder ergodicity fixes both histograms. Raising a bond on one side of a critical value moves affected flexibilities monotonically. For transform $1-e^{-x}$, a shift $\Delta>0$ on values below $K$ gains at least $e^{-K}(1-e^{-\Delta})$. A convergent tail frequency below the positive upper density of affected edges suffices on a subsequence.

## Limits

Constancy of the atom mass alone does not freeze its membership without nesting. A full-support parameter law and a fixed countable range for the mean do different jobs. I did not verify construction of the infinite excitation lift or its version choices.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. A deterministic change of Wilson coupling does not preserve a common ergodic weight histogram. Testing that invariance comes before any monotone-response argument.
- Multiplicity of Edwards–Anderson ground-state pairs (2026-12-26) — PROVED exclusion on atoms under the paper's hypotheses, ARGUED limitation for a diffuse metastate, where the positive denominator is absent.
