---
name: Averaging the width in a convolution bound
does: Propagate a density cap and exceptional mass through a series-parallel recursion.
use_when: Conditioning improves the Jacobian but can leave a random interval of vanishing probability.
kind: concentration
field: Hierarchical spin glasses
status: proved
checked: CHECKED by Codex — checked the width cancellation and powers of the good-event probability.
source: https://hexagonmath.org/2612.05717v1 — §5, One-step contraction, especially averaging in step 3
found: 2026-12-22
---

## Statement

PROVED. Take $2n$ iid copies of a real variable and its event $E$, $P(E)=p\ge1-w>0$, with subprobability density on $E$ bounded by $r$. Pair them into branches $(a,b)$ and sum $a\star b=\operatorname{arctanh}(\tanh a\tanh b)$ over branches. For $L,R>0$ call a branch good if both events hold, the larger modulus is at least $R$ and the moduli differ by at least $L$. Set
$$d=r/(1-w),\quad v=2w+(2dR)^2+4dL,\quad h=(1+e^{-2L})/\tanh R.$$
Then $P(\text{all bad})\le v^n$. On the event of at least one good branch the sum has **subprobability** density bounded by
$$rh\sum_{g=1}^n {n\choose g} v^{n-g}(f^{*g})(0),\qquad f(x)=2(1-2|x|)_+.$$

## Why it works

Reveal bad branches completely and on each good one reveal which half is larger and its value $y$. Write $F$ for the conditional magnitude CDF given $E$. The smaller half pays density $r/(pW)$ where $W=F(|y|-L)$. The series derivative has modulus at least $1/h$ there. Rogozin's convolution bound (CITED) replaces conditional summands by centered uniforms of widths $W$ after common rescaling.

CHECKED. The expected uniform density restricted to good branches is $2p^2 P_\nu(|y|\ge R,W>0,W\ge2|x|)$, $\nu$ the conditional law. The selection probability $W$ cancels $1/W$. Since $F(|y|)$ is uniform, this is at most $p^2 f(x)$. Independence convolves these bounds and $p^{2g-1}\le1$.

## Limits

No contraction unless the displayed multiplier beats one. Conditioning on an event involving several branches breaks the product. No numerical cutoff or bulk-transfer verification here.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No direct use. Wilson blocks sharing faces do not have independent scalar branches. A useful diagnostic for extensions of hierarchical spin-glass order.
