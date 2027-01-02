---
name: Acceptance orders fidelity under reversal
does: Compare two reversed postselection schedules from their acceptance probabilities alone.
use_when: Each accepted step is symmetric and the input is uniform away from one ideal label.
kind: comparison
field: Quantum state purification
status: proved
checked: Codex verified the scalar identity and recomputed the biased-fault example by hand.
source: https://arxiv.org/pdf/2612.35645v1 Appendix D, Proposition 3 (D3)–(D4), p. 24
found: 2026-12-26
---

## Statement

PROVED. On $N>1$ labels use real entrywise nonnegative symmetric substochastic matrices for accepted steps, the same in either schedule, acting on column laws. Start at $p=b\mathbf1+\kappa e_0$, $b=(1-F_0)/(N-1)$, $\kappa=F_0-b$. For their product $A$ set $P=\mathbf1^TAp>0$, $F=e_0^TAp/P$ and define $P',F'$ likewise for the reversed order with $P'>0$. Then
$$P(b+\kappa F)=P'(b+\kappa F').$$
For $1/N<F_0<1$, lower acceptance gives strictly higher fidelity, and if $P<P'$ it also gives $PF-P'F'=b(P'-P)/\kappa$ more ideal outputs per trial.

## Why it works

CHECKED. Both sides equal the quadratic form of the product at $p$, unchanged by transpose. For a check accepting bit $c$ at $v$ then XORing $\delta$ with record weight $K(\delta,c)$, symmetry is equivalent to $K(\delta,c)=K(\delta,c\oplus\delta_v)$. The paper gets this via a conditionally fair readout flip whenever a fault flips the tested sign.

## Limits

CHECKED. With two bits, $F_0=4/5$, $b=1/15$, let the fault-free branch (weight $9/10$) accept only $00\to00$ and a biased branch accept $11\to00$ forward but $10\to01$ backward. Both accept with $109/150$ yet the fidelities are $1$ and $108/109$. No ordering of unrelated schedules follows.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. Reversing a product of self-adjoint transfers leaves the real closed trace unchanged. A nonuniform open boundary and a separate acceptance observable would be needed.
