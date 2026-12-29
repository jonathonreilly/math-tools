---
name: Clearing an inverse modulo affine matrix relations
does: Give one finite exceptional modulus outside which a family of matrix actions has no fixed vectors.
use_when: Rational invariants vanish and affine relations specialize uniformly, even for groups with trivial center.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: Left inverse identity and the constant coefficient shortcut by Codex
source: https://hexagonmath.org/2612.07606v2 §3 Step 3, proposition on uniform vanishing
found: 2026-12-26
---

## Statement

PROVED algebraic implication. Fix $m\ge1$, $G\le GL_m(\mathbb Q)$ with no nonzero rational fixed vector and groups $G_\ell\le GL_m(\mathbb F_\ell)$. Let finitely many integral affine forms $l_j$ in the entries of $X,Y$ span over $\mathbb Q$ all such relations on $(g,g^{-1})$ for $g\in G$. For each prime $\ell\nmid d$ suppose their reductions span **all** affine relations on the residual matrix group $G_\ell$ over $\mathbb F_\ell$, with $d>0$ fixed. Then one can compute $\Delta>0$ such that $(\mathbb F_\ell^m)^{G_\ell}=0$ for $\ell\nmid d\Delta$. If all $l_j$ have zero constant term, take $\Delta=1$.

## Why it works

In the coefficient space $V$ of affine forms, send $v$ to the $m$ rows of $(X-I)v$ modulo the span of the $l_j$. A rational kernel vector is fixed. Solve for a left inverse on the quotient and pull back to $V^m$. Clear denominators. CHECKED. The integral map kills copies of each $l_j$ in every slot and returns $\Delta v$ on the rows. These identities survive reduction without any assertion about base change of quotient spaces. For a residual fixed vector each row lies in the reduced span, giving zero. If all constants vanish just read off $-v_i$.

## Limits

If $G_\ell$ acquires new equations, rational injectivity is insufficient. The uniform monodromy input is CITED and assumed. The application also excludes the discriminant of the divisor pairing and cohomology torsion primes. I did not audit the upstream formalization, the bad-prime algorithm or the descent of Azumaya algebras.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Absence of exact invariants in a finite representation gives no bound on nearly invariant vectors as the cutoff changes.
