---
name: Uniform differentiation of superadditive interval costs
does: Extract one local density valid for every subinterval of a shrinking window.
use_when: Different coordinates are revealed at different speeds and an entropy increment depends on both endpoints.
kind: multiscale
field: Geometric measure theory and entropy
status: proved
checked: Codex checked the partition minorant and the uniformity using a covering estimate.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kakeya-maximal-conjecture-in-three-dimensions-September-23-2026/paper.pdf) §7, differentiation of entropy gaps and rectangular layering [TeX lines 150–270](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kakeya-maximal-conjecture-in-three-dimensions-September-23-2026/build/sections/50-entropy.tex#L150-L270)
found: 2026-12-22
---

## Statement

PROVED. On an interval let $0\le K(s,t)\le C(t-s)$ for $s<t$, with $K(s,u)\ge K(s,t)+K(t,u)$. There is measurable $0\le\phi\le C$ such that at almost every interior $a$, for every fixed finite $R>0$,
$$
 \sup_{[s,t]\subset[a-Rb,a+Rb]}\!
 |K(s,t)-\phi(a)(t-s)|=o(b)\quad (b\downarrow0).
$$

## Why it works

CHECKED. Take the infimum $m(s,t)$ of sums over finite partitions. Concatenation and insertion of a cut prove additivity, so $m=\int_s^t\phi$ for the derivative of a Lipschitz primitive. The excess $E=K-m$ is nonnegative and superadditive with infimal partition sum zero. On a compact interval partition to total excess below $\eta$. Aside from finitely many endpoints, arbitrarily small centered intervals with excess $>\epsilon$ times length can be chosen inside cells. A disjoint Vitali selection has total length at most $\eta/\epsilon$ by superadditivity. Equivalently use a fivefold covering and the same bound times five for outer measure. Send $\eta$ to zero. Centered excess is $o(b)$ almost everywhere and dominates every subinterval excess. Lebesgue differentiation bounds the additive error by the integral of $|\phi-\phi(a)|$ over the whole window. Intersect over integer $R$.

PROVED use. With a nested full observation $Q_t$ and its nested subcoordinates $S_t$, $K=H(S_t\mid Q_s,L)$ is superadditive for fixed $L$. For a layer $d_1<d_2$ with prior information between $(Q_{a_0},S_{d_1},L)$ and $(Q_{d_1},L)$, sandwich its entropy between $K(d_1,d_2)$ and $K(a_0,d_2)-K(a_0,d_1)$. Both have the same first-order expansion when the endpoints lie in the window.

## Limits

This bounds errors relative to $b$, not relative to arbitrarily short $t-s$. A growing number of layers can lose control. Discrete entropy profiles need a limiting linear upper bound first. I did not check removal of the extra frame conditioning.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no stand-alone application. A differentiable normalized profile can lose the entire fixed pressure defect on division by $\log D$.
- Anisotropic projection and restriction problems — ARGUED, untested beyond the paper. Check superadditivity after all auxiliary conditioning is fixed.
