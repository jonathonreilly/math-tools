---
name: Digit pruning through a cross ratio
does: Bounds the intersection of a regular digit set with a projectively transformed subfield branching rule.
use_when: At every first differing digit, the allowed levels or leading coefficients are restricted after a fractional linear change.
kind: multiscale
field: Ultrametric projection theory
status: proved
checked: CHECKED by Codex with the exact two-point difference, independently of the Taylor cutoff.
source: https://hexagonmath.org/2612.07632v2 §§5.1–5.2, equations (5.1)–(5.7), pp. 29–31
found: 2026-12-28
---

## Statement

**PROVED** for the following explicit pair criterion (the tree-to-criterion input is CITED in the paper). Use the \(t\)-valuation \(v\) and leading coefficient \(\mathrm{lc}\) in \(\mathbb F_q((t))\). Take \(m\ge L+2r,\ L\ge6r+6,\ r\ge0\) integers. Let \(C\) consist of length-\(m\) polynomials with digits from \(D\subset\mathbb F_q,\ k=|D|\ge2\), contained in no translate of any nonzero scalar multiple of a proper subfield. Fix integral \(x_1,x_2\) with \(v(x_1-x_2)\le r\), \(M(x)=(x-x_1)/(x-x_2)\). On \(S\subset C\) require \(v(x-x_i)\le r\). Put \(a=\lceil L/2\rceil+r\). In each occupied depth-\(a\) ball choose \(x_0\in S\) there. For every distinct pair \(x,z\) there in \(S\), put \(y=(M(x)-M(z))/M(x_0)\). If \(j=v(y)<L\), require \(d\mid j\) and \(\gamma^{-j/d}\mathrm{lc}(y)\in E\), with \(d\ge1,\gamma\in\mathbb F_q^\times\), subfield \(E\), and \(d>1\) or \(E\) proper. Then, for \(W=\lfloor L/2\rfloor-3r\),
\[
|S|\le k^m(1-1/k)^{(W-1)/2}.
\]

## Why it works

**CHECKED.** The exact difference quotient is
\[
\frac{y}{x-z}=\frac{x_1-x_2}{(x-x_2)(z-x_2)M(x_0)} .
\]
All factors have fixed valuation and leading coefficient on this ball. The shift \(s=v(x_1-x_2)-v(x_0-x_1)-v(x_0-x_2)\) lies in \([-r,r]\) by the ultrametric inequality. At first difference \(i\in[a+r,L-r)\), \(j=i+s<L\). For \(d>1\) at least \(\lfloor W/2\rfloor\) levels permit only one child. For \(d=1\) subtract a surviving reference digit from all children of each prefix. The differences lie in one scaled proper subfield, leaving at most \(k-1\) children. Multiply level bounds and sum over prefixes.

## Limits

**CHECKED.** The two-point argument needs less depth for leading digits than the paper's simultaneous affine congruence modulo \(t^L\). It does not supply that stronger congruence. A subfield alphabet can lose no digits. The full incidence, projection and Hausdorff implications and the external Lean files were not verified.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No use seen. Real compact groups have no such valuation filtration. For the Furstenberg set problem over local fields this targets exceptional slope sets, with the first test being subfield concentration.
