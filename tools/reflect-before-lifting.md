---
name: Chessboard bound before sector selection
does: Transfers a bound on the product of all cell tests to sparse products in a lifted sector that need not have reflection positivity.
use_when: A choice of lifts spoils reflections, but the sector has appreciable weight after every cell is tested.
kind: comparison
field: Lattice gauge theory
status: proved
checked: Derived by hand by Codex. The finite inequalities were not run in Lean.
source: Adaptation of positive comparison in https://github.com/marikgoldstein/qed3-mass-gap/tree/9157b41/polyakov §9 and site reflections in local unwind-20261224.md Appendix D. The sector argument is in astra63-polyakov.md §§18.3–18.4.
found: 2026-12-28
---

## Statement

Let $\nu,\mu$ be probability laws, possibly on different spaces. Write $W_S=\prod_{i\in S} W_i$ and $G_S=\prod_{i\in S}G_i$ for bounded positive tests on the two spaces, $I=\{1,\ldots,m\}$, $m>0$. Assume for every nonempty $S\subset I$
\[
 E_\nu W_S\le (E_\nu W_I)^{|S|/m},\qquad E_\mu G_S\le A E_\nu W_S .
\]
Suppose an event $P$ satisfies $E_\nu(1_P W_I)\ge c E_\nu W_I$ and $E_\nu(1_P W_I)\le B E_\mu G_I$, with $A,B,c>0$. Then
\[
 E_\mu G_S\le A\big((B/c)E_\mu G_I\big)^{|S|/m}.
\]
One way to get $c$ is to impose $d$ successive matching tests. Suppose the retained probability, in the law weighted by $W_I$, starts at least $1-\delta$. At each stage the old good event implies a wall event. Given the wall, independent identically distributed half labels have at most $k$ possible values. On the wall event, matching enforces the next retained event except on a set of total weighted probability at most $\delta$. Then one may take $c=k^{-d}(1-\delta)-\delta\sum_{j=0}^{d-1} k^{-j}$ when positive.

## Why it works

The chance of a match is $\sum p_l^2\ge1/k$. The retained probabilities therefore satisfy $p'\ge p/k-\delta$. Use the sector fraction on the **full product** and apply the chessboard inequality on the unselected law before taking the root.

## Limits

An unweighted sector fraction does not control the weighted fraction. The domination of sparse lifted products must also be established. In the application it costs the sum over soft sign errors.

## Tried on

- SO(3) fields lifted to SU(2) (2026-12-28). Worked in astra63-polyakov.md (104)–(107). Local repairs glued on a wall give three half labels in bits, so $k=8$ and $d=4$. The later physical comparison needs additional inputs.

The file astra63-polyakov.md is at https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-polyakov.md
