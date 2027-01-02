---
name: Partial trace detection of a projective middle layer
does: Compute tensoring by the heart of the unit cover up to a projective summand.
use_when: A projective cover splits off after tensoring but the embedded socle may meet other summands.
kind: algebraic
field: Finite tensor categories
status: proved
checked: Codex checked the lift normalization, trace contradiction and triangular change of splitting.
source: https://arxiv.org/pdf/2612.36096v1 pp. 15–16, Lemma 5.1
found: 2026-12-28
---

## Statement

PROVED · In a nonsemisimple pivotal finite tensor category suppose $\operatorname{soc}P(\mathbf1)\simeq\mathbf1$, where $P$ denotes projective cover. Write $H(S)=\operatorname{rad}P(S)/\operatorname{soc}P(S)$ for a nonprojective simple. If $M$ is such a simple and its pivotal scalar $\mathrm{ev}_{M^*}(j_M\otimes1)\mathrm{coev}_M$ is nonzero, then for some projective $Q$,
$$H(\mathbf1)\otimes M\simeq H(M)\oplus Q.$$

## Why it works

CHECKED · Tensor the head and socle maps with $M$, obtaining $p,i$. Lift $p$ to $u$ into $P(M)$ and lift the cover map back to $v$ through $p$. Then $uv$ induces identity on the head, hence is invertible by the cover property. Normalize $v$ on the right by its inverse. In $P(M)\oplus\ker u$ the map $p$ is the cover on the first component only.

If the first projection idempotent $e$ kills $i$, its partial trace kills the original unit socle. But $pe=p$, so that trace acts on the head by the nonzero pivotal scalar and is invertible, impossible. Thus $i_1$ identifies the simple socle. Extend $i_2$ along $i_1$ to $w:P(M)\to Q$ and subtract $w$ times the first coordinate from the second. This fixes $p$ and clears $i_2$. Take $\ker p/\operatorname{im}i$.

## Limits

CITED · Exact tensoring, preservation of projectives, projective-injective duality and the simple socle of an indecomposable projective in this setting. A zero pivotal dimension removes the contradiction. No verification of the separate level enumeration or Witt classification.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No direct use. Ordinary compact SU(2) finite-dimensional unitary representation theory is semisimple, so the required nonprojective layer is absent.
