---
name: Removing meridian poles before restricting to a cyclic module
does: Show a rational boundary operator acts integrally on a cyclic submodule by checking divisibility in the ambient module and saturation of the quotient.
use_when: A difference operator has an apparent pole and identities are easier on the full space than on the orbit of one state.
kind: algebraic
field: Skein modules and double affine Hecke algebras
status: proved
checked: Codex checked the restriction argument, the specialization sign and a nonsaturated example. The plat calculation and freeness results were not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/berest-samuelson-daha-skein.html §§3, 5–6, BG 3.9, 3.19, 2.40 and the displayed torus-knot identity
found: 2026-12-28
---

## Statement

**CITED** calculation used to prove BG 3.9. For \(A\in\mathbb C^\times\) of infinite multiplicative order and \(K=T(2,2p+1)\), \(p\in\mathbb Z\), take the complex Kauffman bracket module \(S\) of its complement. Use the standard zero-framed boundary action, with \(x\) the meridian, \(z_\pm\) the primitive curves of slopes \((1,\pm1)\) in meridian-longitude coordinates. Set
\[
D=A^2+A^{-2}+2-x^2,\qquad B=(A^{-1}-A)x+A^2z_+-A^{-2}z_- .
\]
For every \(w\in S\) there is \(u\in S\) with \(Du=Bw\). **PROVED** in the reduction of §6, this solvability persists on the submodule generated from the empty link by boundary operators.

**CHECKED** transferable form. Let \(N\subset S\) be modules over \(k[x]\), \(D\in k[x]\), \(B\) a \(k\)-linear operator preserving \(N\). If \(BS\subseteq DS\) and \(D\) acts injectively on \(S/N\), then \(BN\subseteq DN\). If \(D\) also acts injectively on \(N\), the divided action there is unique. No commutation of \(B\) and \(x\) is required.

## Why it works

**CHECKED.** Solve upstairs. For \(w\in N\), the class of any solution \(u\) in \(S/N\) is killed by \(D\), hence zero. Uniqueness makes the choice linear. Formally at \(A=\pm1\) one has \(D=4-x^2\) and \(B=z_+-z_-\), so \(u'=-u\) gives \((x^2-4)u'=(z_+-z_-)w\). The infinite-order hypothesis does not specialize automatically. **CITED** BG 2.40 supplies this latter divisibility independently for two-bridge knots. The trace quotient lives on the knot character space. Projection onto boundary characters can lose regularity.

## Limits

Finite generation alone does not give saturation. Take \(S=k[x]\), \(N=xS\), \(D=x\), \(Bf=xf'\). Then \(Bx=x\notin xN\). The source uses extra skein structure at infinite order. The generic two-bridge deformation remains conjectural in §3.

## Tried on

- **CHECKED — Yang–Mills (2026-12-28), failed for independent loops.** Take diagonal SU(2) holonomies of angles \(\theta,\varphi\). The trace difference divided by \(x^2-4\) is \(\sin\varphi/\sin\theta\), unbounded as \(\theta\to0\) at fixed noncentral \(\varphi\). Even commutation cannot replace the knot relation.
- **ARGUED — Berest–Samuelson conjecture (2026-12-28), open in the paper.** Test the numerator on the module modulo the denominator before constructing an entire deformed action. A nonzero class kills that proposed lift.
