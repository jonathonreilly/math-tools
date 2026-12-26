---
name: Dyadic balancing of successive tree prefixes
does: Choose signed clips adaptively while keeping the accumulated segment norm at most nine times the square root of the number of blocks.
use_when: Many corrections may lie on a single path and their sizes vary greatly.
kind: multiscale
field: Discrepancy and Banach geometry
status: proved
checked: CHECKED by Codex by separating the initial partial component from root entries.
source: [Dyadic balancing on descent](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Diamond-distortion-from-midpoint-and-tree-energies-September-27-2026/build/sections/direct.tex#L205-L317)
found: 2026-12-22
---

## Statement

PROVED · On the finite-height word forest let $\rho(g)^2$ be the supremum of sums of squared interval sums over disjoint ancestor intervals. For $k$ successive blocks $Q_j\setminus P_j$, with $P_j\subseteq Q_j\subseteq P_{j+1}$ finite ancestral, take real tests $g_j$ there with $\rho(g_j)\le1$. In each connected component $C$ split $g_j$ into increments of the positive and negative parts of its cumulative sum from the component root (initial value zero). Each step admits predictable orientations of these clips so that **any** choice of one oriented clip or zero per component gives $\rho(\sum_j w_j)\le9\sqrt k$. Orientations depend on preceding choices and the current test. With any linear functional $z$ fixed before a fresh fair sign $s$, choosing the best offer for $sz$ on each component achieves $E_s[sz(w_j)]\ge z(g_j)/4$.

## Why it works

Round each nonzero maximum absolute prefix $A_C$ up to a dyadic $B_C<2A_C$. Disjoint maximizing prefixes give $\sum_{C\ {\rm this\ step}} B_C^2\le4$. Orient both clips to oppose the current total for this bin above the root. All bin prefixes stay in $[-B_C,B_C]$. The two offers have evaluations $a,b$ up to signs, and the mean of the best of $0,sa,sb$ is half the range of $0,a,b$, at least $(|a|+|b|)/4$.

For each tested interval remove its initial portion in the component containing its start, if any. These portions have total squared cost at most $k$ by contraction of clipped sums. On the remainder each bin contributes at most $2B$ by subtracting prefixes. Summing gives at most $4B_*$ for the largest encountered bin. Charge its square to that component. Two disjoint remainders cannot charge the same root, so the cost is at most $64k$. Add the two Euclidean norms.

## Limits

The estimate controls all permitted choices, not arbitrary orientations. A component entered sideways may cost without containing its root. The paper uses unit tests with evaluation above $1/2$ and parent tail below $1/32$, giving expected gain above $1/16$ per step and distortion above $\sqrt k/144$.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct use seen. The orientations are discretionary and Wilson signs are fixed. A proposed dual test would first have to preserve the required pairing after this adaptive choice.
