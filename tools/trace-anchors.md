---
name: Recovering an SU(2) gauge orbit from anchored traces
does: Recover a graph connection up to gauge from four traces per fundamental loop and quantify the inverse on a noncommuting pair.
use_when: Individual Wilson traces lose relative axes and the cost of resolving a full Gram matrix is excessive.
kind: construction
field: Character algebras and lattice gauge theory
status: proved
checked: Codex derived the graph extension and stability estimate by hand. Lean 4.33.1 checked polynomial reconstruction, order sensitivity and integer arithmetic only.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/bullock-przytycki-sikora.html §§4–6, CA 2.45–46 and 3.28, 3.34 for the trace dictionary. The quantitative graph construction is derived here.
found: 2026-12-28
---

## Statement

**PROVED** in CA 2.45–46 using **CITED** topological inputs. For a connected oriented three-manifold at bracket parameter \(-1\), a class function \(f\) on its fundamental group with \(f(1)=2\) and \(f(g)f(h)=f(gh)+f(gh^{-1})\) induces a skein evaluation by the product of \(-f\) on the components. Use a commutative coefficient algebra. The universal trace presentation records this relation. For SL₂ it follows from \(H+H^{-1}=\mathrm{tr}(H)I\). Crossing exchange is invisible, and representatives of two words can be brought into a ball so either smoothing implements one of the two products. The paper distinguishes the universal ring from the ring of functions on characters.

**CHECKED — extension.** On a finite connected graph, label oriented edges by SU(2), using inverses for reversed edges. Gauge acts by \(g_x U_{xy}g_y^{-1}\). Choose a root and spanning tree. For each of the \(b_1=|E|-|V|+1\) edges off the tree let \(U\) be its holonomy closed to the root by tree paths. Choose any two further specified based loop words \(A,B\). Write \(\tau=\mathrm{tr}/2\),
\[
 a=\tau A,\quad b=\tau B,\quad c=\tau(AB),\qquad
 D_*=1-a^2-b^2-c^2+2abc.
\]
If \(D_*>0\), the three anchor numbers and four numbers
\[
 x=\tau U,\quad h=\tau(AU),\quad j=\tau(BU),\quad l=\tau(ABU)
\]
per edge off the tree determine the entire gauge orbit. For two records using the same choices with \(D_*\ge1/100\) on both, coordinate errors at most \(\eta\) give representatives at Euclidean quaternion distance at most \(3000\eta\) on **each** edge.

## Why it works

**CHECKED.** Gauge the tree edges to one. The residual action is simultaneous conjugation, acting by all rotations on the imaginary quaternions. Identify SU(2) with unit quaternions in a right-handed basis. Align \(A=(a,u,0,0), B=(b,v,w,0)\) with \(u,w>0\). Then
\[
 u=\sqrt{1-a^2},\quad v=(ab-c)/u,\quad s=uw=\sqrt{D_*}=|\mathrm{Im} A\times\mathrm{Im} B|.
\]
Multiplication recovers \(U=(x,y,z,t)\) by
\[
 uy=ax-h,\qquad sz=u(bx-j)-v(ax-h),\qquad
 st=(c-2ab)x+aj+bh-l .
\]
In particular both denominators are at least \(1/10\) on the stated set. These are exact graph identities. No plaquette is filled in.

For clarity, measure differences in units of \(\eta>0\). Differences of \(u\) are at most 10 by subtracting squares. The polynomial \(D_*\) changes by at most 12, hence \(s\) by at most 60. For a quotient with output in the unit interval in absolute value, subtract the two cross-multiplied identities before dividing by the first denominator. This bounds changes of \(v,y\) by \(10(3+10)=130\). Both \(bx-j\) and \(ax-h\) are dot products of imaginary vectors, of magnitude at most one. The change in \(z\) is at most \(10(10+3+130+3+60)=2060\), and that in \(t\) at most \(10(13+60)=730\). Sum the four coordinate bounds. The integer upper bounds also apply to the ceilings of each normalized difference.

## Limits

**CHECKED.** With \(A=i,B=j\) the two choices \(U=\pm k\) have identical first three measurements but opposite fourth. No rotation fixing both anchors exchanges them. At commuting anchors the frame fails, including on every U(1) subgroup. The bound is per edge in the chosen gauge. A path estimate obtained by summing along links can cost its length. [Lean source](../work/TraceFrame.lean) and [log](../work/TraceFrame.log) check the discriminant and reconstruction polynomials, order difference and arithmetic. The orbit argument and analytic error estimates are by hand.

## Tried on

- **CHECKED — Yang–Mills (2026-12-28), worked for boundary recovery only.** Use straight winding pairs at different heights and transport each pair together to the root. [The trace-bin estimate](trace-bins.md) gives an explicit failure probability and a test of the remaining dependence. Alternatively [pin the two holonomies](pinned-trace-grid.md) to obtain exact coordinates. Reject any scheme dropping the order-sensitive measurement by the \(i,j,\pm k\) test. There is no conclusion about a mass gap.
