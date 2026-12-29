---
name: Quiet intervals against bounded witnesses
does: Convert fast growth of a terminal configuration into unprovable recurrence for a time-indexed observer.
use_when: A terminating computation restarts indefinitely and the initial time of each long silence is cheap to bound.
kind: logic
field: Proof theory
status: proved
checked: CHECKED by Codex. Checked time origins, inequalities and the two separate logical implications.
source: https://hexagonmath.org/2612.09666v1 §§2–3 and §§7–9, simulation, growth and witness bound.
found: 2026-12-28
---

## Statement

PROVED reduction with CITED witness theorem. Let $T$ be sound for the negation of $\Phi=\forall N\exists t\,(N\le t\land A(t))$. Suppose a proof of $\Phi$ supplies a single index $\alpha$ such that for each $N\ge1$ some true witness lies at $t\le F_\alpha(N)$, with $F_\alpha$ nondecreasing. Assume actual events occur arbitrarily late. Suppose for unbounded integer seeds $k$ there is an event-free interval $[N_k,T_k)$ with $1\le N_k\le P(k)$ and $T_k\ge Z(k)$. For each fixed $\alpha$ assume $Z(k)>F_\alpha(P(k))$ eventually along these seeds. Then $\Phi$ is true and neither it nor its negation is provable in $T$.

## Why it works

CHECKED. Choose the index from the putative proof before choosing a large seed. The inclusive witness window ends strictly before $T_k$. Truth and the separate soundness hypothesis rule out the other proof.

PROVED application. The simulated word cost is the sum of digit plus one. Positive updates add one, a restart adds three, and the cost at seed $[k]$ is $k+1$. Starting with $[3]$ at absolute time 66 gives at most $k-3$ intervening dispatches of cost at most $400(k+3)^3$ moves each. Thus $P(k)=400(k+10)^4+400$ suffices. From a blank tape the terminal $2Z(k)+3$ ones require at least that many moves. This prices the silence without timing the ordinal descent.

## Limits

CITED. For PA the paper uses a syntactic existential witness theorem and growth below $\varepsilon_0$ with matching fundamental sequences. A large elapsed time with a similarly large start would not suffice. I did not replay the Lean observer encodings, transition table or ordinal library.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no use seen. Growth of a search budget alone says nothing about physical correlations.
- Busy Beaver bounds (2026-12-28) — ARGUED, untested for other recurrent machines. Check the observer and the absolute start time first. This gives no halting-time lower bound for a nonhalting machine.
