---
name: Quadratic level selection in a moving normal space
does: Constructs a no-return witness even when admissible level scales shrink with the base point.
use_when: The normal dynamics is a gradient plus a linear-size error and available level slopes vary along the path.
kind: rigidity
field: Definable gradient dynamics
status: proved
checked: Codex checked the positive Lipschitz minorant, derivative budget and strict crossing. The generic slope lemmas are taken from the paper.
source: https://arxiv.org/pdf/2612.33902 §2.4 Lemmas 2.55–2.58, especially equations (2.180)–(2.188) pp. 46–48
found: 2026-12-22
---

## Statement

PROVED — Work in one o-minimal expansion of the real field. Let \(U\subset\mathbb R^m\) be open definable, \(D\subset U\times\mathbb R^k\) open definable containing \(U\times\{0\}\), \(k\ge1\), \(G:D\to\mathbb R\) definable \(C^1\), \(G(b,0)=0\), and \(V,K:U\to[1,\infty)\) continuous definable. There are open definable \(W\subset U\), \(\dim(U\setminus W)<m\), and continuous definable \(\rho:W\to(0,\infty)\) such that every \(C^1\) path \((B,n)\) on a compact interval in \(D\) satisfying
\[
 B\in W,\quad |n|<\rho(B),\quad |B'|\le V(B),\quad
 |n'+\nabla_yG(B,n)|\le K(B)|n|
\]
has convex zero set for \(n\). The path itself need not be definable.

## Why it works

PROVED inputs from Lemmas 2.55–2.56 — After discarding lower-dimensional base sets, for small \(y\), \(p=\nabla_yG(b,y)\), there are continuous positive \(H,\kappa\), \(\kappa\le1\), giving
\[
 V\|D_bG\|\le |p|^2/4+H|y|^2,\qquad
 L=H+2K^2+V+4+2K.
\]
For each \(0<a<\kappa(b)\), at sufficiently small nonzero \(y\) the level \(G(b,y)=-|y|^2/a\) has \(|p|^2\ge16L|y|^2/a^2\). The radius may depend on \(a,b\).

CHECKED — On this open base \(E\) choose \(\alpha(b)=\frac12\inf_{z\in E}(\kappa(z)+|z-b|)\). Nearby points have \(\kappa(z)\ge\kappa(b)/2\) and far ones pay distance, so \(0<\alpha\le\kappa/2\). Triangle inequality gives Lipschitz constant \(1/2\). On open cells where \(q=1/\alpha\) is \(C^1\), \(\|Dq\|\le q^2\). Definable choice and cell decomposition give the continuous radius after restricting the base again.

Set \(w=G(B,n)+q(B)|n|^2\), \(r=|n|\). The chain rule gives
\[
 w'\le-3|p|^2/4+(H+Vq^2+2qK)r^2+(K+2q)r|p|
 \le-|p|^2/8-|n'|^2/16+Lq^2r^2.
\]
The two products each spend \(|p|^2/4\), and \(|n'|^2\le2|p|^2+2K^2r^2\). Thus \(w'<0\) on \(w=0,r>0\). On a short interval of length \(h\) with a zero at either end, \(\int r^2\le(h^2/2)\int |n'|^2\). Compactness bounds \(Lq^2\), so a nonconstant excursion starts with \(w<0\) and ends with \(w>0\). This contradicts strict downward crossing.

## Limits

The exceptional base set matters. With \(G(b,y)=by\) one cannot have the first bound at \(b=0\) for arbitrarily small nonzero \(y\), since \(|y|\) cannot be absorbed by \(H y^2\). No uniform tube across the discarded set follows. I did not reprove the o-minimal slope lemmas.

## Tried on

- Yang–Mills (2026-12-22) — No direct use seen. At each finite lattice size even a definable coupling curve would need a normal gradient representation with a tube and slope constants controlled through refinement. A shrinking tube can miss the whole crossover.
