---
name: Filling interior holes by two summands
does: Turns asymptotically full graded supports into exact interior containment and simultaneous jets.
use_when: Dimension asymptotics leave room for sparse but strategically placed holes in a diagram.
kind: local-to-global
field: Semigroups and interpolation
status: proved
checked: Codex checked the finite hole count, the translation and the strict interpolation threshold by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Maximal-Multipoint-Seshadri-Constants-in-Higher-Dimensions-October-5-2026/main.pdf §5 and §6.1 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Maximal-multipoint-Seshadri-constants-in-positive-characteristic-October-5-2026/seshadri-positive-characteristic.pdf §5, filling and interpolation
found: 2026-12-26
---

## Statement

**PROVED.** Let $P\subset\mathbb R^n$ be compact convex with interior and $F_k\subset kP\cap\mathbb Z^n$ for all $k\ge1$. Assume $F_i+F_j\subset F_{i+j}$ and $|F_k|=\operatorname{vol}(P)k^n+o(k^n)$. Every compact $K\subset\operatorname{int}P$ satisfies $kK\cap\mathbb Z^n\subset F_k$ for all sufficiently large $k$.

For $n\ge2$, $r\ge1$ integral, $w>0$ and $P=\{(x,y)\ge0:\sum x_i+y/r\le w\}$, any $0<\theta<w$ gives, for large $k$, simultaneous jets through $\lfloor k\theta\rfloor$ by the $F_k$ monomials at $(1,\ldots,1,c_i)$ for any $r$ distinct nonzero field elements. The interpolation works in every characteristic.

## Why it works

**CHECKED** finite test. Let $h_i$ count holes of $F_i$ in $iP$. For $z\in K$, $kz$ integral, choose $i+j=k$, $i,j>0$, and a closed ball of radius $\delta$ about $z$ in $P$. If the ball about $iz$ of radius $\delta\min(i,j)$ contains more than $h_i+h_j$ lattice points, one of them $u$ survives both tests $u\in F_i$, $kz-u\in F_j$ by injectivity of reflection. Nearly equal halves give uniformly $\gtrsim k^n$ choices against $o(k^n)$ holes.

Choose $\theta/w<\lambda<1$. Translate $k\lambda P$ by a lattice vector near $ka$ for a small positive interior shift $a$ with $a+\lambda P\subset\operatorname{int}P$. The translation is a unit on the torus. For $m=\lfloor k\theta\rfloor$ and $|\alpha|\le m$, interpolate the coefficient of $(x-1)^\alpha$ modulo all $(y-c_i)^{m+1-|\alpha|}$ by a polynomial of degree $<r(m+1-|\alpha|)$. Expansion fits because $m+1\le k\lambda w$.

## Limits

No boundary conclusion. A fixed missing congruence class violates full density. The proof needs neither finite generation nor rational facets. I did not audit all global algebraic geometry used to supply the supports.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, failed for trace control.** Even completely filled representation support allows arbitrarily small or large relative weights. A counting theorem supplies no trace bound.
- Okounkov semigroups (2026-12-26) — **ARGUED, untested.** For a proposed normality argument test lattice index and boundary holes first.

