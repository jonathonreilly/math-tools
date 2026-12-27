---
name: Continuing the Euler logarithm by translated tests
does: Turn finite-order cancellation in smooth windows into a zero-free branch and use a real ray to orient its central germ.
use_when: An absolute product stops short and only a modulus or leading magnitude is known at the target.
kind: local-to-global
field: Analytic number theory
status: proved
checked: Codex verified the convergence exponents, sign and branch gluing by hand. The smooth trace estimate and the central volume input remain separate.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L1490-L1591 (General BSD, §3.1 and §1.1–2 for the sign and gluing)
found: 2026-12-27
---

## Statement

**PROVED** in the paper's setting. Let \(q_v\ge2\) with \(\sum_v q_v^{-1-\delta}<\infty\) for every \(\delta>0\), and at most \(d\) roots \(\lambda_{vj}\) per \(v\), of size at most \(q_v^\alpha\), \(\alpha\ge0\). Set \(c_v=\sum_j\lambda_{vj}\) and \(L(s)=\prod_{v,j}(1-\lambda_{vj}q_v^{-s})^{-1}\) initially for \(\Re s>\alpha+1\). Suppose for every compact interval \(I\) and \(\epsilon>0\) there exist \(k,C\) such that all smooth tests supported in \(I\) and \(X\ge2\) satisfy
\[
\left|\sum_v(\log q_v)c_v q_v^{-1}\psi(\log(q_v/X))\right|
\le C X^{\alpha-1/2+\epsilon}\|\psi\|_{C^k}.
\]
Then the Euler logarithm extends holomorphically to \(\Re s>b=\alpha+1/2\), with polynomial growth on closed vertical strips inside it. The continued product has no zeros there. If the logarithm is real on the initial real ray then \(L>0\) on the entire real ray \(s>b\).

If on a right half-disk at \(b\) one also has \(\log|L(b+z)|=r\log|z|+H(z)\) almost everywhere, \(r\) a nonnegative integer and \(H\) harmonic on the disk, the real-ray condition gives a holomorphic unit \(L(b+z)/z^r\) on the disk with value \(e^{H(0)}\).

## Why it works

**CHECKED.** Terms of power at least two are bounded on \(\Re s\ge b+\delta\) by a constant times \(\sum q_v^{-1-2\delta}\). For first powers choose a smooth compactly supported partition \(\sum_{m\in\mathbb Z}w(u-m)=1\). Use \(X=e^m\) and \(\psi(u)=w(u)e^{(1-s)u}/(m+u)\) for all large \(m\). Multiply by \(X^{1-s}\). With \(\epsilon=\delta/2\) the block costs \(O((2+|\Im s|)^k e^{-m\delta/2}/m)\) on the strip. Normal convergence and reflection give the branch. Choose holomorphic \(h\) with real part \(H\) and \(h(0)\) real. The continuous ratio \(L/(z^r e^h)\) has modulus one everywhere on the overlap and hence is constant. Its limiting phase on the positive ray is one.

## Limits

This does not prove sharp product convergence or supply the harmonic germ. Positive local factors alone miss intervening poles. For \(\zeta(s-1/2)\) all local factors at \(s=1\) are positive but the continuation crosses a pole at \(s=3/2\) and the value at one is negative. **CITED** Synthetic IV gives the central potential and volume, the earlier finiteness paper gives finite arithmetic factors. General BSD §§4–8 derive the smooth bound using Synthetic I, the Artin companion and earlier spectral and flag inputs. The window argument is independent of these constructions.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open.** Group signed connected contributions to the log partition ratio by logarithmic size after cancellation of the bulk. Require a summable window bound uniform on the chosen cutoff sequence. First test an individual smooth window with a freely translated cutoff. Bounds on separate absolute polymer sums, or analyticity with constants growing like the volume, fail this test. No Euler product for Wilson theory is assumed.
- **ARGUED · General Hasse–Weil continuation, open.** The gain stops at the central line. Crossing needs new information on that line.
