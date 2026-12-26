---
name: Lifting cyclic terms to invertible axes
does: Extract a unital multiplication from homotopy identities using one finite residue algebra.
use_when: An operation is idempotent up to homotopy but none of its original axes is visibly invertible.
kind: local-to-global
field: Algebraic topology
status: proved
checked: Coefficient argument and kernel stabilization by hand (Codex)
source: https://hexagonmath.org/2612.07594v2 §§3 and 5, Lemma 5.2 and Theorem 5.3, pp. 16–17
found: 2026-12-26
---

## Statement

PROVED. Let $p$ be prime and $X$ a connected CW complex. Suppose the homotopy groups together form a finitely generated $\mathbb Z_{(p)}$-module $M=\bigoplus_{i\ge1}\pi_iX$ (so the fundamental group here is abelian). Suppose $t:X^a\to X$ is homotopic to the identity on the diagonal. For each slot there are two words on $x,y$ of length $a$ differing there whose substitutions into $t$ are freely homotopic as maps $X^2\to X$. Then a binary map exists with both restrictions to the coordinate axes homotopy equivalences. Precomposition with the two inverses gives a homotopy unit.

## Why it works

PROVED §3. Images of different axes on the fundamental group commute. Restrict an identity that changes slot $i$ to one free variable. The image on that slot acts trivially on its own higher homotopy image because the other side omits it, and on other slots by the product structure. Simplicity removes free homotopy ambiguity. Thus $t$ acts by $\sum A_i x_i$, $\sum A_i=1$.

CITED Barto–Kozik supplies a cyclic term of prime arity $q>\max(p,|M/pM|)$ on this finite idempotent Taylor algebra. CHECKED. Composition preserves coefficient sum even for noncommuting matrices. Testing the cyclic term on one nonzero input at a time forces each coefficient to be $q^{-1}I$ modulo $p$. Evaluate the same term on the space, fixing all but two inputs. Nakayama gives surjections. Stabilization of $\ker C^r$ and surjectivity of $C^r$ make each axis $C$ injective. Apply Whitehead degree by degree.

## Limits

Cyclicity is needed only on the residue module. No single term for infinitely many primes is promised. I did not verify the finite-algebra theorem or the complete integral gluing argument.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. A multiplication up to homotopy supplies no quantitative spectral bound.
- Taylor identities on infinite Postnikov towers (2026-12-26) — ARGUED. Test for a uniform cyclic arity and compatible axes on all truncations. Unbounded residue ranks break this proof.
