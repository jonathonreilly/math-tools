---
name: Uniqueness through a single exceptional share
does: Proves uniqueness in a coupled quadratic system even when some scalar response curves turn back.
use_when: Unknown interior shares sum to one and one unknown common scale multiplies each share times its complement.
kind: rigidity
field: Mathematical economics
status: proved
checked: CHECKED by Codex for the exceptional-coordinate inequality and the root parametrization. No Lean replay.
source: https://doi.org/10.5281/zenodo.25652694 v53.41 archive, proofs/open-problems-solved/anthropelos-kardaras-vichos-nash-elasticity/PROOF.md, Steps 1–3
found: 2026-12-26
---

## Statement

PROVED for the source parameters below. CHECKED here with the following more general hypotheses. Let \(i\) range over a finite set with at least two elements, \(a_i,c_i>0\). There is at most one solution with \(T>0,\ 0<s_i<1,\ \sum s_i=1\) of
\[
c_i=a_i s_i+T s_i(1-s_i).
\]
If \(\sum c_i/a_i>1\), such a solution exists iff \(c_i-a_i<\sum_{j\ne i}c_j\) for each \(i\). In the paper's notation \(a_i=2\delta_i,\ c_i=\delta_i b_i\) on the positive branch.

## Why it works

CHECKED. Compare two solutions with \(T\ge T'\), and write \(D_i=s'_i-s_i\). Then
\[
D_i(a_i+T'(1-s_i-s_i'))=(T-T')s_i(1-s_i).
\]
At most one sum of two shares exceeds one. For equal scales this proves equality by summation. Otherwise exactly one bracket is negative, say at 0. Put \(h=(T-T')/T'\), \(G(x,y)=x+xy/(1-x-y)\). For all other indices \(0<D_j<hG(s_j,s'_j)\). With \(A=\sum_{j\ne0}s_j,\ A'=\sum_{j\ne0}s'_j\), \(|D_0|>hG(A,A')\). But \(\sum G(s_j,s'_j)\le G(A,A')\) over those indices by using the common smaller denominator and including all cross terms. This contradicts zero total difference.

For necessity sum the other equations using \(\sum_{j\ne i}s_j^2\le(1-s_i)^2\). For sufficiency put \(t=1/T\) and take the smaller roots of \(x^2-(1+a_it)x+c_it=0\). If all \(c_i\le a_i\), their sum goes from zero to \(\sum c_i/a_i>1\). Otherwise select \(k\) with the earliest positive discriminant zero among \(c_i>a_i\). Parametrize that coordinate by \(s\in(0,1)\) and \(t=s(1-s)/(c_k-a_ks)\). Its maximum is that first zero, so the other smaller roots remain real and continuous. The share sum starts below one and approaches one from above because the other roots are asymptotic to \(c_jt\) and \(\sum_{j\ne k}c_j>c_k-a_k\).

## Limits

Zero shares and infinite-scale solutions require their own rules. The paper specifies a limiting response at infinity. The argument needs a common quadratic factor and strict positivity of the linear terms.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, no use established. Even a unique fixed point of a closed system for a few representation weights would not bound the remaining transfer spectrum. First check exact closure of the simplex equations.
