---
name: Compressing cyclic walks into free edges and a collision
does: Compute distance between independent sets by transporting three defects with a second rule when two meet.
use_when: The ground cycle is nearly saturated and disjointness governs individual steps.
kind: counting
field: Extremal graph theory
status: proved
checked: Codex checked parity rounding, the collision cost and propagation across a nonmatching step
source: https://hexagonmath.org/2612.08018v1 §§6–7 Free edges, Walks and A formula for the distance
found: 2026-12-26
---

## Statement

**PROVED** Let \(k\ge1,\ N=2k+3\). The Schrijver graph has the independent \(k\)-subsets of the cycle \(\mathbb Z/N\) as vertices, adjacent when disjoint. For a vertex \(A\), record every \(a\) with \(a,a+1\notin A\). There are three such particles. Lift them increasingly to \(a_i,\ i\in\mathbb Z,\ a_{i+3}=a_i+N\). All gaps are odd. Between consecutive particles \(a,b\) the occupied sites are \(a+2,a+4,\ldots,b-1\), so the encoding is invertible. Write \(b_j\) for the second vertex's particles, \(p_i=a_{i+2}-a_{i+1},\ q_j=b_{j+2}-b_{j+1}\).

The distance is the least integer \(T\ge0\) satisfying either test.

1. Some common shift \(s\in\mathbb Z\) has \(|b_{i+s}-a_i|\le T\) and \(b_{i+s}-a_i\equiv T\pmod2\) for all \(i\).
2. Some lifts \(i,j\) give \(\Delta=b_j-a_i\equiv T\pmod2\), \(p_i+q_j\le2T\), \(|\Delta|+p_i+q_j\le3T\).

**PROVED** For \(N=2k+r,\ r\ge1\), the encoding uses \(r\) particles. Every walk length \(T\) satisfies the first test or \(g(A)+g(B)\le2T\), with \(g\) the minimum gap. This weaker alternative alone does not give sufficiency.

## Why it works

**CHECKED** Under the first test interpolate linearly from \(a_i\) to \(b_{i+s}\). At integer time \(t\) round the value \(y\) to the unique integer in \((y-1,y+1]\) of parity \(a_i+t\). Each displacement is odd and smaller than 3 in modulus. Each new gap is odd and greater than \(-1\). Moving particles by one without passing exchanges occupied parity in each interval, giving an edge.

For the second test spend \(M=(p_i-1)/2\) moves closing the opposite pair to distance one, and \(S=(q_j-1)/2\) in reverse at the target. The remaining particle may move either way by one throughout. A collapsed pair gives a set \(\Pi_z\setminus\{c\}\), where \(\Pi_z=\{z+2,z+4,\ldots,z+N-1\}\) and \(z\) is the lone particle. Consecutive \(\Pi\)'s are disjoint and those three apart meet at just one point. Thus use steps of size \(1\) or \(3\) in either direction, deleting the intersection for a triple step. Reserve the last unit step to choose the target deletion freely. The middle \(L=T-M-S\ge1\) steps realize every displacement of parity \(L\) up to \(3L-2\) in modulus. Including both ends gives \(M+S+3L-2=3T-p_i-q_j\).

**PROVED** For necessity, inspect the runs unused by two adjacent sets. If each run has neighbors from different sets, its two lists of free edges differ by a unit shift. Otherwise the two types of same-set ends balance, forcing an adjacent pair on both sides. For three particles the remaining one moves by one. This follows by splitting the three unused sites into runs of lengths \(1+1+1\) or \(2+1\) in the exceptional case. For general \(r\), leading and trailing unit steps can change \(g\) by at most two per step, giving the weaker alternative.

**CHECKED** In a unit step the selected opposite gap grows by at most two. At an exceptional step following test 1, the old matched neighboring pair came from a gap at most \(2T+1\), so the third particle gives test 2 at \(T+1\). Following test 2, if the selected endpoint disappears into the pair, switch to the other lone particle using an even displacement \(1+q_j\) in a suitable lift before the unit move. The new gap is one, so the displacement-plus-gap budget rises by at most three. This induction starts at zero.

## Limits

Lifts matter since \(N\) is odd. Minimizing circular distance before checking parity can reject the correct walk. I did not verify the paper's full optimization over endpoint triples.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). No order-preserving particle encoding of Wilson configurations is apparent. No direct use.
- **ARGUED** Fixed-excess diameter problem (§8). With four free edges test whether two simultaneous collisions require a new displacement rule. The paper asks whether the diameter is \(k/2+O(1)\) there.
