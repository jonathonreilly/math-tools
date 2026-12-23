---
name: Spectrally truncated prefix displacement
does: Produce a prescribed first-order movement at small input cost on the high spectrum.
use_when: The derivative of a long word stacks many individually weak prefix translations.
kind: construction
field: Operator algebras
status: claimed
checked: 2510 checked the repeated-column obstruction
source: [T2:240–335](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/reasoning_traces/free-group-factor-isomorphism.pdf) and [Methods L453–457](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L453-L457)
found: 2026-12-19
---

## Statement

For a bounded Hilbert-space operator $P$, $Q=PP^*$, unit target $v$, cutoff $s>0$, $E=1_{(s,\infty)}(Q)$, take $h=R P^*Q^{-1}Ev$ with inverse on the cut alone. Then $Ph=REv$, $\|h\|^2\le R^2/s$ and the squared miss is $R^2\|(1-E)v\|^2$ for real $R$.

## Why it works

For a positive unitary word $w=\prod_{j=1}^k u_{i_j}$, vary $u_i$ by $e^{t h_i}u_i$ with $h_i$ skew-adjoint. The right-trivialized derivative $w'(0)w(0)^*$ is $\sum_j\operatorname{Ad}_{u_{i_1}\cdots u_{i_{j-1}}}h_{i_j}$. Stack by generator before taking the cutoff. On the cut the squared displacement cost is $R^2\langle Ev,Q^{-1}Ev\rangle$.

## Limits

A flow fixing a free extra Haar unitary and preserving their joint law cannot take the old word close to that unitary in tracial $L^2$ (squared distance two). The proposed replacement target is the extra generator times the old word, followed by a basis change. Preservation of the law and every earlier approximation under later changes remains to be proved. Small columns do not control the stacked high spectrum.

## Tried on

- Yang–Mills mass gap (2026-12-19): Failed for columnwise estimates. $k$ equal columns $1/\sqrt k$ have unit row norm. Test the cutoff against the weighted residual.
