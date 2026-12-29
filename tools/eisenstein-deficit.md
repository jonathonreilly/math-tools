---
name: Counting signed sumsets by triangular fibers
does: Count all fixed-sign sums in a finite Eisenstein quotient and obtain concavity in the sign split.
use_when: The plane lift is a hexagon and collisions occur first at nearest lattice translates.
kind: counting
field: Additive combinatorics
status: proved
checked: Codex checked the lifting inequalities, fiber cutoff, triangle correction and convexity by hand.
source: https://doi.org/10.5281/zenodo.25646606 §§2–4, pp. 2–5, Theorems 1 and 3
found: 2026-12-26
---

## Statement

PROVED. Let \(\rho=e^{\pi i/3}\), integers \(a\ge b\ge0,\ a>0\), and \(R=\{0,1,-\rho,\rho^2\}\) in \(\mathbb Z[\rho]/(a+b\rho)\). For \(p,q\ge0\) integers allow repetitions. Put \(k=p+q,\ s=a+b,\ M=a^2+ab+b^2,\ A=p+2q,\ B=2p+q,\ \eta=1_{3\mid a-b}\), and
\[
 D(n)=3\binom{\max(n,0)}2+\eta\,1_{n\ge1}.
\]
If \(3k<a+s\), then \(|pR-qR|=1+3k(k+1)/2+3pq\). Otherwise
\[
 |pR-qR|=M-\sum_{c\in(a,s)}(D(c-A)+D(c-B))
\]
with both terms retained when \(a=s\). The count is symmetric and discretely concave in \(p\) at fixed \(k\).

## Why it works

CHECKED. Write a lift as \(u-v\rho\). The three forms \((u+v,u-2v,v-2u)\) lie between \(-B\) and \(A\). For sufficiency use coefficients \((u+t,v+t,t)\) on the three nonzero generators. Shift by minus the median of \(u,v,0\), then reduce any positive or negative excess by shifting all three together. The two extreme form bounds pay the opposite cost.

For \(k<s\), the difference of two lifts in a fiber has each form bounded by \(3k\). Their sum is zero and sum of squares is six times the norm. Dividing the norm by \(M\) gives an integer below four. Two is impossible modulo three, and norm-three steps after multiplication by the modulus have a form of size \(3s\). Only six nearest neighbors remain. Their link is a six-cycle, so each fiber has at most three points. Count points minus edges plus elementary triangles. In form coordinates shifted by \(B\) the sum is \(3B\) and all residues agree modulo three. In the triangle counts cyclic symmetry groups one- and two-bound violations in threes, canceling the corresponding edge corrections. The remaining truncated counts give the formula. For \(k\ge s\), a minimum norm representative in the lattice Voronoi hexagon has all forms bounded by \(s\). Convexity of \(D\) follows from successive slopes \(0,\eta,3,6,\ldots\).

## Limits

The cancellation uses the specific three congruent forms. I did not independently recompute all inclusion-exclusion terms or verify the power-image generalization. Product quotients require a new check.

## Tried on

- Yang–Mills (2026-12-26) ARGUED. No direct use. Counting abelian support misses the sizes and signs of nonabelian representation weights.
