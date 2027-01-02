---
name: Desaturation by homogeneous string maxima
does: Promote support comparison for dilated affine tensor products to ordinary constituent containment.
use_when: String tops scale exactly and all but isolated depths are populated by a positive-energy action.
kind: algebraic
field: Affine representation theory
status: proved
checked: Codex checked division at the top, the hole argument and the distinction from multiplicity.
source: https://arxiv.org/pdf/2612.36117v1 pp. 10–13, Theorem 4.1 and Propositions 4.6–4.8, Lemmas 4.9–4.10
found: 2026-12-28
---

## Statement

PROVED · For untwisted affine $\widehat{\mathfrak{sl}}_2$ take dominant integral highest weights $\lambda,\mu,\lambda',\mu'$ of integrable irreducibles $L$, with common sum $\eta$. If for every positive real coroot $b$,
$$\min(\lambda(b),\mu(b))\le\min(\lambda'(b),\mu'(b)),$$
every irreducible constituent of $L(\lambda)\otimes L(\mu)$ occurs in the primed tensor product. Degree shifts may be normalized to zero by twists with the common total shift restored at the end.

## Why it works

The zero-level factor case is the Cartan constituent. At positive levels the comparison decreases the absolute difference on each coroot. In the saturated cone inequalities the displacements are nonnegative multiples of such coroots, so scaled occurrences pass to the primed pair. CITED · Brown–Kumar's description gives a maximal shift $n$ on each allowed string $\bar\nu+\mathbb Z\delta$, with top scaling to $Nn$ under simultaneous dilation. The allowed degree-zero weights have total level and finite label between zero and that level with parity fixed by $\eta$.

CHECKED · Transfer the unprimed top at some dilation $N$. Then $Nn\le Nn'$. Every occupied depth is below the primed top. CITED · Unitary Virasoro descendants fill every lower depth if lowest conformal weight is positive and all depths at least two if it vanishes. PROVED · The latter case forces top $\eta=m\Lambda_i$, $i=0,1$, at shift zero. Dominance forces both pairs onto this same ray. For $i=0$ the depth-one finite representation is two adjoints, without an invariant vector, so the possible hole is absent from both supports. Exchange nodes for $i=1$.

## Limits

I did not rebuild the cone description, scaling theorem or branching theory. A strict hole in just the target, or rounding in a dilated top, defeats this deduction. The proof does not compare multiplicities.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No direct use. The Wilson trace needs weighted multiplicities.
- ARGUED · Tensor product embedding conjecture (Conjecture 1.1, 2026-12-28) — compare graded branching multiplicities next, starting at equal tops. A single reversed multiplicity kills embedding. Open in the source.
