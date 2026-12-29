---
name: An adjoint identity for rooted-tree marginals
does: Replaces weighted differences of spanning-tree inclusion probabilities by one edge flux times a potential drop.
use_when: A stationary response is a derivative of a tree partition function and is tested against a zero-sum observable.
kind: algebraic
field: Nonequilibrium statistical mechanics
status: proved
checked: CHECKED by Codex by differentiating flux balance independently of the marked-cycle argument.
source: https://doi.org/10.5281/zenodo.25652187 §1 equation (1), §6.1 Theorem 6.1, equation (13), p. 17
found: 2026-12-26
---

## Statement

**PROVED.** In a finite strongly connected loopless digraph allow parallel arcs, with rates $W_e>0$. An in-tree to $r$ uses one outgoing edge from each other vertex and directs every path to $r$. Weight trees by products of rates. Let $A_r$ be total weight and $P_{r,e}$ the inclusion probability of $e$. Set $q_{ab}=A_a W_{ab}$ on each arc and $u=L(q)v$ where $u_a=\sum_{a\to b}q_{ab}(v_a-v_b)$. Then
$$(u^\top P)_{a\to b}=q_{ab}(v_b-v_a).$$
For arc data $d$ and any family of one tree per root, let $G_r$ be the sum of $d$ on that tree. Consequently
$$u^\top(G-Pd)=\sum_{a\to b}q_{ab}(v_a-v_b)(G_a+d_{ab}).$$
Every zero-sum $u$ is attainable by a potential $v$.

## Why it works

**PROVED.** Adding a marked outgoing edge to a tree root creates a functional graph with a single directed cycle. Moving the mark to the predecessor on that cycle preserves the weight and proves incoming equals outgoing flux. Summing potential differences around a cycle cancels all terms except the missing marked edge when it belongs to the cycle.

**CHECKED.** For fixed $v$, balance gives $\sum_{a\to b}A_a W_{ab}(v_a-v_b)=0$ identically in the rates. Differentiate in $\log W_e$. The derivatives of $A_a$ are $A_aP_{a,e}$ and the direct rate derivative gives the opposite sign. A maximum of a vector annihilated by $L(q)$ propagates along every outgoing edge, so only constants lie in the kernel. Balance now gives the range claim.

## Limits

**ARGUED.** Reducible or zero-rate chains may have vanishing $A_r$. Use the undivided derivative identity in that case. Passing from $u$ to $v$ may have poor conditioning. The identity does not bound an inverse. I did not run the paper's Lean project.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested for a finite state approximation. A Markov generator reproducing the Wilson measure would turn a response into a sum of edge drops. Reject if constructing $v$ requires the very uniform gap being sought, or if the generator only controls Monte Carlo time.
- Fancher–Horowitz conjecture C (2026-12-26) · ARGUED, open beyond the paper’s cases. For fixed $d$, seek a tree family unique at its aggregate arc counts with nonnegative right side for each $v$.
