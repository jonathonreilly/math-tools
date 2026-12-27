---
name: Killing an additive discrepancy by near saturation of entropy
does: An injective projection with nearly full growth leaves no room for even one extra scalable discrepancy.
use_when: Many exact pairs have bounded error and one can add independent digit multiples without leaving the admissible class.
kind: rigidity
field: Arithmetic geometry and additive combinatorics
status: proved
checked: Codex checked the growth contradiction by direct counting in ordinary groups. The synthetic entropy and shear theorems are cited inputs.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L14624-L14841 (Synthetic IV, §28.1, exact pairs, especially lines 14776–14841)
found: 2026-12-27
---

## Statement

**PROVED** with a capacity inequality for section lattices. **CHECKED** counting version. Let \(G\) be abelian, \(\pi:G\to V\) an injective homomorphism into a normed real space and \(\Delta:G\to W\) additive into another such space. Assume \(\#\{g:\|\pi g\|\le R\}\le R^{d+o(1)}\) as \(R\to\infty\), for fixed \(d\ge0\). Along an unbounded sequence \(R\) suppose there are finite \(A_R\subset G\) of size at least \(R^{d-o(1)}\), with \(\|\pi a\|\le R^{1+o(1)}\) and \(\|\Delta a\|\le R^{1-\epsilon}\) for fixed \(0<\epsilon\le1\). Then \(\Delta\) vanishes on \(G\).

## Why it works

**CHECKED.** If \(\Delta g\ne0\), set \(b=\lfloor2R^{1-\epsilon}/\|\Delta g\|\rfloor+1\). The sets \(A_R+jbg\), \(0\le j\le\lfloor R/b\rfloor\), are disjoint by the discrepancy triangle inequality. Yet their projections lie in a ball of radius \(R^{1+o(1)}\). The extra factor \(\gg R^\epsilon\) contradicts the upper bound.

**PROVED** the paper uses pairs exact at one finite prime, \(\pi(x,y)=y\), and discrepancy \(\nu_\infty x-y\). Projection is injective because the finite chart is invertible. In place of counting translates it takes a bounded family \(S\) on which shrinking discrepancy below \(\eta\) costs entropy at least \(c>0\). With discrepancy bounded by \(b_0\) on the starting family and \(S\), choose \(M\) with \(b_0/(M-1)<\eta\). At digit \(i\), cancellation against earlier digits would require discrepancy below \(\eta\) before scaling \(M^iS\). Each addition gains at least \(c\) by the shear inequality. The number of digits is proportional to log radius, contradicting a sublinear entropy deficit.

## Limits

**CHECKED.** If the error is \(O(R)\), \(G=\mathbb Z,\ \pi=\Delta=\mathrm{id}\) and \(A_R=[-R,R]\cap\mathbb Z\) pass. With a deficit of one whole dimension, use \(\mathbb Z^2\) and a line in the discrepancy kernel. Without injectivity count fibers as an extra loss. **CITED** Synthetic II supplies the sheaf entropy, III supplies integral presentations. IV §31 and the first half of §28.1 produce enough exact pairs. Bounded error for a few pairs would say very little.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), priority test, open.** On a fixed physical box try to identify a family of gauge-invariant boundary records with almost maximal packing growth and additive discrepancy under independent replication. First compare the entropy deficit to the number of distinguishable translates under the *same* radius constraint. A loss \(CR^{3+\epsilon}\) in log count for physical side \(R\) beats an \(O(\log R)\) gain. One would need many independent channels or a different radius. An injective record and addition law are also missing.
- **ARGUED · Period conjectures, untested.** Compare two realization graphs when rational points common to one chart saturate the height count.
