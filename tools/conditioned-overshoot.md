---
name: Conditioning a successful renewal trial at a distant height
does: Amplify a subpower reward event and retain a power saving after conditioning on an exact renewal.
use_when: Jump sizes have an infinite mean and the cost of exact conditioning could exceed the gain from independent trials.
kind: concentration
field: Renewal theory
status: proved
checked: Codex checked the height convolution for general index above one half and the trial exponents. Localized walk moments are inputs.
source: 237.04 localized length seed https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Mass-and-covering-exponents-for-fixed-length-honeycomb-walks-September-26-2026/build/sections/03_sewing.tex#L826-L893 · 237.04 overshoots and typical finite bridges https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Mass-and-covering-exponents-for-fixed-length-honeycomb-walks-September-26-2026/build/sections/04_renewal.tex#L19-L173
found: 2026-12-22
---

## Statement

**CHECKED** General form of the **PROVED** argument at \(\alpha=3/4,\ d=4/3\). For iid pairs of positive integer heights and nonnegative rewards define \(U_k,V_k\) as their partial sums starting at zero. Let \(\mathcal H_m\) be the event that \(U\) hits \(m\), and \(W_m\) the reward then. Suppose \(1/2<\alpha<1,\ d>0\),
\[
 B_m=P(\mathcal H_m)\asymp(1+m)^{\alpha-1},\qquad
 P(W_m\ge m^{d-\xi}\mid\mathcal H_m)\ge m^{-o(1)}
\]
for every small fixed \(\xi>0\) and all large \(m\). Then for every \(\epsilon>0\) some \(c>0\) satisfies
\(P(W_H<H^{d-\epsilon}\mid\mathcal H_H)=O(H^{-c})\).
No upper reward bound is needed. At the walk exponents the paper gives \(c=\epsilon/32\) for \(0<\epsilon<1\).

## Why it works

**CHECKED** Let \(I\) be the height law. The renewal identity at \(e^{-1/h}\) gives \(P(U_1>h)\lesssim h^{-\alpha}\). In a trial ending just above \(h\), count good renewals in \([h/2,h]\) with reward at least \(h^{d-\xi}\), using the seed with half the slack. The expected count is \(\ge h^{\alpha-o(1)}\). All renewals up to \(h\) have count second moment \(O(h^{2\alpha})\) by restarting at the earlier one. A trial thus succeeds with probability at least \(h^{-o(1)}\). Its overshoot endpoint exceeds \(x\ge2h\) with probability \(O((h/x)^\alpha)\) by summing the last renewal at or below \(h\).

Take \(h=\lfloor H^{1-\theta}\rfloor,\ R=\lfloor H^{1-\theta/2}\rfloor,\ K=\lfloor H^{\theta/16}\rfloor\) with \((1-\theta)(d-\xi)>d-\epsilon\). Run \(K\) fresh trials. All fail with stretched-exponentially small probability. Total advance exceeds \(R\) with probability at most \(CK(hK/R)^\alpha=O(H^{-(7\alpha-1)\theta/16})\).

At the first renewal \(U_\tau>R\), the prefix density under conditioning is \(B_{H-U_\tau}/B_H\), taking negative subscripts as zero. It is bounded on \(U_\tau\le H/2\). For the rest, sum over the crossing jump \(l\ge H/2-R\). The cost is bounded by
\[
 B_H^{-1}\sum_{l\ge H/2-R} I_l\,
 \sup_{n\ge0}\sum_{0\le i\le\min(R,n)} B_i B_{n-i}
 \lesssim H^{1-2\alpha}R^{2\alpha-1}.
\]
Split at \(n=2R\) and use the full convolution below it, \(O(R^\alpha n^{\alpha-1})\) above it. On the remaining event success already lies inside the conditioned prefix.

## Limits

The conditioned overshoot saving disappears at \(\alpha=1/2\) in this proof. Conditioning individual trials in advance destroys independence. A seed on a sparse subsequence requires a new lower bound on the count. Nonnegative rewards ensure that a success persists.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Cutting a Wilson cylinder retains a boundary field. The resulting kernels do not provide scalar iid renewal heights with this law.
