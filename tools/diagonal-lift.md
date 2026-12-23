---
name: Killing a central lifting obstruction by a conjugate diagonal
does: Splits a central extension over a perfect subgroup that can be copied to two commuting positions and their diagonal.
use_when: An embedding is known only modulo an unwanted central kernel.
kind: algebraic
field: Group extensions
status: proved
checked: Reader reconstructed the argument using lift defects on a set-theoretic section. No verification of the surrounding embedding construction.
source: Embedding theorem, diagonal argument https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000189-two-relators-undecidable/tex/embedding.tex#L18-L35
found: 2026-12-22
---

## Statement

PROVED · Let \(p:L\to B\) be a surjection with central kernel. Suppose \(U\) is perfect and \(i,j:U\to B\) are homomorphisms with commuting images. Suppose \(j\) and \(x\mapsto i(x)j(x)\) are each obtained from \(i\) by conjugation by a fixed element of \(B\). Then \(i\) admits a homomorphic lift through \(p\). If \(i\) is injective so is the lift. CITED · The paper uses the universal central extension and a diagonal construction for perfect groups.

## Why it works

CHECKED · A direct section proof avoids universal extensions. Lift \(i\) arbitrarily to \(s(x)\), and conjugate by fixed lifts to get \(t(x)\) over \(j\) and \(d(x)\) over the diagonal. All three have identical central multiplication defect \(c(x,y)=s(x)s(y)s(xy)^{-1}\). The commutator \([s(x),t(y)]\) is central and multiplicative in \(x\), since section errors are central. Perfectness makes it trivial. Thus \(s(x)t(x)\) has defect \(c^2\). Write \(s(x)t(x)=b(x)d(x)\) with \(b\) central. Comparing defects gives \(c(x,y)=b(x)b(y)b(xy)^{-1}\). Hence \(s/b\) is a homomorphism over \(i\).

## Limits

CHECKED · Elementwise conjugacy would not supply fixed conjugators or identical defects. A noncentral kernel invalidates both cancellations. Perfectness is used precisely to eliminate the cross commutator.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no direct use for quotient descent. Two equal-dimensional simple factors are not supplied inside a single compact simple gauge group. In a direct product the ordinary factor and the diagonal are generally not conjugate.
