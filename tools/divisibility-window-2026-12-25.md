---
name: Exact products and squares from cubic bounds
does: Turn local cubic envelopes or a shared unbounded family of budgets into affine divisibility tests for exact arithmetic.
use_when: The available operations are linear except for divisibility and there is no direct product guard.
kind: logic
field: Parametric timed automata
status: proved
checked: CHECKED by Codex on the new shifted products by gcd and error bounds. CITED earlier square check by the library reader.
source: https://arxiv.org/abs/2612.39773 §5.1 p. 10 and Lemma 7 in §5 | Growth bound https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000192-word-equations-length-undecidable/tex/squares.tex#L15-L39 | Square lemma https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000192-word-equations-length-undecidable/tex/squares.tex#L61-L84 | Word divisibility https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000192-word-equations-length-undecidable/tex/equations.tex#L5-L18
found: 2026-12-26
---

## Statement

**Shared budget.** PROVED. Assume available pairs of positive integers \((T,L)\) have unbounded \(L/T\) and always \(L\le C T^3\) for a fixed positive integer \(C\). For nonnegative integer gates \(xy=z\), share one such pair, constrain \(x,y\le T\), introduce one nonnegative \(z'\) per gate with \(z'+z\le L\). For \((U,w)=(T,z'),(T+x,z'+z)\) require
\[
 1+hU\mid hw+y,\qquad h\in\{6C,12C,18C\}.
\]
The tests imply all products. Conversely every finite correct assignment admits these witnesses.

**Local envelope (earlier entry).** CITED · Earlier source. Let \(B(u,v)\) on integers \(u\ge1,v\ge0\) hold whenever \(v\le u^2\) and imply \(v\le3\cdot10^{12}u^3\). For \(u\ge K=2\cdot10^{13}\),
\[
v=u^2\quad\Longleftrightarrow\quad B(u,v)\ \land\
(u+j)\mid(v+ju)\quad(0\le j\le3).
\]
The note supplies \(B\) with nine constrained triples. The exact shape inside the interval of uncertainty does not matter.

## Why it works

CHECKED. Each modulus is coprime to \(h\) and divides \(w-Uy\). For two moduli a common divisor must divide the difference of their indices in \(1+6CiU\), hence divide 1 or 2. They are odd. Their product exceeds \(CU^3\), while both \(w\) and \(Uy\) lie between zero and \(CU^3\). Subtract the two forced equations. Conversely take \(L/T\) and \(T\) above twice every operand, possible since \(L/T\le CT^2\), and use \(z'=Ty\).

CITED · Earlier library check. The quotients \(q_j=u+(v-u^2)/(u+j)\) are integers. Their alternating third difference is
\[
q_0-3q_1+3q_2-q_3=6(v-u^2)/[u(u+1)(u+2)(u+3)].
\]
The numerator has absolute value at most \(1.8\cdot10^{13}u^3<u^4\). Thus the integer is zero. For small \(u\) impose \(2v=(K+2u)^2-2(K+u)^2+K^2\) using only large square arguments. Polarization now defines multiplication.

CITED · Earlier source. A regular word implementation of \(u\mid v\) uses distinct letters \(a,b\) and equations \(aXZ_1=Z_1aY,\ Z_2 bY=bXZ_2\), with \(|X|=u-1,\ |Z_1|=|Z_2|=v\). Both common words have period \(u\). Their letters at offset \(v\) differ, while the initial length-\(u\) blocks differ only at zero. Hence \(v\bmod u=0\). For the converse use \(Y=X\) and powers of the two initial blocks.

## Limits

The shared growth witness is substantive. In the paper a finite set of orbit probes excludes large normalized residuals after undoing common rounds of cuts. The probe tables and their realization by clocks are not checked here. Without a proved cubic ceiling simultaneous congruences allow wrong products.

CITED · Earlier library check. With no upper envelope take \(v=u^2+u(u+1)(u+2)(u+3)\). All four divisibilities survive. For a bound \(Cu^d\) with fixed \(d\ge2\), taking \(d+1\) consecutive quotients uses the same identity with numerator \(d!(v-u^2)\), by differencing reciprocals.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No visible use for a trace estimate.

- Yang–Mills (2026-12-22) · ARGUED, no use seen. Nothing forces a difference of log partition functions onto an integer lattice.
