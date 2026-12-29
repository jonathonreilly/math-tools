---
name: Computing a quantum torus fibre by the commutator radical
does: Find the size and uniqueness of a simple representation over a central character from an exponent index.
use_when: Invertible generators commute up to roots of unity and a list of central powers may be incomplete.
kind: algebraic
field: Quantum Teichmüller theory
status: proved
checked: Codex proved the general fibre calculation by conjugation projections and checked the punctured torus index. The general triangulation count and geometric lift were not checked.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/bonahon-liu-quantum-teichmuller-reps.html §§3, 5–6, BT 2.6–7 using BT 2.9 and 2.11–13
found: 2026-12-28
---

## Statement

**CHECKED** algebraic form of the **CITED** index method. Suppose a unital complex algebra has basis \(u_a\) indexed by \(L=\mathbb Z^d\), where \(u_0=1\) and \(u_a u_b=c(a,b)u_{a+b}\) with \(c\) a nonzero scalar normalized two-cocycle. Put
\[
 b(a,x)=c(a,x)/c(x,a),\qquad R=\{a:b(a,L)=1\}.
\]
Assume \([L:R]=h<\infty\). Its centre is spanned by \(u_r,\ r\in R\). At **every** unital complex character of that centre the fibre is \(M_{\sqrt h}(\mathbb C)\). The character must respect the cocycle on \(R\). Thus it determines one simple representation and any automorphism preserving it acts there by an intertwiner unique up to scalar.

**PROVED** application BT 2.6. For an ideal triangulation of a genus \(g\) surface with \(k\ge1\) punctures, \(2g+k>2\), odd \(N\) and \(q^2\) primitive of order \(N\), the Chekhov–Fock torus has \(h=N^{2(3g+k-3)}\), giving dimension \(N^{3g+k-3}\).

## Why it works

**CHECKED.** Conjugation by \(u_x\) is diagonal with eigenvalue \(b(x,a)\). This identifies the centre. One monomial per coset is a free basis over it, so specialization retains exactly \(h\) dimensions. On the fibre the distinct characters of \(L/R\) isolate individual coset components by averaging conjugations. Every nonzero two-sided ideal therefore contains a monomial, hence a unit. Apply the structure theorem for finite-dimensional simple complex algebras, then Schur's lemma.

For a once-punctured torus the alternating exponent matrix has entries \(2\) on a three-cycle and \(-2\) on its reverse. Modulo odd \(N\) its kernel consists of equal triples. Thus \(h=N^2\), and for \(N>1\) prescribing only the three \(N\)-th powers misses the central diagonal monomial.

## Limits

Even orders require recalculating the radical. This gives uniqueness for one torus at a fixed central character. Passing across coordinate changes requires the relevant denominators to act invertibly. The hyperbolic holonomy and cusp signs in §6 are separate inputs.

## Tried on

- **ARGUED — Yang–Mills (2026-12-28), limited diagnostic.** For a single anticommuting electric and magnetic pair with scalar squares the index is four. A transfer operator commuting with both has double multiplicities on such a fibre. Test whether both operators actually preserve the untwisted box. A twist changing boundary conditions is no such symmetry. No decay estimate follows.
