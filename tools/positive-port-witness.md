---
name: One-port domination under joint tests
does: A one-copy extremum bounds all subset moments of an arbitrarily correlated parallel test.
use_when: Conditioning the other ports leaves the same cone but may destroy normalization.
kind: concentration
field: Operational quantum theory
status: proved
checked: Minimax witness and exponential moment bound by Codex (hand check)
source: https://hexagonmath.org/2612.05795v1 §§4–5, Lemma 6 and Proposition 7, pp. 8–9
found: 2026-12-22
---

## Statement

PROVED. Let $B,C$ be finite-dimensional ordered real spaces with closed pointed generating positive cones and strictly positive mass functionals $u_B,u_C$. Let $Q$ be a nonzero closed convex cone of positive maps $B\to C$. For a linear test $\ell\ge0$ on $Q$ put $s=\max\{\ell(T):T\in Q,\ u_CT\le u_B\}$. There exists $x\ge0$ of mass $s$ with $\ell(T)\le u_C(Tx)$ simultaneously on $Q$.

For parallel tests assume joint maps are mass nonincreasing on product inputs, unmarked sites supply normalized states and discard, and closing every port but one with any remaining tests or positive inputs and discards always yields a map in $Q$. If $\ell$ represents a pass, every all-pass probability on a specified subset $J$ is at most $s^{|J|}$.

## Why it works

CHECKED. Normalize maps at an interior state $\omega$ by $u_C T\omega=1$. The slice is compact because $\omega$ dominates positive multiples of a basis of states. For each map $\ell(T)\le s\max_{u_By=1,y\ge0}u_CTy$ by scaling. Bilinear minimax on the slice exchanges the test map and state, giving $x=sy$. Replace ports one by one. Expanding $e^{tN}$ for the count of passes yields $E e^{tN}\le(1-s+se^t)^n$ for $t>0$, without independence.

## Limits

Closure under partial contraction is essential. A shared Bernoulli bit of mean $s\in(0,1)$ has joint pass probability $s$, violating the two-site bound. The paper gets closure from admissible circuits. I did not check the subsequent classification of state cones.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. Open. Try positive gauge-invariant boundary data on thick disjoint slabs. Close a second slab with a pass event and verify that the resulting positive map still belongs to the proposed cone. Reject if it forces $s\to1$ at fixed physical thickness or the test loses the excited sector. An unrestricted positive cone supplies no group selectivity.
