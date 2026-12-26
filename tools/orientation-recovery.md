---
name: Recovering a crossing after reflection changes the lattice
does: Converts a crossing in either of two incompatible cell systems into a uniformly likely crossing in the required one.
use_when: Reflection changes the boundary convention and overlapping auxiliary decorations have no joint order.
kind: multiscale
field: Planar percolation
status: proved
checked: CHECKED by Codex by the two slide directions, the reflected height clearance and the deterministic test selection. The separated extremal path lemma and the cited RSW inputs were not rederived.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Gaussian-free-field-limits-of-weighted-integer-Lipschitz-heights-October-6-2026/paper.pdf Appendix B, boundary slides, seed in either orientation, winding and mixed-cylinder estimate
found: 2026-12-22
---

## Statement

**PROVED.** Take the triangular lattice with horizontal periodic rows, circumference \(2Cn\), height \(H=5n\), fixed \(C\ge3\), with bounded rounding to lattice rows. Use signs \(B,W\) on sites with no edge changing both. Write \(Y,Z\) for upward and downward elementary triangles. In law \(P_T\), \(T=Y\) or \(Z\), prescribe top \(B=+\), bottom \(B=-\) and leave \(W\) free. Give each interior \(T\)-triangle weight \(q=x^2\), \(1/\sqrt2\le x\le1\), if either color changes there, otherwise 1. Omit boundary-cell factors. Given the spins, independently occupy a cell for \(B+\) if \(B\) is constant plus and either \(W\) varies or a uniform mark is below \(q\). Join neighboring centers of the same class sharing a vertex. Then for all sufficiently large \(n\), under \(P_Y\) the probability of a left-to-right occupied \(B+\) path of class \(Y\) in \([-2n,2n]\times[3n,4n]\) is at least \(\delta(x,C)>0\). The same proof interchanges the classes.

## Why it works

**PROVED.** Cap the cylinder to a sphere to make face parity sufficient for [wall splitting](wall-splitting.md). Select triangles of different orientations only on edge-disjoint sets, treating leftover edges separately. Releasing a nearer lower minus contour and imposing a nearer upper plus contour increases an increasing test. Translating back gives \(P_S(A_T)\le P_T(\tau_d A_T)\) for a test moved upward by \(d\) with cleared contours. Above a single fixed open \(W+\) cut, moving the upper plus boundary farther away *decreases* the test. That \(W\) cut amounts to connected equality edges and one label, whose conditional price is \(1/2\).

On a band of thickness \(m=\lfloor10^{-5} H\rfloor\) near \(H/3\), use opposite uniform tests for the two occupations. Since \(2q\ge1\), there is a vertical \(B\) crossing or a winding of \(W\), each of one sign. A narrow vertical path fits a width-\(6m\) window, a broad one or a winding has a horizontal subcrossing of width \(4m\), with slack for rounding. A net of spacing \(m/4\) gives a fixed finite list. A negative \(B\) crossing becomes positive after reflection and sign flip **in the other law**.

For a \(W\) winding, choose plus by symmetry and explore from below without observing the retained region. Move the top to the reflection of the found contour in an axis near \(0.69H\). Reflection and color exchange now preserve the law between the cuts. Apply the same band alternative near the axis. Convert \(W\) to \(B\) by this symmetry, and minus to a lower bound for plus by ordering the top sign. Slide the resulting test into a matching law near \(0.71H\).

**CHECKED.** The reflected lower height is about \((1.38-1/3)H>H\), so the probability in the extended symmetric strip bounds the original one from below. If the conditional sum over \(N\) deterministic tests is at least \(c\) on searches of probability \(p\), some fixed test has unconditional probability at least \(pc/N\). Choosing after conditioning on a particular contour would not give this conclusion.

**PROVED and CITED.** Use the cited Russo–Seymour–Welsh comparison from a vertical crossing in a \(6:1\) window to a horizontal one in a \(4:1\) window and fixed-ratio horizontal extension. If the result is in \(Z\), order an uppermost and a lowermost horizontal path in overlapping parallelograms by requiring separate thin crossings. Apply the paper's conditional connection bound given the extremal paths alone. Two such vertical connections near opposite seams and two overlapping horizontal arcs yield a winding below \(0.73H\) by association. Stop below it. Between plus cuts the remaining law dominates the free capped law. Color and sign symmetry of that free law now give a fresh \(Y\) test near \(0.75H\). Slide to \(0.77H\), then extend inside the requested band.

## Limits

The winding restores access to a fresh decoration. Simultaneous association of overlapping decorations was never obtained. The constants depend on the circumference ratio and the crossing comparisons. They need not remain useful as that ratio grows.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, blocked.** A reflected tilted separator could conceivably return to an axial cut after a second operation. First check whether a successful separator gives a retained law ordered for the desired insertions. No such Wilson order is supplied, and paths in four dimensions do not separate a slab.
- **Critical planar lattice models · ARGUED.** For a self-duality exchanging boundary conventions, test whether a single exposed dual circuit leaves a monotone conditional law. Failure already on a small annulus rules out the slide.
