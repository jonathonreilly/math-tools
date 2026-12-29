---
name: Testing extremality by a single left closure
does: Use the basic projection and a normalized left cap to certify trace factorization on a relative commutant.
use_when: A reconstructed tower has a planar description but left and right closures may correspond to different expectations.
kind: algebraic
field: Subfactor planar algebras
status: proved
checked: CHECKED by Codex. Derived the normalization and trace equivalence and a quantitative finite-trace version.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/jones-planar-algebras.html — §4, HT 2.30 and 2.34, §5, HT 3.3 and §6, HT 1.68–70
found: 2026-12-28
---

## Statement

PROVED (HT 1.69) with a CITED extremality criterion. Let $N=T_0\subset M=T_1$ be a finite-index inclusion of type $\mathrm{II}_1$ factors in its Jones tower, $[M:N]=\delta^2$, $\delta>0$. Let $e_1$ implement expectation onto $N$ in $T_2$ with normalized trace $\tau(e_1)=\delta^{-2}$. Put $A=N'\cap T_2$, $B=M'\cap T_2$ and $E:A\to B$ the trace-preserving conditional expectation. Suppose a unital algebra identification of $A$ with the planar two-box space takes $e_1$ to $\delta^{-1}$ times the two-string cup-cap and takes $E$ to $\delta^{-1}$ times left closure with a replacement through strand. Require the latter operation on the cup-cap, before normalization, to give the identity two-box. Then $E(e_1)=\delta^{-2}1$, hence the inclusion is extremal.

## Why it works

CHECKED. Both normalizations are necessary. Closing the cup-cap straightens a strand, leaving two factors $\delta^{-1}$. For $z\in B$,
$$\tau(e_1 z)=\tau(E(e_1)z)=\delta^{-2}\tau(z).$$
Conversely this equality for every $z$ forces the scalar identity by testing with the adjoint of the difference. Indeed for any finite faithful tracial state and any $x\in A$,
$$\sup_{z\in B,\ \|z\|_2\le1}|\tau(xz)-\tau(x)\tau(z)|=\|E(x)-\tau(x)1\|_2.$$
Use trace Cauchy–Schwarz and the normalized adjoint as witness when nonzero. Only the image of $e_1$ is needed for this last test, so a full dictionary of tangles can wait.

## Limits

CITED. The implication from this factorization to extremality uses the basic construction. I did not verify the GNS tower reconstruction or trace preservation for its normalized cap. Right closure drops a level and is a different operation. Extremality alone controls no rate.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED, open as a diagnostic. In a finite tracial approximation to a seam, compute the centered conditional projection of the gluing observable. A nonzero norm rejects exact factorization. This version requires a tracial state and a true conditional expectation. An arbitrary Wilson marginal on a matrix algebra need not be tracial. Persistent multiplicity sectors also defeat a test on only one observable.
