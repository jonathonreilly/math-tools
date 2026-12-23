---
name: Exact gradient-square multiplicity along a characteristic factor
does: Reads the order of a squared polynomial gradient along each irreducible factor of the potential.
use_when: A divisibility argument over the complex numbers loses a degree because the normal may be null.
kind: algebraic
field: Polynomial PDE
status: proved
checked: Codex checked the line identity, conjugation step and examples on either side of the reality hypothesis.
source: https://arxiv.org/pdf/2612.33686 §3 Lemma 3.3 pp. 15–16 and equation (3.13) p. 17
found: 2026-12-22
---

## Statement

PROVED — Let \(u\) be a nonconstant real polynomial, \(u=f^jV\) over \(\mathbb C\) with \(f\) irreducible, \(j\ge1,\ f\nmid V\). For \(G=\sum_i(\partial_i u)^2\),
\[
\operatorname{ord}_fG=2j-2+\mathbf1_{f\mid\sum_i(\partial_i f)^2}.
\]
No homogeneity assumption. If all factors of \(G\) divide \(u\), subtraction of degrees gives 2 as the sum of degrees of the distinct characteristic factors plus twice those of the other factors.

## Why it works

Expand \(G/f^{2j-2}\). In the delicate case write \(\nabla f\cdot\nabla f=fh\). One further cancellation beyond the claimed order would force \(jVh+2\nabla f\cdot\nabla V=0\) on \(f=0\). Start at a smooth point \(a\) there with \(V(a)\ne0\), set \(v=\nabla f(a)\). The gradient flow stays on the divisor and has acceleration \(h/2\) times velocity. Thus the whole polynomial line \(Z=a+tv\) lies there and \(\nabla f(Z)=b(t)v\).

CHECKED — \(2D^2f\nabla f=h\nabla f+f\nabla h\) gives \(2b'=h(Z)\) after cancellation of \(b\), since \(b(0)=1\). Hence \((b^j V(Z))'=0\), so both factors are constant. Then \(f\mid h\) by density, forcing \(h=0\) by degree. A real associate of \(f\) is impossible by positivity. Otherwise \(\bar f\mid V\) so it too is constant along the lines. Thus \(f\bar f\mid\nabla f\cdot\nabla\bar f\), impossible by degree and positivity on real points.

## Limits

CHECKED — \(u=x^2+y^2\) gives order one at \(x+iy\). Dropping reality and using \(u=x+iy\) makes \(G=0\) identically. This lemma alone does not exclude additional factors of \(G\).

## Tried on

- Yang–Mills (2026-12-22) — No use seen without an exact polynomial divisibility relation for a blocked action. A single extra gradient factor destroys the degree budget. No continuum estimate tested.
