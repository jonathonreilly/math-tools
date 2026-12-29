---
name: Concavity under implicit depletion
does: Preserve a nonpositive log curvature when the output depletes several inputs simultaneously.
use_when: An observed response solves a scalar feedback law and curvature is used to exclude a model.
kind: bound
field: Electrochemical kinetics
status: proved
checked: CHECKED by twice differentiating the implicit identity by hand.
source: https://doi.org/10.5281/zenodo.25652166 §13, p. 39, III.A3 and III.A3′, (80)–(81)
found: 2026-12-26
---

## Statement

PROVED. Let \(G(x,s)\) be \(C^2\) near a solution of
\(y=G(x,s),\ s_i=c_i+\log(1-e^y/L_i)\), with constants \(L_i>e^y>0\). If \(g_i=G_{s_i}\ge0\) and \(D^2G\preceq0\), the local branch has
\[
 y''=\frac{D^2G[v,v]-(y')^2\sum_i g_i r_i(1+r_i)}
 {1+\sum_i g_i r_i}\le0,\quad r_i=\frac{e^y}{L_i-e^y},\quad v=(1,-y'r).
\]
This includes \(G(z)=\log(1-e^{-a\cdot z})-\log\sum_j b_j e^{-M_j\cdot z}\) on \(a\cdot z>0\) with a finite nonempty sum and \(b_j>0\), wherever the input signs hold. Its Hessian is minus the covariance of the tilted \(M_j\) minus \(aa^\top e^{a\cdot z}/(e^{a\cdot z}-1)^2\).

## Why it works

CHECKED. The implicit derivative denominator is at least one. Differentiate along the branch with \(s_i'=-r_i y'\), then \(r_i'=r_i(1+r_i)y'\). Moving the \(y''\) terms to one side leaves a second loss of definite sign. Thus positive curvature can exclude the whole family without estimating its parameters.

## Limits

Variable ceilings or negative input responses invalidate the sign argument. The test does not identify a unique alternative mechanism. No experimental or Lean replay.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use seen. The second derivative of the box difference subtracts two variances. Reject an application unless it supplies a common concave kernel and the monotone feedback law.
