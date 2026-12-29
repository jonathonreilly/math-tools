---
name: Exterior rank obstruction to telescoping
does: Rule out a shift primitive by detecting algebraically independent translated pairs in a field quotient.
use_when: A sum would reduce to two bounded-complexity endpoints if a proposed algebraic cancellation existed.
kind: counterexample
field: Lie algebra homology
status: proved
checked: Codex checked the exterior-power contradiction and the order of projection
source: https://arxiv.org/pdf/2612.40246v1 §2 Lemmas 2.2–2.3 pp. 4–6 and Proposition 2.4
found: 2026-12-26
---

## Statement

PROVED · Let \(A=\mathbb C^{\mathbb Z}\) with pointwise operations and \((\sigma f)(j)=f(j+1)\). On algebraic Kähler differentials over \(\mathbb C\), let \(\sigma(f\,dg)=\sigma(f)d(\sigma g)\). Suppose a field quotient \(q:A\to K\) has the property that for every \(N\), the \(2N\) elements
\[
 x_i=q(\sigma^i a),\qquad y_i=q(\sigma^i b),\qquad 0\le i<N
\]
are algebraically independent over \(\mathbb C\). Then \(a\,db\notin(\sigma-1)\Omega^1_{A/\mathbb C}\). No equivariance of the quotient is needed.

## Why it works

Assume a primitive \(\eta=\sum_{j=1}^r f_jdg_j\). Sum \(N\) translates before passing to the quotient. Differentiate the resulting identity with boundary \(\sigma^N\eta-\eta\). Its image is a sum of at most \(2r\) simple wedges. CHECKED · The \(N\)-th wedge power vanishes for \(N>2r\) by repetition. The other side gives \(N!\bigwedge_{i<N}(dx_i\wedge dy_i)\ne0\), since the independent elements extend to a transcendence basis in characteristic zero.

PROVED · To realize the hypothesis, plant every finite rational word of pairs infinitely often in disjoint blocks. The nonvanishing sets of all nonzero complex polynomials in finite translated windows have the finite intersection property even after deleting finite sets, by multiplying polynomials and using density in the Zariski topology. An ultrafilter containing them yields the quotient by sequences zero on a filter-large set.

## Limits

Algebraic forms use finite sums. No conclusion for a completed space, estimates with errors, or finite periodic words. I did not check the classification of all central extensions.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Test a proposed exact cancellation of a local coupling one-form as a bounded list of end terms. In an independent-coordinate chart, a candidate with \(\sum_i dx_i\wedge dy_i\) on \(N\) disjoint pairs already needs at least \(N/2\) simple terms per end. Kill this test if the target is an exact differential. For \(d\log Z\) its exterior derivative is zero. Failed for that scalar target, open for non-exact intermediate currents.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Transported all shorter-span terms to the ends of an alternating sum, then differentiated its other three spatial links. Outcome: PROVED (132)–(134). Contraction with the normal kills every interior insertion but adds the two end projections with equal sign. No inverse of a face matrix is needed. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
