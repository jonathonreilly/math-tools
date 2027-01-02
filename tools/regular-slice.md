---
name: Testing a singular trace by a regular slice
does: Compute parity of a comparison through singular maps using only the clean diagonal and transverse off-diagonal coincidences.
use_when: The swept map is singular but there is a closed slice avoiding its rank drops and choosing one sheet of each double pair.
kind: counterexample
field: Differential topology
status: proved
checked: Codex checked the rank count, the two angles and transversality at a regular value.
source: [Triple cup products and isotopy of product tori in symmetric products of surfaces](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.48/symmetric-product-tori.pdf) · §8 Proposition 8.2 pp. 21–23, equations (12)–(13)
found: 2026-12-29
---

## Statement

PROVED application of the following mod-two calculation. Let $F:N^5\to Y^9$ be smooth between closed smooth manifolds and $A^4\subset N$ a closed embedded hypersurface. Suppose $F$ is immersive near $A$ and all coincidences $F(a)=F(n)$ for $a\in A,n\ne a$ are transverse for $(F|_A,F)$ and finite in number $m$. Then
$$F_*[A]\cdot F_*[N]=m+\langle w_4(F^*TY-TN),[A]\rangle\pmod2.$$
Only immersion near the test slice is required.

## Why it works

CHECKED. In $A\times N$ pull back the diagonal. Along the graph of inclusion the difference derivative has image $dF(TN)$ since $TA\subset TN$. Its rank is five, so the excess bundle is the quotient of rank four. A generic normal displacement counts its mod-two Euler class. The isolated pairs contribute one each. Compactness prevents other terms.

PROVED model. Over $x\in T^3$ interpolate $(\cos t)e_1+(\sin t)w$ with $w=(1-s)e_2+s v(x)$ and $v:T^3\to S^3\subset e_1^\perp$ transverse to $-e_2$. Retain $x,s$ in the target. Distinct angles coincide exactly at $w=0$, hence $s=1/2$, $v=-e_2$, with angles $t,-t$. Slice at $0<t<\pi$ using a meridian map extended over the return isotopy. The $w$ derivative in $(x,s)$ is onto, and the other angle supplies the cosine direction. Each such zero contributes once. Rank drops at the excluded angles do not enter the computation.

## Limits

A slice meeting both sheets can count a pair twice. The diagonal correction needs evaluation and may cancel the obstruction. I did not check the preceding frame-class computation or the global characteristic-class vanishing.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no use seen. A mod-two obstruction cannot alone bound the relative weights of competing sectors.
