---
name: Transfer purity from observable dependence and conditional variance
does: Control fourth-trace loss from two coarse observations and the discarded amplitude variance with an optimal universal linear constant.
use_when: A two-slice distribution is tractable after compression and one needs a quantitative budget for the unseen modes.
kind: decay-and-gaps
field: Transfer operators and conditional probability
status: conditional
checked: Codex derived the sharpened comparison and its sharpness example by hand. Lean kernel checked the integer square identity and rational thresholds. The Wilson bound is open.
source: https://zenodo.org/records/25653821/files/01_The_Yang_Mills_Mass_Gap.pdf?download=1 (Paper I pp. 7–11, Theorem 1 for propagation only, combined here with LIBRARY coarse-transfer-loss.md, sections Statement and Why it works)
found: 2026-12-26
---

## Statement

CHECKED synthesis. Let \(K\ge0\) be a nonzero real Hilbert–Schmidt kernel on two standard probability spaces, \(Z=\int K^2\) for the pointwise square, and \(\mu,\nu\) the marginals of the joint probability with density \(K^2/Z\). Relative to the independent product \(\mu\otimes\nu\), let the joint density be \(k^2,\ k\ge0\). Discard zero marginal sets. Work under the independent product. Observe one measurable feature per end, allowing independent random seeds, and condition on the pair \(\mathcal C\). Put
\[
 a=E[k\mid\mathcal C],\quad b=\sqrt{E[k^2\mid\mathcal C]},\quad
 h_c=1-Eb,\quad t=E(b^2-a^2),\qquad
 Q=1-\operatorname{Tr}((K^*K)^2)/Z^2 .
\]
Here \(h_c\) is one minus the affinity of the observed joint distribution with the product of its observed marginals. The lost amplitude variance \(t\) uses the independent law. With \(\lambda=1+1/\sqrt2\),
\[
 \max(h_c,t/2)\le Q\le1-[1-\lambda(h_c+t)]_+^4
 \le (4+2\sqrt2)(h_c+t).
\]
The last constant is optimal for the class stated, improving the previous 7. For arithmetic one can use \(12/7\) instead of \(\lambda\) in the fourth power.

## Why it works

CHECKED. Changing measures conjugates \(K/\sqrt Z\) to \(k\) on the marginal supports. Its rows and columns have unit squared norm. Write \(h=1-Ek\). The fourth trace is at least \((Ek)^4\) by the constant test. It is at most \(Ek\) since in its four-cycle integral the other three factors combine to the pairing of a unit row and column through an operator of norm at most one. Thus \(h\le Q\le1-(1-h)^4\). Conditional Cauchy–Schwarz gives \(0\le a\le b\), \(h_c\le h\), and \(t\le1-(Ek)^2\le2h\).

Put \(u=1-b,\ d=b-a\). Then \(Eu^2=2h_c\) and \(h=h_c+Ed\). The identity
\[
 (\lambda-1)u^2+2\lambda(b^2-a^2)-2d
 =(\lambda-1)(u-\sqrt2\,d)^2+(4\lambda-2)ad
\]
gives \(h\le\lambda(h_c+t)\) without dividing by a small cell weight. With \(12/7\), seven times the left side is \((u-d)^2+(2u-3d)^2+34ad\). The [integer check](../work/Compression.lean) and [receipt](../work/compression.log) cover the latter polynomial and all thresholds below.

CHECKED sharpness. Take both ends uniform on \([0,1)^2\), observing just their first coordinates. Let \(C\) be the event that the sum of first coordinates modulo one is below \(\epsilon\). Let \(I\) be the analogous event for second coordinates at threshold \(\delta\), with both parameters in \((0,1)\). Put \(r=\sqrt2-1\). On \(C\) use \(k=r\mathbf1_I/\sqrt\delta\), elsewhere \(k=\sqrt{(1-\epsilon r^2)/(1-\epsilon)}\). Every row and column has unit squared norm and common mean \(m=1-h\). The constant vectors give a singular pair, so the fourth trace lies between \(m^4\) and \(m^4+(1-m^2)^2\). On \(C\), \(a=r\sqrt\delta,\ b=r\). Off \(C\), \(a=b=1+O(\epsilon)\). As \(\epsilon\downarrow0\) then \(\delta\downarrow0\) the expected square remainder above is \(o(\epsilon)\) in this iterated sense since \(1-r=\sqrt2\,r\), while \(h_c+t\) has order \(\epsilon\). Hence \(Q/(h_c+t)\to4\lambda\).

## Limits

CHECKED. The old \(h_c+t\le1/10507\) test still implies \(Q\le1/1501\), hence \(-\log(1-Q)\le1/1500\). The sharp example is for general kernels, without transfer positivity as a quadratic form. Signed kernels and uncontrolled discarded variance can each break the estimate.

ARGUED measurement strategy. If each conditional marginal satisfies a Poincaré inequality with constants \(C_x,C_y\) depending on its feature, tensorization on the independent fibers gives
\[
 t\le E[C_x|\nabla_x k|^2+C_y|\nabla_y k|^2]
 =\tfrac14 E_{\rm joint}[C_x|\nabla_x\log k^2|^2+C_y|\nabla_y\log k^2|^2]
\]
for smooth positive densities with rows and columns in the form domains. The gradients act along hidden variables. The last average uses the joint law. No uniform fiber constants are presumed.

## Tried on

- Yang–Mills (2026-12-26). CHECKED conditional application. Take even \(s\) and \(K=T^{s/2}\) on the spatial \((2s)^3\) box for the common symmetric positive transfer with nonnegative kernel. The fourth trace gives exactly the loss in [binary-trace-secants](binary-trace-secants.md). With compatible positive traces at all integer lengths the following one-pair tests imply the full cubic defect below \(1/100\).

| minimum \(s\) | sufficient \(h_c+t\) | implied \(Q\) below | cubic side |
|---:|---:|---:|---:|
| 128 | \(1/500\) | \(1/72\) | \(3s\) |
| 512 | \(9/1000\) | .0607 | \(64s\) |
| 512 | \(1/108\) | .062 | \(256s\) |

ARGUED. Test the broadest budget on the actual opposite-slice law. Any coarser measured affinity loss greater than \(1/108\) excludes that budget at that size, by conditional Cauchy–Schwarz. For retained gauge-invariant features, also test a hidden unit-norm mean-zero-on-cells contrast \(f\). Then \(t\ge |E(kf)|^2\) by orthogonality. Unbounded accumulation from high modes or persistence of the same smallness proof in a gapless abelian control kills the proposed Wilson application. Neither term has been bounded on the required family.
