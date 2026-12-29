---
name: Amplify a fractional moment reversal by a controlled tensor power
does: Produces unbounded entropy change from a single positive difference between a cross moment and a diagonal moment.
use_when: An integer replica inequality is being extrapolated to fractional powers.
kind: counterexample
field: Quantum information
status: proved
checked: CHECKED by Codex for the sign via the cosine remainder and the tensor amplification for binary control. No numerical tests used.
source: https://doi.org/10.5281/zenodo.25652871 §3.2 pp. 7–8 Lemma 4 and Theorem 2(2b)
found: 2026-12-26
---

## Statement

PROVED. Fix noninteger \(\alpha>1\), \(m=\lceil\alpha\rceil\), \(L=2m\). Write \(W\) for all phase-free tensor Paulis on \(L\) qubits (products of \(X^aZ^b\)), \(C\) for the diagonal sign \((-1)^{x_1x_2}\). Normalize the vector with weights 1 on the zero and all-ones bitstrings, \(\sqrt\epsilon\) on the \(L\) unit vectors and zero elsewhere to get \(\phi\). For all sufficiently small \(\epsilon>0\),
\[
A_1>A_0,\qquad A_j=2^{-L}\sum_W|\langle\phi,WC^j\phi\rangle|^{2\alpha}.
\]
For \(B\ge1\) use the equal coherent superposition with branches \(|0\rangle\phi^{\otimes B}\) and \(|1\rangle(C\phi)^{\otimes B}\). Undo \(C^{\otimes B}\) on branch one. The increase of \((1-\alpha)^{-1}\log P_\alpha\), with \(P_\alpha\) defined by the diagonal average on all qubits, is at least \([B\log(A_1/A_0)-2\alpha\log 2]/(\alpha-1)\).

## Why it works

PROVED. Nonzero shifts pair up under phase relabeling because each nonzero support difference identifies one unordered pair. At zero shift only the all-ones sign changes. Put \(\beta=2\alpha\) and \(\mathcal D f=\sum_{k=0}^L(-1)^k\binom Lk f(L-2k)\). Then
\[
2^L(2+L\epsilon)^\beta(A_1-A_0)
=\epsilon^\beta\mathcal D |x|^\beta-\mathcal D(2+\epsilon x)^\beta.
\]
CHECKED. The smooth term is \(O(\epsilon^L)\). Integrate cosine minus its Taylor polynomial through order \(L-2\) against \(t^{-1-\beta}\) on the positive axis with argument \(xt\). This gives a constant times \(|x|^\beta\) of sign \((-1)^m\) by \(L-2\) integrations by parts reducing to cosine minus one. The difference kills the polynomial and yields \((-1)^m2^L\sin^L t\), so the cusp coefficient is strictly positive. The control \(X,XZ\) terms combine via the parallelogram law and convexity to retain at least \(2^{-2\alpha}A_1^B\) before undoing. Afterwards the moment is \(A_0^B\).

## Limits

The target size grows with \(B\). The sign mechanism needs \(L-2<\beta<L\). A controlled tensor product is a single controlled operation but has unbounded support.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, no direct use. It falsifies generic inference from integer Weyl moments to fractional moments. A Wilson argument using only a second moment does not make that inference.
