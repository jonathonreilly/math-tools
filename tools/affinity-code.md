---
name: Exponential code from small squared affinity
does: Convert exponential affinity loss into a jointly decodable list.
use_when: A channel is conjectured to lose all extensive information.
kind: counterexample
field: Information theory
status: proved
checked: 2511 W1 rederived the decoder
source: [Methods L73–75](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L73-L75) and [check C76–80](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L76-L80)
found: 2026-12-19
---

## Statement

For iid inputs $x,x'$ to dominated laws $Q_x$, put $h=\int\sqrt{dQ_x dQ_{x'}}$. If $Eh^2\le e^{-D}$, $D>0$, a list of $m=\lfloor e^{D/8}\rfloor$ iid inputs has all pair affinities at most $e^{-D/4}$ except with probability at most $\binom m2e^{-D/2}$. A good list admits maximum-likelihood decoding with maximal error at most $(m-1)e^{-D/4}$.

## Why it works

Markov and a union bound select the list. On a rival's winning set the geometric mean dominates the correct density.

## Limits

Restricting to mass $p$ multiplies the pair bound by at most $p^{-2}$. Separate coordinate decoders do not bound joint capacity.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Failure of the fixed-noise test with $D=cL^3$ would transmit exponentially many labels. A common bit cannot explain such a list.
