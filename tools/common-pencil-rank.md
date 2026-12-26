---
name: A common generic singularity identifies expanding pencils
does: Recovers simultaneous left and right equivalence of two matrix families from one common singular substitution.
use_when: Two block determinants vanish on the same hypersurface and no nontrivial subspace keeps its dimension.
kind: rigidity
field: Matrix algebras
status: proved
checked: Codex · Recounted free coordinates and equation ranks and derived both graph maps. Did not verify the preceding quotient construction.
source: https://arxiv.org/abs/2612.41381 Proof of Proposition 4.2, pp. 8–10, especially (4.6)–(4.7)
found: 2026-12-26
---

## Statement

**PROVED in the argument of the paper.** Let $A_a\in M_n(K)$ and $D_a\in M_b(K)$ for $1\le a\le r$, with $n,b,r\ge1$. Work over an extension $\Omega/K$. For each family $F$ of order $m$, require $\sum_a F_a\Omega^m=\Omega^m$ and
\[
 \dim \sum_a F_a U>\dim U\quad(0\ne U\subsetneq\Omega^m).
\]
Take $q>(n+b)^2+1$. Suppose the entries of $Z_a\in M_q(\Omega)$ together have transcendence degree at least $rq^2-1$ over $K$, and both $\sum Z_a\otimes A_a$ and $\sum Z_a\otimes D_a$ are singular. Then $n=b$ and there are isomorphisms $S,T$ over $\Omega$ such that $D_a S=T A_a$ for all $a$. In particular corresponding linear combinations have equal rank. The paper uses this for the identity coefficient after passing to a diagonal block.

## Why it works

**CHECKED.** Pick a nonzero kernel vector in each pencil with respective blocks $u_i,v_i$. Form $W=\operatorname{span}\{(u_i,v_i)\}_{i=1}^q$ and $W'=\sum_a(A_a\oplus D_a)W$. Their dimensions $d,d'$ satisfy $d'\ge d$ by projection to one coordinate and intersection with the other.

Specify $d$ independent pairs, then the coordinates of the others. This costs at most $d(n+b)+d(q-d)$ parameters. Once fixed, each of the $q$ independent block rows of unknown entries has exactly $d'$ linear constraints since its image is $W'$. Consequently $q(d'-d)\le d(n+b-d)+1$, forcing equality of dimensions. If $W$ were full, normalizing one nonzero scalar in each vector to one would save two parameters, leaving at most $rq^2-2$.

Both projections are nonzero. Applying the dimension argument in both orders shows they are full by strict expansion. Both intersections are zero since otherwise one would be full and so would $W$. Thus $W$ is a graph. Full total images show $W'$ is another graph. Sending one graph to the other gives the claimed equations.

## Limits

If the families merely preserve dimension inequalities, first split along equality spaces in domain and range. The pencils become block triangular and a singular diagonal block survives, but its rank bounds may be all that transfer. A shared exceptional specialization proves little. Setting all $Z_a=0$ would work for every pair.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** A common zero along a one-parameter coupling path gives no such independence of matrix entries. Check transcendence degree before applying the count.
- Paz's sharp length problem (2026-12-26) — **ARGUED, open.** Try to accumulate the ranks of several surviving diagonal blocks. The first obstruction is repeated detection of the same block by several eigenvalues.
