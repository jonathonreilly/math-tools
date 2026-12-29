---
name: Finite determinacy with fixed syzygy precision
does: Recover a formal presentation from high-order equations and a fixed-precision matrix of exact relations.
use_when: Independent truncations of equations may destroy dependencies in a non-complete-intersection germ.
kind: algebraic
field: Singularity theory
status: proved
checked: Codex checked the filtration losses and exact update, and tested omission of the relation constraint.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-singular-normal-affine-surface-with-free-tangent-sheaf-September-23-2026/paper.pdf §6, finite determinacy lemma and algebraization proposition
found: 2026-12-26
---

## Statement

**PROVED.** Let $P=\mathbb C[[x_1,\ldots,x_e]]$, $\mathfrak n=(x)$, $f\in\mathfrak n P^s$ a row, $I=(f)$, $R=P/I$ with maximal ideal $\mathfrak m$. Columns of $D\in P^{s\times t}$ generate all relations on $f$. Set $\psi(v)=v\bar D$ on rows over $R$, $K=\ker\psi$, $J=\sum_j R\overline{\partial_j f}$. Assume $K/J$ has finite length. Choose $\ell$ with $\mathfrak m^\ell K\subset J$ and Artin–Rees losses $\alpha,\beta,d$ as follows. For each map
\[
 \psi,\quad K\hookrightarrow R^s,\quad P^{s\times s}\to P^s,\ C\mapsto fC
\]
respectively, every image element of ambient order $r\ge$ the loss has a preimage of order at least $r$ minus the loss in the source module. Set $c=\beta+\ell+d$, $N\ge\alpha+1$, $n_0\ge\max(c+N,c+2,2c+1)$.

For rows $g$ and matrices $B$ of the same sizes as $f,D$, assume $gB=0$, $g-f\in\mathfrak n^{n_0}$ and $B-D\in\mathfrak n^N$ entrywise. Then $f=\Phi(g)U$ for a continuous automorphism of $P$ tangent to the identity and $U\in GL_s(P)$ congruent to the identity modulo $\mathfrak n$. No generation requirement on $B$.

## Why it works

**CHECKED.** If $h=g-f$ has order at least $n$, reducing the exact relation gives $\psi(\bar h)=-\bar h(\bar B-\bar D)$ of order $n+N$. The first loss therefore corrects $\bar h$ into $K$ modulo order $n+1$. The second loss and $\ell$ put this corrected term in $\mathfrak m^{n-\beta-\ell}J$. Lift, then pay $d$ to express the ideal-valued residual. Thus $h=\sum a_j\partial_j f+fC\bmod\mathfrak n^{n+1}$ with $a,C$ of order $q=n-c$. Put
\[
 \phi(x)=x-a,\quad g'=\phi(g)(1+C)^{-1},\qquad B'=(1+C)\phi(B).
\]
The product stays zero. Taylor errors start at $2q$ and $n+q-1$, both at least $n+1$. Since $q\ge N$, $B'$ retains the required precision. Corrections converge formally as $q\to\infty$.

## Limits

**CHECKED.** Dropping the relation fails even for $f=(x,0)$ in $\mathbb C[[x,y]]$. Here $D=(0,1)^t$ and $K=J$. Taking $g=(x,y^n)$ changes dimension for every $n$. **CITED.** Artin–Rees gives existence of the losses. I did not compute them for the surface or check the separate approximation theorem. Formal equivalence alone gives no analytic norm estimate.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No direct use. Retaining exact Ward identities under approximation would still need a volume-independent inverse on the remaining errors. Finite length in this formal ring supplies no such inverse.
