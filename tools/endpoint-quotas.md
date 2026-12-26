---
name: Simultaneous endpoint quotas in a path packing
does: Combines independently routable start and end labels in one full flow.
use_when: A finite obstruction needs diverse witnesses and separate one-sided flows are easier to construct.
kind: counting
field: Discrete geometry and network flows
status: proved
checked: Codex checked all four circulation cuts and the label deficit arithmetic
source: https://hexagonmath.org/2612.08083v1 §13, Selecting paths, quota lemma, with formulas 14–46 in the same section
found: 2026-12-26
---

## Statement

**PROVED** for the six-layer cup network. **CHECKED** generalization. In a finite directed acyclic network with source $s$ and sink $t$, all capacities integral, suppose a flow of value $k$ exists. Have one arc from $s$ to each start label and one from each end label to $t$, with labels distinct by role. Prescribe sets $A,B$ of those arcs, $|A|+|B|\le k$. Suppose $|A|$ units can be sent using each arc of $A$ once and, independently, $|B|$ units using each arc of $B$ once. Then some integral packing of $k$ paths uses every prescribed arc at least once. No pairing between the two ends is imposed.

## Why it works

**CHECKED.** Put lower bound one on the prescribed arcs and add $t\to s$ with both bounds $k$. By Hoffman's circulation criterion (CITED), compare incoming lower bounds to outgoing capacity for any set. If neither terminal belongs, the start flow pays. If both belong, the end flow pays. With $s$ alone the full $k$-flow pays. With $t$ alone the return arc covers all quotas.

For the paper's $k=6$, write $r(P)$ for capacity separating a subset of start labels from the sink and $r'(Q)$ for the reversed end test. If there are $a,b$ labels and $6\le r(P)+r'(Q)+a+b-|P|-|Q|+1$ for every $P,Q$, separate unit-capacity label tests have maxima $\min_P(a-|P|+r(P))$ and $\min_Q(b-|Q|+r'(Q))$, summing to at least five. Choose five of their labels and combine.

## Limits

**ARGUED.** The last application uses unrestricted label connectors before capping them. The label inequality uses a CITED transversal result. Path interiors may be shared, with capacities on slope gaps. I did not replay the 98 propositional exclusions or certify the heptagon bound.

## Tried on

- **Yang–Mills (2026-12-26), no direct use seen.** Flux lines with prescribed pairings or fusion constraints are not single-commodity flows.
- **Erdős–Szekeres conjecture (2026-12-26), open.** Use the two separate minimum cuts to predict how many labels a smaller witness must retain. The first failure would be a label subset violating the required residual hitting bound.
