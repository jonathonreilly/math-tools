---
name: Two residuals for one nonreversible capacity
does: Certify an approximate return probability from one signed scalar and two dual energy bounds.
use_when: A tractable trial potential matches the boundary value but the forward and reverse dynamics differ.
kind: comparison
field: Nonreversible potential theory
status: proved
checked: CHECKED here by first-step analysis and a direct quadratic bound without division by energy
source: [Family 271, §3, finite capacity comparison, and §6, ordered source expansion](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-first-lattice-correction-to-Blochs-law-October-5-2026/first-lattice-correction-bloch-law.pdf)
found: 2026-12-22
---

## Statement

PROVED. On a finite set let $U\ge0$ be doubly substochastic, acting on columns, zero in rows and columns of the killing set $B$. Kill missing mass. Let $q$ be the chance from $i\notin B$ to return at positive time. Use real vectors, $e(z)=\langle z,(I-U)z\rangle$. Choose $h_i=1$, $h|_B=0$, $\|h\|_\infty\le M$, $c\in\mathbb R$. Put $\mu_+=(U-I)h+ce_i$, $\mu_-=(U^*-I)h+ce_i$. If for both signs
\[
|\langle\mu_\pm,z\rangle|\le X\sqrt{e(z)}+\epsilon
\quad(z|_B=0,\ \|z\|_\infty\le1+M),\quad X,\epsilon\ge0,
\]
then $|q-(1-c)|\le|\langle h,\mu_+\rangle|+2X^2+2\epsilon$.

## Why it works

CHECKED. For the hitting vector $f$ including time zero, $(I-U^*)f=(1-q)e_i$. Set $y=f-h$. Its zero at $i$ removes the unknown charge, giving $e(y)=\langle y,\mu_-\rangle$ and $q-1+c=\langle h+y,\mu_+\rangle$. In fact $2X\sqrt e\le X^2+e$ gives $e(y)\le X^2+2\epsilon$ and the same upper bound for the absolute error after removing the scalar.

PROVED way to retain its sign. If $U=K_n\cdots K_1$, take $a_0=b_n=h$, $a_n=h-ce_i$, and comparison profiles on intermediate spaces. Set $p_j=K_ja_{j-1}-a_j$, $r_k=K_k^*b_k-b_{k-1}$. Then the scalar equals
$\sum_j\langle p_j,b_j\rangle+\sum_{j<k}\langle K_{k-1}\cdots K_{j+1}p_j,r_k\rangle$.
Telescope the forward error then the remaining adjoint product. No same-operation pairing occurs.

## Limits

Constant modes may force a nonzero $\epsilon$. Almost sure killing is unnecessary. No bound on the signed scalar comes free. I did not check all continuum-time error estimates in §§7–8.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, open. For a positive killed propagation on the doubled seam, try a gauge-averaged trial in both directions. First check the scalar on the smallest block retaining a commutator, with its U(1) version as control. A scalar of surface order or an unresolved invariant residual defeats the estimate. A reduction from full purity to such a hitting problem is still missing. The [midpoint trial](midpoint-flux.md) uses the separation of scalar and residual errors directly on purity.
