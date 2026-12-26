---
name: Removing a nef twist by numerical rank equality
does: Deduce bigness of an untwisted divisor from a dominated nef class absorbing every added numerical direction.
use_when: An auxiliary positivity argument produces a big class only after adding a nef pullback.
kind: comparison
field: Algebraic geometry
status: proved
checked: Codex checked the mixed intersection vanishing, scaling and a product counterexample.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-reverse-logarithmic-Kodaira-inequality-and-additivity-September-26-2026/paper.pdf) §7, twist removal and nef subtraction, with Higgs tails in §5 [TeX lines 84–198](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-reverse-logarithmic-Kodaira-inequality-and-additivity-September-26-2026/build/sections/nonvanishing.tex#L84-L198)
found: 2026-12-22
---

## Statement

PROVED (numerical step). Let $X$ be smooth complex projective of dimension $n>0$, $L$ rational, $H$ nef rational and $L+bH$ big for rational $b\ge0$. Suppose on a smooth projective generically finite dominant cover $\pi:Y\to X$ there is a nef rational $P$ with $Q\pi^*L-P$ pseudoeffective for some rational $Q>0$ and
$$
 \nu(P+\pi^*H)=\nu(P).
$$
Here $\nu(N)$ for nef $N$ is the highest power with positive intersection against complementary powers of an ample class. Then $L$ is big.

## Why it works

CHECKED. Write $H'=\pi^*H$. Choose ample rational $A$ below $\pi^*(L+bH)$ in pseudoeffective order. The polynomial $(A+tP)^n$ has degree $r=\nu(P)$ and positive leading coefficient. In $nb(A+tP)^{n-1}H'$ the coefficients of $t^i$ for $i\ge r$ vanish by expanding $(P+H')^{i+1} A^{n-1-i}=0$ into nonnegative terms. For $r=0$ the cost vanishes identically. Thus $A+tP-bH'$ is big for large $t$ by the strict nef Morse inequality. To see the inequality, perturb the subtracted class slightly toward a larger ample class preserving strictness, clear multiples to very ample, and remove one general member at a time. The leading restriction cost is at most $n$ times the mixed intersection in units of $m^n/n!$. Add the perturbation back. Now $(1+tQ)\pi^*L$ dominates the big difference. Bigness descends by generically finite pullback (CITED).

PROVED application in §5. For a generated Higgs chain $G_i$ the negative sum of the determinant classes of all tails weights $-\det G_i$ by $i+1$. Tracking all tails detects the null directions needed for the equality.

## Limits

CHECKED. On a product of projective lines $P=L=(1,0)$, $H=(0,1)$, $b=Q=1$, identity cover, all but rank equality hold and $L$ is not big. No verification here of the compact markings, curvature or orbifold cotangent comparisons producing the hypotheses.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen. Equality of extensive pressure coefficients need not remove an order-one remainder.
- Generalized abundance — ARGUED, untested beyond this setting. Look for a dominated nef class before appealing to equality of ranks.
