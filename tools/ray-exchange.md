---
name: Closing a braid from ray exchange rules
does: Recover a plat bracket from a fixed-weight orbit of scalar probes with a single alternating sum.
use_when: An intersection pairing is difficult to transport under twists, but simpler probes mix in adjacent pairs.
kind: algebraic
field: Braid closures and vertex models
status: proved
checked: CHECKED by Codex. Derived the gauge change, snake identities and normalization, including negative twists.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/homological-quantum-braid-reps.html — §§7–8, HD 2.114 and 2.121–125. The cup and cap convention below is derived independently.
found: 2026-12-28
---

## Statement

PROVED in outline with CITED ray and vertex identities. CHECKED standalone form with explicit normalization. In a commutative ring take an invertible element $x$, $q=x^4$ and $2n$ strands, $n\ge1$. Connect consecutive pairs at both ends to form a plat. Use $A=x^{-1}$ and call the crossing $A$ times the vertical smoothing plus $A^{-1}$ times the horizontal smoothing positive. Suppose probes $f_J$ on states are indexed by subsets of size $n$ (binary strings of weight $n$). For each invertible positive move, the vector of probe values is updated as follows. Bits $00,11$ at the move are unchanged. For each fixed outside string the two components in order $10,01$ transform by
$$R=\begin{pmatrix}1-q&q\\1&0\end{pmatrix}.$$
At the initial state require a product over adjacent plat pairs of the column $u=(-x^2,x^{-2})^t$, with zero on equal bits. Negative moves use the inverse matrix. After the word take $S$ by contracting with one row $v=(1,-1)$ per plat pair, again zero on equal bits. If $e$ is the signed exponent sum of the word and $\delta=-x^2-x^{-2}$, then
$$x^{-e} S=\delta\langle\mathrm{plat}\rangle$$
for the bracket with one circle valued at one. In this convention multiply by $(-A^3)^{-w}$ for the corresponding $\delta$ times Jones value at $t=x^4$, using the **oriented link writhe** $w$. One need not identify the space of states.

## Why it works

CHECKED. Direct multiplication gives $R^2=(1-q)R+qI$. Rescale coordinate $J$ by $x^{2\sum_{j\in J}j}$. On the two moving bits the new matrix is $I+x^2 E$ with $E=u'v'$, $u'=(-x^2,1)^t,\ v'=(1,-x^{-2})$. Take $E=0$ on equal bits. The transformed column and dual row on a pair starting at $i$ are $x^{2i}u'$ and $x^{-2i}v'$, so endpoint factors cancel. Both straightening contractions of $u',v'$ are identity since the opposite coefficients multiply to one. A closed loop gives $v'u'=\delta$. Thus dividing each transformed generator by $x$ implements the stated skein rule. Its inverse crossing is $xI+x^{-1}E$ by $E^2=\delta E$. This proves the closure formula. The empty word gives $\delta^n$.

CITED. The paper gets the exchange law by transporting vertical-ray intersection probes and recovers segments by differences of rays. This calculation derives sufficient initial and terminal factors without relying on an identification of their lifts or normalizing units.

## Limits

There are $\binom{2n}n$ coordinates. A quadratic relation alone does not give the subset exchange law. At $\delta=0$ keep the identity in the Laurent ring until after canceling the circle factor. I did not check the topological transport, lifts or figure-eight intersections.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct estimate. A proposed two-channel update must fix equal bits and have eigenvalue ratio $-q$ on each mixed pair, with a common parameter for all sites. One incompatible spectator sector kills the reduction. Even exact closure would not bound the alternating sum uniformly.
- Jones unknot detection (2026-12-28) · ARGUED. This gives a test for candidate plat words using all subset probes. Agreement of the final scalar alone cannot reconstruct the word.
