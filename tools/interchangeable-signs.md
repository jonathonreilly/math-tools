---
name: Replacing perfectly predicted signs by information causality
does: Forces two separately measured signs to agree against every remote outcome without a joint measurement.
use_when: Two incompatible local observables are both perfectly predicted by one distant observable.
kind: rigidity
field: Operational quantum foundations
status: proved
checked: CHECKED by Codex by deriving the second-bit advantage and isolating each outcome
source: https://arxiv.org/pdf/2612.41279#page=30 (Supplement, Lemma 2 and Table 1, pp. 30–32)
found: 2026-12-26
---

## Statement

**PROVED.** Consider a nonsignalling two-party probability table. Assume the following one-bit information causality rule. With two independent fair bits at Alice and an independent choice of index at Bob, any protocol using the table and one classical bit from Alice has sum of mutual informations between each bit and Bob's guess at that index at most one bit. Suppose signs $q_0,q_1$ from Alice settings $x_0,x_1$ each agree surely with the same sign $r_0$ at Bob setting $y_0$. For every Bob setting $y$ and outcome $h$,
$$\sum_a q_0(a)p(a,h|x_0,y)=\sum_a q_1(a)p(a,h|x_1,y).$$

## Why it works

**CHECKED.** Alice uses setting $k=z_0\oplus z_1$ and sends $(-1)^{z_0}q_k$. Bob multiplies by $r_i$ for index $i$, with $r_1$ any sign of his desired measurement. Index zero is perfect, exhausting the information budget. The other success probability must be $1/2$. Conditioning on parity gives $1/2+(\langle q_0r_1\rangle-\langle q_1r_1\rangle)/4$. Apply equality to the constant sign and $2{\bf1}_h-1$ and subtract.

## Limits

Perfect prediction and the information principle are real assumptions. Nonsignalling alone admits correlations with perfect parity computation. This is one step of the paper's reconstruction. I did not check its full network or closure axioms.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no use seen. Reflection positivity does not give a pair of perfect predictors across a positive time interval.
