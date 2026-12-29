---
name: Worst-case affinity under shared column weights
does: Replaces a normalized overlap bound for every admissible column weight by one scalar witness and a signed endpoint integral.
use_when: Two nonnegative rows are reweighted by the same unknown function and separate bounds on their normalizers destroy cancellation.
kind: decay-and-gaps
field: Transfer operators and robust optimization
status: conditional
checked: CHECKED by Codex by hand. Lean 4.37.1 checked the ordered-ring support argument, endpoint minimization, square implication, example and final budget. No Wilson estimate.
source: https://doi.org/10.5281/zenodo.25652725 §4.2 pp. 16–17 for the shared-column idea only. New extension here, with work/Affinity.lean and work/Affinity.log
found: 2026-12-26
---

## Statement

CHECKED, original adaptation. On a measure space let \(f,g\ge0\), \(0\le l\le u<\infty\) measurable. Assume \(\int u(f^2+g^2)<\infty\), \(\int lf^2,\int lg^2>0\). For each measurable \(l\le w\le u\) put
\[
P_w=\int wf^2,\qquad Q_w=\int wg^2,\qquad S_w=\int wfg.
\]
Fix \(0<h\le1\). The following are equivalent.
1. Every such weight satisfies \(S_w/\sqrt{P_wQ_w}\ge h\).
2. There exists **one** \(t>0\) for which, with \(d_t=2tfg-h(t^2f^2+g^2)\),
\[
 \int \min(l\,d_t,u\,d_t)\ge0 .
\]

The left side is concave in \(t\), being an infimum of concave quadratics. With finitely many columns, split at the positive roots of the individual scores. On each interval maximize a single quadratic, including boundary points. Columns of identically zero score need no split. The test can also be written \(\int l\,d_t\ge\int(u-l)(-d_t)_+\).

## Why it works

CHECKED. Each column independently chooses its worse endpoint for a fixed witness. If condition 2 holds, \(2tS_w\ge h(t^2P_w+Q_w)\ge2ht\sqrt{P_wQ_w}\). The shared factor stays inside the signed expression.

For necessity, close the bounded convex set of moment triples in \(\mathbb R^3\). Both denominators stay uniformly positive. At a minimizer \((p,q,s)\) of \(S/\sqrt{PQ}\), condition 1 implies \(s>0\). Every nonzero nonnegative mixture with a feasible \((P,Q,S)\) normalizes back into that closed set. Thus
\[
 (s+\epsilon S)^2pq-s^2(p+\epsilon P)(q+\epsilon Q)\ge0
\]
for \(\epsilon\ge0\). Its linear coefficient gives \(2pqS\ge s(qP+pQ)\). Take \(t=\sqrt{q/p}\), use \(s\ge htp\), and obtain \(2tS\ge h(t^2P+Q)\) for **all** weights. Choosing the measurable pointwise minimizing endpoints proves 2.

The kernel check avoids differentiation. For a homogeneous difference \(z(LA+zB)\ge0\) for every \(L,z>0\), with \(B\ge0\), a negative \(A\) would fail at \(L=B+1,z=-A\). See [proof](../work/Affinity.lean) and [axioms and exit status](../work/Affinity.log). Closure, minimizer existence, integration and spectral arguments are hand checks.

## Limits

Each row pair can use its own witness, fixed before choosing the weight. Necessity applies to the full order interval. With correlated restrictions the endpoint test stays sufficient. Different weights for the two rows break it. Imposing the bound for every pair can overpay for rare pairs.

CHECKED example. On two atoms take \(f=(1,1),g=(1,2)\), weights \(w=(r,z)\) with \(1\le r\le2,\ 0\le z\le1/2048\). For \(t=1,\ h=3000/3001\), the integrated score times 3001 is \(2r-2996z\ge1100z\). A test using only the full range of the ratios gives squared affinity at least \(8/9\). Trimming the second atom and charging both discarded masses gives only \((2048/2049)(2048/2052)\) at the worst corner. Neither lower bound reaches \(h^2\). The exact comparison retains that atom with its signed contribution. This complements LIBRARY's gated-slab estimate, which takes a retained range and tail masses as inputs.

## Tried on

- Yang–Mills (2026-12-26), CHECKED reduction, open input. For each successive rectangular doubling at even \(D\), write the nonnegative half-slab kernel as \(K(x,y)=a(x)\sqrt{w(y)}F(x,y)\). Take rows \(f=F(x,\cdot)\), \(g=F(x',\cdot)\) and enclose the common far-face factor \(w\). A bound \(h=3000/3001\) almost everywhere in each pair gives squared row affinity at least \(h^2\). Draw both rows independently proportional to their squared norms. Expanding the averaged squared affinity gives the next torus partition function divided by the square of the current one. Four costs with weights \(8,4,2,1\) sum to at most \(30\log(3001/3000)\le1/100\). All couplings must match. First try two classes of far-face fields with opposite relative responses. A negative maximum of the endpoint integral on a positive-measure set of pairs defeats this robust test. A failing endpoint need not be the physical weight. Nothing in this algebra distinguishes SU(2) from U(1).
