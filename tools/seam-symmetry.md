---
name: Cost of preserving the wrong seam symmetry
does: Lower-bound the entropy loss of every comparison law retaining specified gauge flips after a change of gluing.
use_when: The proposed trial map commutes with the original local gauge action on two replicas.
kind: counterexample
field: Lattice gauge theory
status: claimed
checked: CHECKED by Codex by hand, with corner parity and matching arithmetic in Lean 4.37.1
source: https://arxiv.org/pdf/2612.40865 §6.4 (6.47)–(6.55) for the two-sign comparison idea only. Local derivation below. Related raw-law calculation in LANE/library/gap-solve43-astra62.md (19).
found: 2026-12-26
---

## Statement

**CHECKED · Local synthesis.** This obstruction is derived here. The cited shock paper supplies the idea of testing one difference by comparisons with opposite signs.

Take two copies of the same rectangular four-dimensional periodic Wilson lattice, all lengths at least three. Use SU(2), Haar probability on each positively oriented edge, and exponent $\beta p$ per plaquette, $p=\operatorname{Re}\operatorname{tr}(U_p)/2$, $\beta>0$. The constant per plaquette has been dropped in both full systems. Use common raw edge labels. At one time seam let closing 0 send each entering time link to its own copy and closing 1 send it to the other copy. Let $P$ be the law of either closing, $Q$ the other. Write $Z_P,Z_Q$ for their normalizers.

Select sites $S$ on the upper spatial slice in base coordinates. Let $Q_0$ have normalizer $Z_0$ after omitting **only** the seam plaquettes in $Q$ whose spatial edge meets $S$, on both sheets. Let $m$ edges of a spatial matching have both endpoints in $S$. Then
$$
\inf_{\nu} D(\nu\Vert Q)=\log(Z_Q/Z_0)
\ \ge\ 2m\log z_\beta,\qquad
z_\beta=\int_{\mathrm{SU}(2)} e^{\beta\operatorname{Re}\operatorname{tr}U/2}\,dU .
$$
Take the infimum over all probability laws invariant under the separate **source** center flips at the upper vertices of sheet zero indexed by $S$. Each flip multiplies by $-I$ every link incident to that vertex using $P$'s incidence convention. Here $D$ is relative entropy with natural logarithms. For approximate invariance, suppose $S$ is precisely the $2m$ matched endpoints and each flip changes $\nu$ by at most $\delta$ in total variation (supremum over events). Then
$$D(\nu\Vert Q)\ge 2m\log z_\beta-24m\beta\delta.$$

## Why it works

**CHECKED · First remove the incompatible terms.** Each omitted plaquette changes sign under a flip at a selected end. At that upper corner exactly one of the incoming time link and the upper spatial edge belongs to the flipped source vertex, because the sheet assignments disagree. This works for both lifted plaquettes. All retained terms are invariant. For $W$ the sum of omitted target plaquette readings,
$$D(\nu\Vert Q)=D(\nu\Vert Q_0)+\log(Z_Q/Z_0)-\beta E_\nu W.$$
Each omitted reading has mean zero under exact invariance, and absolute mean at most $\delta$ under approximate invariance, by comparing with its negative and using $|p|\le1$. There are at most $2\cdot6\cdot2m$ readings in the latter case. Under exact invariance the minimizer is $Q_0$ itself.

**CHECKED · Then put back a matching.** Condition in $Q_0$ on everything except the entering time links over $S$. Those links are free independent Haar variables. Restore just the two plaquettes over every matching edge. Each uses two fresh variables with fixed left and right factors and possible inversions. Integrating either gives $z_\beta$ independently of the other. The tilted pairs are independent conditionally and each individual link remains Haar. Every other omitted plaquette has a free endpoint whose partner in the matching, if any, is absent from that plaquette. This uses simplicity of the spatial graph. Its conditional mean under the tilt is zero. Jensen for the exponential of the sum of the remaining readings gives the lower bound. With every site selected, a coordinate of length $L$ gives $m=(V_3/L)\lfloor L/2\rfloor\ge V_3/3$, where $V_3$ counts spatial vertices in one copy.

## Limits

**CHECKED.** $\log z_\beta\ge\beta/2+\log c$ where $c>0$ is the Haar measure of the cap $\{p(U)\ge1/2\}$. This loss can diverge even for a single unrepaired edge. It is an error of a variational comparison. It is not a lower bound on the physical pressure difference. The kernel checks in `work/Seam.lean` concern the two corner signs, simple-edge incidence, row matching and cleared integer arithmetic. The measure, Haar and entropy arguments are hand checks.

**ARGUED.** Integrating out the entering time links, changing the identification of the two gauge actions or using a comparison that cancels both variational losses can evade the scope. The same sign obstruction works with the order-two element in U(1).

**CITED · Related library entry.** The two losses in seam-frames use an invariant observation of the source law and a conditional expectation. Here the entire trial law can vary subject to selected flips. The minimum above concerns its full relative entropy. It does not bound either of the two conditional losses separately.

## Tried on

- Yang–Mills (2026-12-26) **CHECKED · Failed for an upper bound from an equivariant trial on raw links.** For a smooth diffeomorphism $F$ of link space push $P$ to $\nu=F_*P$. With log weights $H_P,H_Q$ and Haar Jacobian $J_F$ the upper bound $E_P[H_P-H_Q\circ F-\log J_F]$ exceeds $\log(Z_P/Z_Q)$ by exactly $D(\nu\Vert Q)$. It fails the fixed physical budget if $F$ commutes with the source flips at even one adjacent pair. Under all flips the cut is common to both closings, and the upper bound itself is at least $\log(Z_P/Z_0)\ge 2m\log z_\beta$ by the same matching argument. The quick test is equivariance of the proposed change of variables under two separate flips. No conclusion about a comparison on integrated boundary data.
