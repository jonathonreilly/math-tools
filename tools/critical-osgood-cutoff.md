---
name: Discrepancy-dependent cutoff at a singular initial time
does: Converts marginal small-field tails and exceptional path errors into uniqueness despite a nominal inverse-time coefficient.
use_when: A discrepancy starts at zero but ordinary Grönwall loses a logarithm and the exceptional event depends on the discrepancy.
kind: bound
field: Stochastic analysis
status: proved
checked: CHECKED by Codex by independently splitting the bad-event minimum, summing the three length costs and integrating the modulus. Stochastic reduction not replayed.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-sharp-factor-of-IID-threshold-for-the-free-Ising-model-on-regular-trees-September-26-2026/article.pdf §8, field tail, discrepancy cutoff and critical comparison
found: 2026-12-22
---

## Statement

**PROVED.** The deterministic implication used in §8 is as follows. On \(0\le t\le T<\infty\) let \(0\le V<K\), \(K>1\), be absolutely continuous, \(V(0)=0\), and \(\omega=\min(\sqrt t,1)\). For almost every positive time with \(V>0\) assume
\[
 V'\lesssim V+\sum_{r\ge1}(Q_r+L_r+\sqrt{VQ_r}),
 \quad 0\le Q_r\lesssim r S,\quad 0\le L_r\lesssim V,\quad 0\le S\lesssim V .
\]
For \(r\ge C_0/\omega\) also require
\[
 Q_r\lesssim r S e^{-c\omega r}+r^2 e^{-\alpha b^{\gamma r}},
 \qquad L_r\lesssim V e^{-c\omega r}+ e^{-\alpha b^{\gamma r}},
\]
with \(b>1\) and all constants positive and uniform on the horizon. For \(0<t\le t_*\le e^{-1}\) assume
\[
 S\lesssim t^{1/4}V+\min(V,e^{-c\log^2(1/t)}).
\]
Then \(V\equiv0\).

## Why it works

**PROVED.** In the paper \(V\) is the mean square difference of two posterior fields and \(S\) that of their edge log-response factors. A derivative vanishing linearly at zero gains \(t^{1/4}\) on \(|Y|,|Y'|\le t^{1/8}\). The bound \(E|Y|^p\le e^{Cp^2}t^{p/4}\) gives the exceptional probability by \(p\asymp\log(1/t)\). For this moment induction the pure-child terms have coefficient \(b\theta^p<1\) for \(p\ge3\), while every mixed multinomial has \(\sum r_i^2\le p^2-2(p-1)\). The second moment comes from [binary fusion](branch-information.md). Bounded discrepancies and the global \(L^2\) bound give the minimum, even for dependent copies.

**CHECKED.** Put \(I=1+\log(K/V)\) and \(J=\log^2(1/t)\). If \(V\le e^{-cJ/2}\), then \(I\ge cJ/2\). Otherwise \(e^{-cJ}/V\le e^{-cJ/2}\lesssim 1/J\). Thus the minimum costs \(O(VI/J)\). Split at \(R=\lceil C(\omega^{-1}+\log I)\rceil\), with \(C\ge C_0,\ \gamma C\log b\ge1,\ \alpha b^{\gamma C}\ge4\). Above \(R\) half the exceptional exponent already pays \(V^2\), and the other half is summable with all polynomial weights. Below \(R\) use the unweighted bounds. Summing the geometric tails as well gives costs
\[
 O(SR^2+V^2),\quad O(VR+V^2),\quad O(\sqrt{VS}R^{3/2}+V^{3/2})
\]
respectively. Only \(S/\omega^2\) needs the improvement. Consequently \(V'\lesssim VI(1+t^{-3/4}+1/(tJ))\) near zero and \(V'\lesssim VI\) later. The coefficient is integrable. On a positive interval \((\log I)'=-V'/(VI)\) is bounded below by an integrable function, contradicting divergence of \(\log I\) at its left endpoint.

## Limits

Replacing the log-squared exponent by a single logarithm gives a divergent integral in this proof. With only \(S=O(V)\), the inequality \(V'\le V/t\) admits \(V=t\). These show where the proof needs quantitative tails.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, untested.** Could compare two stochastic evolutions with common noise near zero flow time. First check whether the actual error is homogeneous in their discrepancy. A nonzero forcing at equality kills uniqueness by this route. Uniqueness of a flow alone gives no transfer gap.
- **Three-dimensional Navier–Stokes regularity · ARGUED.** Only a possible comparison device. A deterministic exceptional set cannot be assigned this probability without a separate estimate. No such estimate is supplied here.
