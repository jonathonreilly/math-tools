---
name: Information cost of a planted position
does: Test whether hiding one exceptional slot actually saves information.
use_when: A distinguished joint law is inserted among independent null samples.
kind: counterexample
field: Information theory
status: proved
checked: 2511 T5 derived the insertion and compensation identities
source: [M20:550–673](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L550-L673), [Methods L184–200](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L184-L200) and [check C139–142](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L139-L142)
found: 2026-12-19
---

## Statement

For $P\ll Q$ of finite KL divergence choose a uniform slot $J$ among $m$ and draw independently from $P$ there and $Q$ elsewhere. Let $\bar P$ be the table law and $b=\int\sqrt{dP\,dQ}$. Maximum likelihood has error at most $\epsilon=(m-1)b^2$. For $\epsilon\le1/2$, $(1-\epsilon)\log m-h_{\rm bin}(\epsilon)\le I(J;\mathrm{table})=D(P\|Q)-D(\bar P\|Q^m)$.

## Why it works

Two competing placements differ in two factors. Bound their confusion by affinity and expand the log likelihood around the mixture.

## Limits

With finite chi-square, $D(\bar P\|Q^m)\le\chi^2(P\|Q)/m$ since the null likelihood is an average. A useful cutoff must be specified.

## Tried on

- Yang–Mills mass gap (2026-12-19): Failed for unrestricted list sizes. With $Q=P_XP_Y$, $b^4$ is at most the four-root affinity. The fixed-mesh supremum already spends all mutual information. M20 instead shares one correction across all positions.
