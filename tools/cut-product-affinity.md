---
name: Product affinity across a cut
does: Lower-bounds the distance from a product law by accumulating conditionally independent pairs of blocks.
use_when: A cut has visible exterior variables on each side and disjoint correlated pairs inside.
kind: bound
field: Information theory and statistical mechanics
status: proved
checked: Codex checked the block norm estimate and the transfer purity sandwich by hand. No proof replay.
source: https://hexagonmath.org/2612.08048v1 Lemmas 3–5
found: 2026-12-26
---

## Statement

**PROVED.** For a finite joint law $P$ put $A_{xy}=\sqrt{P(x,y)}$, $a(P)=-2\log\|A\|_{\rm op}$ with natural logs. Then $0\le a(P)\le I(X;Y)$. Let $X=(\xi,X_1,\ldots,X_m)$, $Y=(\eta,Y_1,\ldots,Y_m)$. Conditional on each $\zeta=(\xi,\eta)$ of positive probability, suppose the pairs $(X_i,Y_i)$ are independent with laws $P_i^\zeta$. Then
$$
 e^{-a(P)}\le E_\zeta\prod_{i=1}^m e^{-a(P_i^\zeta)} .
$$

## Why it works

**CHECKED.** Nonnegative unit vectors are square roots of probabilities. Testing the matrix on the square roots of the marginals and applying Jensen gives $a\le I$. Its Frobenius norm is one. At fixed exterior its block is a tensor product times $\sqrt{\Pr(\zeta)}$. Apply the scalar matrix of block norms to the vector of input block lengths, then bound by its Frobenius norm.

## Limits

**CHECKED.** Exterior labels must be coordinates of the two sides. An externally revealed joint parity can correlate independent bits. The estimate grows a lower bound on information. It cannot certify small information by observing only a few modes.

## Tried on

- Yang–Mills mass gap (2026-12-26). **CHECKED · worked for the reduction.** For even $n$ with nonnegative symmetric kernel $K=T^{n/2}$, the pair law $P=K(x,y)^2/\operatorname{Tr}T^n$ has $a(P)\le-\log(\operatorname{Tr}T^{2n}/(\operatorname{Tr}T^n)^2)\le2a(P)$ by comparing largest and squared-sum probabilities. **ARGUED · open.** Test multiple patch pairs. Drop the block argument if the integrated bridge couples them.
