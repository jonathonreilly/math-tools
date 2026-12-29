---
name: Ribbon test by two group-like square roots
does: Reduces ribbon existence for a quantum double to data in the original Hopf algebra and its dual.
use_when: The distinguished integrals are computable but solving for a central invertible element in the double is expensive.
kind: algebraic
field: Finite-dimensional Hopf algebras
status: proved
checked: Codex checked the hit-action order, pivotal reconstruction and group-algebra case.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/drinfeld-double.html §§2 and 7, DY 2.19–2.22
found: 2026-12-28
---

## Statement

**PROVED** Kauffman–Radford criterion in DY 2.22. Let $H$ be finite dimensional over a field with antipode $S$. Use $D=H^{*\mathrm{cop}}\bowtie H$ with $R=\sum_i(1\otimes e_i)\otimes(e^i\otimes1)$ for dual bases. With nonzero left integral $\Lambda$ and nonzero right integral form $\varphi$, set $\Lambda h=\alpha(h)\Lambda$ and $\sum h_1\varphi(h_2)=\varphi(h)g$. Here $h\Lambda=\varepsilon(h)\Lambda$ and $\sum\varphi(h_1)h_2=\varphi(h)1$.

There is a ribbon element iff there exist a group-like $l\in H$ and a unital character $\beta:H\to k$ with $l^2=g$, $\beta*\beta=\alpha$ (convolution), and
$$
S^2(h)=l\left(\sum\beta(S h_1) h_2\beta(h_3)\right)l^{-1}
$$
for all $h$. With $u=\sum S_D(R'')R'$ the element is $v=(\beta\otimes l)^{-1}u$.

## Why it works

**CITED** factorizability and the integral calculation give $uS_D(u)^{-1}=\alpha\otimes g$. A ribbon element yields a group-like pivot $G=uv^{-1}$ whose square is this element. Its group-like factors commute. Conjugating by the form factor inverts the winding map from moving it to the left across $h$, giving the displayed order. DY 2.21 allows pivotality to be tested on $H$.

**CHECKED** conversely $G$ and $u$ implement the same automorphism $S_D^2$, so $G^{-1}u$ is central and they commute. The square identity gives $S_D(u)=G^{-2}u$, hence $S_D(v)=v$ and $v^2=uS_D(u)$. The group-like coproduct gives $\Delta(v)R_{21}R=v\otimes v$ and counit one.

## Limits

The roots alone do not check centrality. For a finite group algebra take the sum of group elements and the identity coefficient functional. They give $g=1,\alpha=\varepsilon$, and $l=1,\beta=\varepsilon$ work since inversion squares to the identity. I did not check the general integral computation or DY 2.21.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, no use seen.** The test concerns finite-dimensional Hopf doubles and yields no bound on a transfer operator.
