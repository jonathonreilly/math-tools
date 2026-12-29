---
name: Horizontal comparison for Lee–Yang transforms
does: Obtain global tilted Fourier decay and sharp density tails from a real-axis asymptotic.
use_when: The Laplace transform is even with imaginary zeros and growth of order strictly between one and two.
kind: bound
field: Entire functions and statistical mechanics
status: proved
checked: Codex checked the canonical product, all three frequency ranges and the leading inversion by hand.
source: https://doi.org/10.5281/zenodo.25646436 §§23–25, pp. 27–30, Lemmas 24.1–24.3 and Theorem 23.1
found: 2026-12-26
---

## Statement

PROVED. For symmetric real \(X\), let \(Y(z)=E e^{zX}\) be finite for all real \(z\) and zero-free for \(\Re z>0\). Suppose \(\log Y(s)=Ps^q-D+o(1)\) on the positive ray, \(P>0,\ 1<q<2,\ D\in\mathbb R\). Then for all sufficiently large \(s\) and real \(t\),
\[
 |Y(s+it)|/Y(s)\le e^{-ct^2(s+|t|)^{q-2}}.
\]
There is an entire density \(f\). For \(x=qPs^{q-1},\ v=q(q-1)Ps^{q-2}\),
\[
 f(x)\sim e^{-D-(q-1)Ps^q}/\sqrt{2\pi v},\qquad
 P(X\ge x)\sim f(x)/s.
\]
Given \(X\ge x\), \(s(X-x)\) tends in total variation to a unit exponential.

## Why it works

CHECKED. The entire function \(Y(\sqrt w)\) has order below one. Hadamard gives \(Y(z)=\prod_j(1+z^2/\tau_j^2)\). At \(u+it\) each modulus squared is \([u^2+(t-\tau_j)^2][u^2+(t+\tau_j)^2]/\tau_j^4\), increasing with \(u\ge0\). On compact subsets of the right half-plane \(R^{-q}\log Y(Rz)\to Pz^q\) with derivatives by the real-part bound, Borel–Carathéodory and normal families. Near \(t=0\) integrate the second derivative twice. For \(|t|\asymp s\) use \(\Re(1+iu)^q<1\) for \(u\ne0\). Far out slide **right** to \(u=\epsilon|t|\) with \(\Re(\epsilon+i)^q<0\). This works also from \(u=0\).

Under exponential tilt the real transform of \((X-x)/\sqrt v\) tends to the Gaussian one by differencing the real asymptotic. The Fourier majorant after scaling is \(e^{-c'\min(t^2,|t|^q)}\). Invert and undo the tilt. The overshoot density is proportional on \(y\ge0\) to \(e^{-y}\) times the scaled tilted density at \(y/(s\sqrt v)\).

## Limits

A relative pressure asymptotic alone does not fix the exponential prefactor. The paper's higher corrections and model-specific pressure input were not checked.

## Tried on

- Yang–Mills (2026-12-26) ARGUED. No direct use. For the finite-volume Wilson action a bounded observable has at most linear log-transform growth, which already fails the hypotheses.
- Three-dimensional Ising critical distribution (2026-12-26) ARGUED, open in this application. Seek a periodic pressure remainder converging to a constant. A logarithmic correction would change the prefactor.
