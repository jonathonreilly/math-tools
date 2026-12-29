---
name: Effective path length of a branching tree
does: Converts the Perron equation into addition along edges and a convex moment comparison at branches.
use_when: A Green matrix counts common ancestors and a bound should retain total depth.
kind: bound
field: Spectral graph theory
status: proved
checked: CHECKED by Codex via edge differences, the differential comparison and weighted Jensen.
source: https://hexagonmath.org/2612.07629v1 Lemmas 5–7, pp. 3–5
found: 2026-12-28
---

## Statement

**PROVED.** Take a finite rooted tree with at least two vertices. Let \(M_{uv}\) count shared vertices of the two paths to the root, including the root. Write \(1/\rho(M)=2-2\cos\theta\), \(0<\theta<\pi/3\), \(t=\tan(\theta/2),\ b=\pi/(2\theta)-1/2,\ F(x)=\tan((x+1/2)\theta)-t,\ G(x)=F(x)/x\) for \(0<x<b\), and \(F(0)=0\). Assign \(q=0\) at leaves and \(F(q_v)=\sum_{c\text{ child}}F(q_c+1)\), \(0\le q_v<b\). Then \(q_v+1<b\) off the root, with equality at the root. In each descendant tree with \(e>0\) edges let \(m\) sum \(2d-1\) over nonroot vertices at local depth \(d\). Then \(m/e<b\) and \(F(q_v)\ge eG(m/e)\), with equality precisely for equal-length disjoint arms from \(v\).

## Why it works

**CHECKED.** Subtract the parent Perron equation from the child equation. For the positive vector \(f\), the difference in \(f\) equals the subtree sum divided by \(\rho\). Thus \(A_v=\sum_c(f_c/f_v-1)\) obeys \(1-1/\rho-A_v=f_{\rm parent}/f_v\), zero at the root. Set \(A_v=\sin\theta\,F(q_v)\). The ratio becomes \(\cos((q_v+3/2)\theta)/\cos((q_v+1/2)\theta)\), giving the recursion.

Grow a parent edge continuously. Put \(E=e+x,\ y=(m+2ex+x^2)/E,\ H=EG(y)\). Since \(m\le e^2\) (the sorted depths are at most \(1,\ldots,e\)), \(E\ge y\). Then
\[
H'=G(y)+(2E-y)G'(y)\le\theta[1+(H+t)^2].
\]
Equality holds at \(E=y\). At fixed \(y\) the right side grows faster in \(E\) since \(G'/G=\theta(F+t)+\theta\cot(y\theta)-1/y<\theta(F+t)\). Thus \((F^{-1}H)'\le1\), so a branch starting below its effective length stays below and cannot reach the pole. A leaf contributes a unit branch directly. Combine branches by Jensen with weights their edge counts. Strict convexity follows by averaging \(F'(sx)\) for \(0\le s\le1\) to obtain \(G(x)\).

## Limits

**CHECKED.** Equality on growth forces a path and equality at a junction forces equal arm lengths. The later optimization of universal constants was not checked. Cycles destroy the subtree subtraction.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No direct use. A tree of reflection boxes would need independent branches and this precise inverse difference equation. Shared faces break the first condition.
