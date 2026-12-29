---
name: Routing a transform through cheap changes of frame
does: Turn a signed permutation circuit with low total cost of changing representations into a simultaneous transform on all its inputs.
use_when: Intermediate linear combinations can travel in different coordinates and unused space already contains valuable inputs.
kind: construction
field: Algebraic complexity and tape algorithms
status: proved
checked: CHECKED by Codex — verified the endpoint signs, orthogonality, rank budget and power-width recurrence by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integer-multiplication-below-n-log-n-September-23-2026/paper.pdf §§3–4, scalar networks, rational interface and power-width interchange, §5.1 for phases
found: 2026-12-26
---

## Statement

**PROVED.** Take a fixed linear circuit on \(W\) wires over a commutative ring whose scalar action sends input \(w\) to role \(\pi(w)\) with unit sign \(\epsilon_w\). Each wire now carries an array on one common finite set. Assign an invertible linear operator \(D_v\) on an array to each terminal and gate, identical on all legs of a gate. Run gates pointwise and insert \(D_vD_u^{-1}\) on each edge \(u\to v\). After undoing signs and the permutation this applies
\[
 D_{\rm out(\pi(w))}D_{\rm in(w)}^{-1}
\]
to each supplied array, including all auxiliary arrays with arbitrary initial contents.

**PROVED application.** Take bit gates, \(m,W\ge2\), rational \(m\times m\) labels \(M_v\). Suppose every routed terminal difference is \(I_m\), and \(s=\sum_{u\to v}\operatorname{rank}(M_v-M_u)<Wm\). Pick rational \(0<\tau<1\) with \(s/W<m^\tau\). Over a fixed good prime radix \(q\) as specified below, two disjoint contiguous chunks of \(e=m^k\) digits each can be exchanged in a lexicographically ordered bit array of volume \(V\) in \(O(Ve^\tau)\) time on fixed finitely many tapes. There must be a preceding row index with cardinality divisible by \(W^k\). Other indices are spectators. Lengths and layout are supplied.

## Why it works

**CHECKED.** Interpret input \(f_w\) as the logical array \(D_{\rm in(w)}^{-1}f_w\). A common frame commutes with a scalar gate. Induction through the gate list gives the claimed outputs with no initial conversion. For chunks \(H,D\) split into \(m\) fields modulo \(q^{e/m}\), use the frame moving \((H,D)\) to \((H+M_vD,D)\). Split the rows cyclically among all roles. An edge matrix factors over the rationals into lower triangular invertible, partial permutation, lower triangular invertible. Pivot in the top nonzero row at its rightmost nonzero column, clearing below and left, then recur on unused rows and columns. Avoid all denominators and nonzero diagonal numerators of the finite tables when choosing \(q\). Descending triangular updates are ordered scans. Each pivot uses one child swap by
\(d\gets d+h,\ (h,d)\gets(d,h),\ d\gets h-d\).
Undo the role permutation. Bracket the resulting shear by \(D\gets D-H\) and \(D\gets H-D\) to swap the chunks. Each child has volume \(V/W\), so normalized cost satisfies \(F_k\le(s/W)F_{k-1}+O(1)\), \(F_0=O(1)\).

**PROVED construction, with CHECKED count.** Here is how to make the strict inequality. Put \(h=100,\ v=\binom h3,\ m=h^3,\ N=v^3,\ I=3v^2\). Index paired wires by three triples of \([h]\). In round \(j\) vary the \(j\)-th triple, fixing the others. Use three shears \(Y\gets Y+X,\ X\gets X-Y,\ Y\gets Y+X\). A forward shear gathers each \(x_T\) to its three element wires and scatters those wires to incident targets. Extra side wires copy \(x_T\) to \(y_S\) once for each ordered pair with \(|S\cap T|=1\). Over bits the combined coefficient is \(\delta_{ST}\). Subtract old side and center outputs, copy to sides, gather to center, scatter, inject sides, undo gather and copy. Round two runs the inverse schedule exchanging banks. Each invocation gets fresh auxiliary roles. Thus \(W=2N+I(v\cdot13968+h)\).

For labels take \(F=\mathbb Q^h\) with form \(I_h-J/9\) for all-ones \(J\). Triple vectors \(t\) have square 2 and neighboring ones are orthogonal. In \(F^{\otimes3}\) let \(U_a\) be the tensor line for index \(a\). Input matrices on \(X_a\) are \(-P_{U_a}\), others zero. Outputs on \(Y_a\) are \(P_{U_a^\perp}\), others identity, with \(P\) the orthogonal projection. The exchange gives the required endpoint differences.

To reproduce the gate labels let \(A=F^{\otimes(j-1)}\), \(P\) the line of fixed earlier triples, \(B=P^\perp\) in \(A\). Tensor all following entries with the line of fixed later triples. Write juxtaposition for tensor product and \(t\) also for its line. At physical contacts Y-side, Y-center, X-side, X-center, Y-center, Y-side, X-center, X-side put projections onto
\[
 Bt,\ BF,\ BF\oplus Pt,\ AF,\ BF,\ BF\oplus Pt^\perp,\ AF,\ AF .
\]
Side gates use the touched bank's triple. The side inclusion \(Pt_X\subset Pt_Y^\perp\) follows from orthogonality. At the next stage the earlier complement becomes \(BF\oplus Pt^\perp\). The only dimension decreases are the center returns \(AF\to BF\), losing \(L=Ih^2\) in all. Nested projection differences cost the absolute change in dimension. Signed changes total \(Wm-2N\), and negative input projections add rank \(N\) on first edges. Hence \(s=Wm-N+2L<Wm\) since \(6h^2<v\).

## Limits

The roles and compiled tables are enormous. The time assertion uses the paper's ordered stream operations and depth-first scheduling. I did not audit every padding or scheduling step. Distinct frames on different legs of a mixing gate generally break the invariant. The binary phase version uses the same routing principle with different scalar and label fields.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), no direct use.** A change of basis can reduce contraction cost. A bound on the number of operations gives no control of the size of the normalized trace defect. Test a diagonal transfer with two equal eigenvalues.
- **ARGUED — Linear-time integer multiplication (2026-12-26), open.** Search for families of balanced networks with bounded normalized recursion and uniform table costs. The fixed network above only improves an exponent.
