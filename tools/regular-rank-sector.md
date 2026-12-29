---
name: Realizing regular ranks in a common central summand
does: Promotes equal numerical ranks in different finite subgroup algebras to rectangular inverse identities over one ring.
use_when: Finite idempotents have different ranks across their constituent representations.
kind: algebraic
field: Modular representation theory
status: proved
checked: Codex · Checked the stabilizer argument, block action, nilpotent basis lift and coordinate counts.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Counterexample-to-Kaplanskys-Direct-Finiteness-Conjecture-in-Odd-Characteristic-September-26-2026/paper.pdf §5, common central sector
found: 2026-12-27
---

## Statement

PROVED · Let $K$ have characteristic $p>0$ and a primitive $M$th root $\zeta$, $p\nmid M$. Put $P=\mathbb F_p^3$, $H=(C_M)^P\rtimes P$ by translation, $w=|H|$. Suppose a countable group $G_0$ contains finitely many specified copies $H_i$ and $e_i\in K[H_i]$ are idempotents of equal positive regular rank $d=\dim_K e_iK[H_i]$. Some overgroup $G_1$ contains a central $z$ of order $M$ such that for $f=M^{-1}\sum_{k=0}^{M-1}\zeta^{-k}z^k\ne0$ and $S=fK[G_1]$, there exist $w\times d$ matrices $J_i$ and $d\times w$ matrices $Y_i$ over $S$ with
\[
 Y_iJ_i=fI_d,\qquad J_iY_i=fe_iI_w .
\]

## Why it works

Amalgamate $\langle z\rangle\times G_0$ with each $B_i\rtimes H_i$, $B_i=(C_M)^{H_i}$ by left translation, identifying $z$ with constant one and preserving $H_i$. Countably many copies of each regular action can be paired on the common finite subgroups, giving faithful restrictions.

CHECKED · Fourier characters of $B_i$ in this summand have exponents summing to one mod $M$. A stabilizer $T$ meets $(C_M)^P$ trivially. Otherwise an element of order $a>1$ dividing $M$ forces constant exponents along $a$-cycles and a sum divisible by $a$. Thus $T$ embeds in $P$. For orbit representative $\theta$ and coset representatives $r_j$ of $H_i/T$, the orbit block is $M_s(K[T])$, $s=[H_i:T]$. Indeed $p_{r_a\theta}r_at r_b^{-1}$ gives the $(a,b)$ unit with entry $t\in T$ on $K[H_i]$, with $B_i$ acting by the coset characters. These units exhaust the block by dimensions.

There $fe_i$ acts by ordinary left multiplication by $e_i$, of $K$-rank $d$. Reduce modulo the augmentation ideal of $K[T]$, select complementary image and kernel bases from columns of $E=fe_i$ and $I-E$ after reduction, and lift those very columns. This basis is invertible by a geometric sum because the ideal has power $3(p-1)+1$ zero. Thus $E$ is similar to a coordinate projection of rank $d_0$ over $K[T]$. Since $d=d_0|T|$ and $w=s|T|$, pair the $wd_0=sd$ coordinates, undo the change of basis, and assemble the blocks.

## Limits

The common central summand and enlarged group are essential parts of the output. Numerical equality need not give such equivalence in the original algebra. The comparison is over integers before any characteristic reduction. No large instance was computed.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. Sector dimensions do not determine transfer eigenvalues. Rescaling one positive eigenvalue keeps every rank unchanged.
