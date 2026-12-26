---
name: Independent unipotent shifts in a linear cut bound
does: Lower-bound total wire defects by demand ranks even when local linear equations have feedback.
use_when: One wants a different transport length per edge without assuming a causal ordering.
kind: bound
field: Network coding
status: proved
checked: Codex checked the finite-dimensional triangular and residual counts
source: https://hexagonmath.org/2612.08386v1 Lemma 3.1, p. 8 and §4, pp. 9–10
found: 2026-12-26
---

## Statement

PROVED, vector space case. Over any field consider a finite scalar linear network with one independent scalar per directed demand $ij$, local linear equations with unique state solution for each input, and exact outputs at the destinations. Wires carry individual scalars from one vertex to another. Include local output and receipt variables as states. Choose a finite-dimensional space $E$, $A_v\subseteq B_v\subseteq E$, integer $L\ge1$ and $A_v^L\subseteq U_v\subseteq B_v^L$. On $E^L$ let $S$ be multiplication by $z$ modulo $(z-1)^L$, in the power basis. For each wire take any integer $0\le p_e\le L$. With $r(A,B)=\dim A-\dim(A\cap B)$,
\[
 L\sum_{ij}r(A_i,B_j)\le\sum_{e=uv}r(S^{p_e}U_u,U_v).
\]

## Why it works

CHECKED. Run the same system on $E^L$ replacing each receipt by the corresponding shifted send. In the $(z-1)$ basis every shift has diagonal one, so the feedback system remains invertible. Restricted inputs and quotiented outputs are unchanged by this basis switch. The input-output map has the original diagonal blocks, giving at least the left-hand rank by successive projection. In the power basis constrain every state at $v$ to $U_v$. Local equation residuals cost at most the available total state dimension, plus just the wire defects on the right. Rank-nullity leaves an input subspace of at most this codimension solving all constraints, since solutions project injectively to inputs. Its outputs vanish in the quotient.

## Limits

Exact scalar linear transfer is critical. The source treats a larger class using clipped Laurent expansions with bounded endpoint rank errors. That extension was not independently checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Linearizing a Wilson step does not give exact independent demand transmission.
- Undirected network coding versus routing (2026-12-26) — ARGUED, a lower-bound candidate for linear demands. Test whether optimizing the subspaces recovers a multicommodity length bound on expanders.
