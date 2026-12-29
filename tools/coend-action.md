---
name: Encoding all half-braidings by one coend action
does: Replace natural crossings with an action on a universal object and recover their inverses by duality.
use_when: Sliding a variable object past a fixed one must respect tensor products and be natural in the variable.
kind: construction
field: Monoidal categories
status: proved
checked: CHECKED by Codex. Checked the order of tensor factors in the action law and both inverse composites by duality.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/hopf-monad-centre.html — §§4–6, HG 1.8, 1.17, 1.39–42 and 3.7–11
found: 2026-12-28
---

## Statement

PROVED in §6 with CITED coend and rigidity lemmas. Suppress associators in a rigid monoidal category. Require for each $V$ the coend
$$T(V)=\int^X {}^\vee X\otimes V\otimes X$$
with legs $i_X^V$, where $L_X={}^\vee X$ has evaluation $L_X\otimes X\to1$. Take the canonical monad. Its unit is the unit-object leg and its multiplication folds the inner $X$ and outer $Y$ legs into the $X\otimes Y$ leg using $L_Y\otimes L_X\simeq L_{X\otimes Y}$. Then maps $r:T(M)\to M$ with $r\eta=1_M,\ rT(r)=r\mu$ correspond bijectively to natural isomorphisms
$$\sigma_X:M X\longrightarrow X M,\quad \sigma_1=1_M,\quad
\sigma_{XY}=(1_X\otimes\sigma_Y)(\sigma_X\otimes1_Y)$$
(juxtaposition denotes tensor). Intertwiners are the same on both sides.

## Why it works

CHECKED. Curry $r i_X^M$ by inserting $X L_X$ on the left of $MX$. Dinaturality becomes naturality. Conversely evaluate $L_X X$ after applying $\sigma_X$. On the double leg $L_Y L_X MXY$ the two action composites transpose to the displayed two-step and one-step crossings. Coend uniqueness gives equality. For a right dual $D$ of $X$, invert by
$$XM\to XMDX\xrightarrow{1\otimes\sigma_D\otimes1}XDMX\to MX.$$
In one composite the crossings combine into $\sigma_{XD}$ followed by evaluation. In the other they give $\sigma_{DX}$ after coevaluation. Naturality and the triangle identities cancel each pair.

## Limits

I did not verify the bimonad, R-matrix or double comparison. Rigidity preserves coends under tensoring. Without it the parameterized universal property in HG 1.8 needs separate justification and the crossing may be lax.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use seen. For cut networks this encodes exact sliding relations. A physical plaquette weight need not slide, and the coend supplies no norm control.
