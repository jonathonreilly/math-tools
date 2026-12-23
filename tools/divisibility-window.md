---
name: Exact squaring from a loose polynomial bound
does: Turns a coarse cubic envelope and four allowed divisibility tests into the exact graph of squaring.
use_when: The language permits affine forms and divisibility but cannot directly compare products.
kind: logic
field: Diophantine definability
status: proved
checked: Reader checked the signed third difference, threshold and extension to small inputs. No verification of all nine word witnesses.
source: Growth bound https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000192-word-equations-length-undecidable/tex/squares.tex#L15-L39 | Square lemma https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000192-word-equations-length-undecidable/tex/squares.tex#L61-L84 | Word divisibility https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000192-word-equations-length-undecidable/tex/equations.tex#L5-L18
found: 2026-12-22
---

## Statement

PROVED · Let \(B(u,v)\) on integers \(u\ge1,v\ge0\) hold whenever \(v\le u^2\) and imply \(v\le3\cdot10^{12}u^3\). For \(u\ge K=2\cdot10^{13}\),
\[
v=u^2\quad\Longleftrightarrow\quad B(u,v)\ \land\
(u+j)\mid(v+ju)\quad(0\le j\le3).
\]
The note supplies \(B\) with nine constrained triples. The exact shape inside the interval of uncertainty does not matter.

## Why it works

CHECKED · The quotients \(q_j=u+(v-u^2)/(u+j)\) are integers. Their alternating third difference is
\[
q_0-3q_1+3q_2-q_3=6(v-u^2)/[u(u+1)(u+2)(u+3)].
\]
The numerator has absolute value at most \(1.8\cdot10^{13}u^3<u^4\). Thus the integer is zero. For small \(u\) impose \(2v=(K+2u)^2-2(K+u)^2+K^2\) using only large square arguments. Polarization now defines multiplication.

PROVED · A regular word implementation of \(u\mid v\) uses distinct letters \(a,b\) and equations \(aXZ_1=Z_1aY,\ Z_2 bY=bXZ_2\), with \(|X|=u-1,\ |Z_1|=|Z_2|=v\). Both common words have period \(u\). Their letters at offset \(v\) differ, while the initial length-\(u\) blocks differ only at zero. Hence \(v\bmod u=0\). For the converse use \(Y=X\) and powers of the two initial blocks.

## Limits

CHECKED · With no upper envelope take \(v=u^2+u(u+1)(u+2)(u+3)\). All four divisibilities survive. For a bound \(Cu^d\) with fixed \(d\ge2\), taking \(d+1\) consecutive quotients uses the same identity with numerator \(d!(v-u^2)\), by differencing reciprocals.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no use seen. Nothing forces a difference of log partition functions onto an integer lattice.
