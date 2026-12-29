---
name: Dual-tail transfer through a trivial extension
does: Compute positive self-Ext after symmetrization from both tails of one complete resolution.
use_when: A nonprojective module has vanishing positive self-extensions and one can control its negative stable degrees.
kind: algebraic
field: Homological algebra
status: proved
checked: Codex · Checked the index reversal on the three terms surrounding degree one and the projectivity obstruction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Tachikawas-second-conjecture-September-23-2026/paper.pdf §3, transfer proposition
found: 2026-12-27
---

## Statement

PROVED · Let $R$ be a finite-dimensional algebra over $k$, $D=\mathrm{Hom}_k(-,k)$. Let $P$ be a doubly infinite chain complex of finite projective left modules with $P$ and $\mathrm{Hom}_R(P,R)$ exact. Write $Z=\operatorname{coker}(P_1\to P_0)$, $C^j=\mathrm{Hom}_R(P_j,Z)$ with differential by precomposition. The trivial extension $A=R\ltimes DR$, with product $(r,f)(s,g)=(rs,rg+fs)$, is symmetric. For $M=A\otimes_R Z$ and $a>0$,
$$
\mathrm{Ext}^a_A(M,M)\simeq H^a C\oplus D H^{-a-1} C.
$$
Nonprojective $Z$ gives nonprojective $M$. Thus support of $H^* C$ inside $\{-1,0\}$ suffices and is necessary for vanishing of positive self-Ext.

## Why it works

PROVED · $I=DR\otimes_R P\simeq D\mathrm{Hom}_R(P,R)$ is exact with injective terms. Induction gives the exact complex $P\oplus I$ on restriction. Its nonnegative tail resolves $M$. Adjunction gives two Ext calculations over $R$, into $Z$ and $DR\otimes_R Z$. The latter embeds into $I_{-1}$, with coresolution continuing into $I_{-2},I_{-3},\ldots$.

CHECKED · Applying Hom from $Z$ gives $DC^{-1}\to DC^{-2}\to DC^{-3}$ at degrees zero through two by finite projective evaluation. This accounts for $D H^{-2}$ at one. If $M$ were projective, extension along $A\to R$ would make $R\otimes_A M=Z$ projective. The pairing $f(s)+g(r)$ on $(r,f),(s,g)$ exhibits symmetry.

## Limits

Ordinary positive Ext vanishing alone does not control the second summand. Tensor exactness comes from the dual complex, with no general flatness assumption. The formula here excludes degree zero.

## Tried on

- Tachikawa’s second conjecture (2026-12-27) — PROVED application in §7.4. A cokernel at comparison degree $-2$ is allowed as it reaches only self-Hom degree $-1$.
- Yang–Mills (2026-12-27) — ARGUED, no use seen. Degree reflection here requires a complete projective resolution and supplies no bound on magnitudes.
