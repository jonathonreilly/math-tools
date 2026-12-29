---
name: Hiding stochastic area in two Gaussian radii
does: Preserves a two-dimensional Gaussian limit in conditional total variation after adaptive linear queries of a high-dimensional Gaussian.
use_when: A nonlinear observation has two quadratic components on disjoint Gaussian blocks and a differentiably small remainder.
kind: comparison
field: Stochastic analysis and information complexity
status: proved
checked: Codex checked the conditional chi-square reduction, derivative scaling and multiplicity argument by hand.
source: https://doi.org/10.5281/zenodo.25647343 §11.1, Lemma 19, equations (75)–(79), pp. 32–35.
found: 2026-12-26
---

## Statement

PROVED (abstracted final step). Given independent auxiliary data and two independent standard Gaussian \(m\)-vectors \(G_i\), put \(Q_i=(|G_i|^2-m)/\sqrt{2m}\). Let \(E\in\mathbb R^2\) be a smooth function of these blocks given the data, with \(\mathbb E(|E|^4+\|\nabla_G E\|_{HS}^4)=o(1)\). Observe the data and up to \(d=o(\sqrt m)\) scalar linear queries of the blocks, each chosen using only earlier answers and data. Then the expected total variation distance from the conditional law of \(Q+E\) to \(N(0,I_2)\) tends to zero uniformly over query strategies. Invertible affine output maps known from the auxiliary data may be applied to both laws.

## Why it works

CHECKED. Reveal each query separately in both blocks, orthogonalize and pad to \(d\) directions per block. Then disclose the residual directions. The residual squared radii remain independent \(\chi^2_{m-d}\). The known squared lengths \(S_i\) shift the standardized variables by \((S_i-d)/\sqrt{2m}=o_P(1)\). Stirling gives locally uniform density convergence. On each fixed square the residual radii are \(\sqrt{m+\sqrt{2m}Q_i-S_i}\), with bounded derivatives. Varying them leaves every adaptive decision unchanged. The density lower bound transfers the remainder to small \(W^{1,4}\) norm there. Sobolev embedding gives uniform smallness. The map \(q\mapsto q+E\) covers a slightly shrunken square by Brouwer, and its absolute Jacobian integrates to the square's area plus \(o_P(1)\). Thus excess multiplicity vanishes in \(L^1\). Use the area formula, then enlarge the square.

## Limits

PROVED application uses disjoint small loops of zero increment so unknown areas reduce to squared radii after disclosing the linear terms. A middle flow separates the two area directions. I did not audit the full flow expansion or optimal prediction exponents. Small mean-square remainder alone does not justify total variation.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested diagnostic for coarse observations. In a weak-field model insert zero-increment loops and check whether commutator areas survive block projection with two independent directions. A rank-one response or large normalized derivative error kills this argument. Residual randomness alone implies no mass gap.
