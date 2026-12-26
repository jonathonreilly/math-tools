---
name: Shifting dilation partners along a homotopy
does: Make the multiplicative defect of a stabilized map small by a finite compact correction preserving the original diagonal.
use_when: An approximate representation can be joined to zero and its dilations can be absorbed into an infinite repeat.
kind: construction
field: C*-algebra extensions
status: proved
checked: Codex reconstructed the re-pairing and checked both compression tails by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-trace-cone-classifies-Razak-Jacelon-stabilizations-September-25-2026/The-trace-cone-classifies-Razak-Jacelon-stabilizations-September-25-2026.pdf §7.2, finite correction on the original module, with absorption from §5.2
found: 2026-12-22
---

## Statement

**PROVED** finite step, isolated from its ideal assumptions. Let \(S,H\) be C*-algebras, \(E\) a Hilbert \(H\)-module, \(F\) a finite subset of the unit ball of \(S\), and \(\eta>0\). Suppose \(d_0=0,d_1,\dots,d_k:S\to\mathcal L(E)\) are linear self-adjoint contractions (preserve adjoints), with neighboring values within \(\eta\) on \(F\cup FF\). For \(1\le i\le k\) assume representations
\[
 \Pi_i=\begin{pmatrix}d_i&b_i\\c_i&d'_i\end{pmatrix}
 \quad\text{on }E_i\oplus E'_i,\qquad E_i=E
\]
with compact off-diagonal entries for each argument. Let \(\Theta\) be a diagonal sum of representations on countably many copies of \(E\), including zero slots as needed. Assume a unitary identification of this sum with \(\Theta\oplus\bigoplus_i\Pi_i\) intertwining the representations modulo compact operators on every argument.

For some finite \(N\) one can add a linear adjoint-preserving compact-valued correction to \(d_k\oplus\Theta_{\le N}\), leaving the first compression \(d_k\) unchanged. The resulting map \(L\) obeys, for \(a,b\in F\),
\[
 \|L(a)\|\le\|a\|+\eta,\qquad
 \|L(ab)-L(a)L(b)\|\le3\eta+2\eta^2.
\]
Here compact means norm limit of finite sums of module rank-one operators.

## Why it works

**CHECKED.** Expand just the repeated part by the given unitary. Keep all the diagonal slots and replace the compact off-diagonals. Pair the original first slot with \(E'_k\), using \(b_k,c_k\), and pair \(E_{i+1}\) with \(E'_i\) using \(b_i,c_i\) for \(i<k\). Leave \(E_1\) by itself. Each pair is now exactly \(\Pi_i\) except for one diagonal change of size at most \(\eta\) on the tests. The leftover is within \(\eta\) of zero. The norm error is the **maximum** of these changes. Pull back. The difference \(K\) from the initial infinite map is compact-valued. No difference \(d_{i+1}-d_i\) had to be compact.

Distance to a representation on \(F\cup FF\) costs at most \(\eta+\eta(1+\eta)+\eta\) in the product test. Compress by \(P\) onto the first slot and a long finite initial segment of the repeat. It reduces the uncorrected map. The only extra product term is \(PK(a)(1-P)K(b)P\), costing at most \(\eta^2\) since compactness controls both tails simultaneously on \(F\).

**PROVED** application. The cone \(C_0((0,1])\otimes P_0\) has a path obtained by evaluating at \(ts\) instead of \(s\), from zero to the identity. The paper localizes the defects to a hereditary algebra and uses a second small model to retain support. **CITED** ideal-related absorption supplies the unitary under separate nuclearity and ideal conditions. I did not reprove it.

## Limits

Finite correction preserves one compression. Positivity, a trace bound on the added slots and a uniform choice of \(N\) across a varying family do not follow. An arbitrary truncation incurs two additional cross terms if it fails to reduce the baseline.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), untested.** For a finite list of blocked observables, first measure leakage on both sides of a truncation reducing a reference representation. A one-sided bound gives no quadratic gain. Even success leaves an uncontrolled number of thermal states in the dilation, so I would not prioritize this for the pressure bound.
- **ARGUED — lifting cone maps (2026-12-22), worked in §7.** This corrects products while permitting small added corners. It would fail for a path whose successive representations need incompatible absorbers.
