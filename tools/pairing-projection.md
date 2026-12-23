---
name: Swap posterior as an odd projection
does: Turn a doubled partition ratio into the squared norm of a bounded predictor.
use_when: Two independent histories can be matched across a pair of windows in two ways.
kind: comparison
field: Probability
status: proved
checked: none
source: [periodic pairing note E21](https://github.com/nihilist-narwhal/yang-mills/blob/aef39e55a4d6a725d340946a6ff68cab27ba8a7d/E21-pairing.md#L10-L55) [C61](https://github.com/nihilist-narwhal/yang-mills/blob/c657f9a1b0e6b84a777d61052ae30ff227d8ad2e/codex/research/61-bit.md) [C76, (1)–(2)](https://github.com/nihilist-narwhal/yang-mills/blob/aef39e55a4d6a725d340946a6ff68cab27ba8a7d/codex/research/76-all-scales.md) [2026-12-19 L299–320](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L299-L320)
found: 2026-12-19
---

## Statement

For two independent periodic histories of even length $D$ with positive symmetric transfer kernel $T$ and finite traces, let $p_j$ be the joint density in radius-$j<D/4$ windows at $0,D/2$, and $q_j$ exchange copies in one window. Then $b_j=(p_j-q_j)/(p_j+q_j)$ is the $L^2(p)$ projection of one on the subspace odd under either window exchange. $V_j=E_pb_j=E_pb_j^2$ increases with $j$. For $B=\operatorname{Tr}T^{2D}/(\operatorname{Tr}T^D)^2$, $1-B\le V_0\le1-B^2$.

## Why it works

Against an odd test the product with $b_j$ is even, so use the equal mixture to cancel the denominator. At radius zero a single pair has density $(T^{D/2}(x,y))^2/\operatorname{Tr}T^D$. Integrate $\sqrt{p_0q_0}$ around the resulting four-kernel cycle. Bound the mixture mean of $\sqrt{1-b_0^2}$ by Jensen and by $1-b_0^2$ from below.

## Limits

Requires the full pairing experiment. A summary can erase the signal. Null denominators may be set to zero.

## Tried on

- Yang–Mills mass gap (2026-12-19): Worked for the full finite Wilson circle. Internal factors cancel. A small $V_0$ suffices for small $h=-\log B$. The downstream infinite-volume claim was not used.
