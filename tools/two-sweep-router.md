---
name: Doubling a two-sweep cube routing
does: Lift independent tree packings through an XOR projection by forcing every lifted route onto one alternating cycle.
use_when: An edge partition has deterministic outgoing routes but their lifts split into many cycles.
kind: construction
field: Graph theory
status: proved
checked: CHECKED by Codex by hand for the lifted color bit, marker reset and alternating tags. No replay of the cited Lean project.
source: https://doi.org/10.5281/zenodo.25657581 §§2.1–2.5, pp. 3–10, Lemmas 2.3–2.7 and Prop. 2.8
found: 2026-12-26
---

## Statement

PROVED. For \(n=2^r,\ r\ge3\), the binary n-cube admits \(n/2\) edge-disjoint spanning trees such that no vertex is internal in two. The following recursion also starts on the square. Identify vertices with bit banks X,Y on I, \(2|I|=n\). From even parity flip X, from odd flip Y. Color an arc by the entry of the corresponding table \(c_X,c_Y\) at its **destination**. Each table must give all colors I across the respective neighbors of any vertex. Each color must take every even start to a root by paired X,Y moves and have a cycle there traversing, in order, two permutations of I beginning at a common marker s. Each visit to i flips X then Y there, and both destination tables carry the tag \((q,i)\) for sweep \(q=0,1\). These conditions lift from I to \(I\times\{0,1\}\).

## Why it works

PROVED construction. On a singleton use constant colors and X,Y tag bits \(Y_s,1-Y_s\) with root 00. Project doubled banks by XOR of copies, retaining the second copies as fiber x,y. Use the old table color at the projection and append one bit. At projected tag \((q,i)\) let p be fiber parity and \(m=y_s\). With all sums mod two, append \(p+y_i+u\) for X or \(p+x_i+v\) for Y. Use
\[
 (u,v)=
 \begin{cases}
 (m+q,x_i)&i=s,\\
 (0,0)&i\ne s,\ q=0,\\
 (m,x_i)&i\ne s,\ q=1 .
 \end{cases}
\]
The new tag label is \((i,q)\) at s and \((i,m)\) elsewhere. Its sweep bit is \(m+q[ i\ne s]\) for X and \(m+q\) for Y, always evaluated at the destination.

CHECKED. Changing the copy flipped toggles only p in the appended formula for that move. Thus each projected route lifts at any requested bit b. At a paired step with residual parity h off i the new pair is \(x'_i=h+b+u,\ y'_i=h+b+v(x')\). First sweep equalizes all nonmarkers. Second marker flips m and aligns the marker to \((b+m,m)\) with the new m. Each remaining pair becomes \((m,m)\). Hence one lap resets and the next toggles. From reset phase a the lifted labels are marker copy 0, first tail in copy a, marker copy 1, second tail in copy \(1-a\). Both tags read phase a. Thus the two laps give the next invariant. Each color has one outgoing edge per vertex, all incoming colors agree, and no reverse arc is allowed. Taking a spanning tree in each connected color gives the claim.

## Limits

The reset uses both complete sweeps with a common marker. A mere cover of the smaller cube need not be connected in a color. CITED the paper’s formal verification report only.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no Yang–Mills use seen. Natural test for the general hypercube independent-tree packing problem is to replace binary doubling by a lift with an odd number of copies. Failure of the destination colors to permute the lifted neighbors kills the construction.
