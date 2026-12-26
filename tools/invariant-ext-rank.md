---
name: Invariant obstruction rank from character contraction
does: Certify injectivity of the semiregularity trace on invariant derived Ext by filling it with Hochschild evaluations.
use_when: A finite symmetry fixes ambient deformation classes, and the full obstruction dimension and character can both be computed.
kind: algebraic
field: Deformation theory
status: proved
checked: CHECKED by Codex, exterior ranks, product degrees and rank implications.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Weil-classes-and-Hodge-classes-on-abelian-powers-October-6-2026/paper.pdf §§5.1, 5.3.1–5.3.4 (Abel-orbit calculation)
found: 2026-12-26
---

## Statement

PROVED. Let $X$ be the Jacobian of a smooth complex nonhyperelliptic genus-three curve with principal theta line. Take two unions $\Sigma,A$ of $n\ge4$ translates of the inverse Abel curve and the Abel curve respectively, disjoint within each union, each a transitive orbit under a cyclic translation subgroup $G_1,G_2$ of order $n$. Write $Q=I_\Sigma\boxtimes I_A$ with its natural $G=G_1\times G_2$ action on $B=X^2$. For $HT^k(B)=\bigoplus_{a+b=k}H^a(B,\wedge^bT_B)$, the normalized Hochschild evaluation $o_Q$ of $HT^2(B)$ has image exactly
\[
 E=\operatorname{Ext}^2_B(Q,Q)^G,\qquad \dim E=48.
\]
The trace $\sigma_Q(v)=\operatorname{Tr}(\exp(a_Q)[2]\circ v)$ with $a_Q$ the first-jet class (negative of the Buchweitz–Flenner convention) is injective on $E$. Its target is $\bigoplus_p H^{p+2}(B,\Omega_B^p)$. Use composition with exterior multiplication and factorial denominators.

## Why it works

PROVED. For one ideal, the sheaf Hom is $\mathcal O_X$ and the only higher sheaf Ext is the normal bundle in degree one, by the length-one ideal resolution. For one curve the three translations give all normal sections. The dual test is surjectivity of canonical multiplication for a plane quartic, since there is no containing conic and both symmetric square and target have dimension six. Independent translations of the disjoint components lift the sections. Taking orbit invariants leaves three, in addition to $H^1(\mathcal O_X)$. Duality with invariant volume gives dimensions $1,6,6$ in degrees $0,1,2$. Product invariants give $6+36+6$.

PROVED. With the same normalization, $\sigma_Q o_Q$ is contraction with the raw Hodge character. Translations act trivially on $HT^2$, so evaluation lands in $E$. On one factor put $U=H^1(\mathcal O_X)$, $W=H^0(\Omega_X^1)$ and $\theta$ the theta class in $U\otimes W$ using the raw convention. The ideal has character $1-n\theta^2/2+n\theta^3/3$. For $\eta\in U,\xi\in W^*$, the first two projections in degree one are $\eta,-n(\iota_\xi\theta)\wedge\theta$. Degree two fills $\wedge^2 U$ by the constant term and $\wedge^3 U\otimes W$ by the mixed contractions $-n\eta\wedge(\iota_\xi\theta)\wedge\theta$.

CHECKED. In bases with $\theta=\sum u_i w_i$, each pair of distinct indices in the latter wedge leaves exactly the missing $w_k$, and wedging a single $u_i$ has two independent terms. Thus degrees $0,1,2$ have ranks $1,6,6$. The two-factor images have disjoint pairs of cohomological minus form degrees $(2,0),(1,1),(0,2)$. Their ranks sum to 48. A composite of rank $\dim E$ through $E$ forces surjectivity onto $E$ and injectivity out of it.

## Limits

ARGUED. One must count the full invariant derived group, including the mixed term, and prove the evaluation–trace identity with matching signs. For a hyperelliptic genus-three curve the canonical image lies on a conic, so this normal-space proof fails. I did not verify the chain-level Hochschild comparison or its Fourier–Mukai transport.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. A finite-dimensional rank equality supplies no lower bound on the smallest nonzero singular value along refinements. The maps $\mathrm{diag}(1,1/N)$ already fail. No direct use seen.
- Variational Hodge conjecture (2026-12-26). ARGUED. For an orbit of curves in another Jacobian first compare invariant Ext dimension with the contraction rank. A deficit defeats this certificate, leaving possible injectivity by other means. Open outside the seed.
