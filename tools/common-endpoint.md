---
name: One endpoint localized in infinitely many moving frames
does: Convert an unconditional sum of squared velocity errors and a logarithmic speed bound into simultaneous localization at infinitely many scales.
use_when: A different frame is chosen at each stopping level and neither its fitted slope nor the number of marks is bounded uniformly.
kind: multiscale
field: Stochastic localization in viscosity solutions
status: proved
checked: Codex derived the abstract stopped-walk implication, the visit bound and both weak-limit inequalities. The PDE hypotheses generating the walks were not fully audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Interior-C1alpha-Estimates-for-Infinity-Harmonic-Functions-October-4-2026/interior-c1-infinity-harmonic.pdf §6.2, change of frame and logarithmic velocity estimate, §7, stopped walks and joint limiting law
found: 2026-12-26
---

## Statement

**PROVED** The following isolates the probabilistic part of the paper's argument. Set \(r_j=2^{-j}\). For each \(N\) let a stopped walk in a common compact space-time box in \(\mathbb R^m\times[0,T]\) start at time 1 and have pre-stop increments
\[
 \Delta t=\epsilon_N\xi,\qquad \Delta x=\epsilon_N(\xi Q+e).
\]
The signs are conditionally fair given the past, \(Q\) is predictable and \(e\) may depend on the sign. The dyadic mesh \(\epsilon_N\le r_N/4\) divides all levels through \(N\). Stop no later than the first hit of \(r_N\), marking success if that level is reached at the stop. Assume success has probability at least \(3/4\) and \(\mathbb E\sum_{\rm before\ stop}|e|^2\le B\) uniformly.

Mark the first hit of \(r_j\) or the original stop if earlier. Choose a past-measurable slope \(p_j\) there with \(|p_j|\le C_j\) independent of \(N\). On reaching \(r_j\), use the frozen frame
\[
 s=t/r_j,\qquad y=(x-x_j-p_j(t-r_j))/r_j,\qquad h=\epsilon_N/r_j .
\]
Assume that before the first subsequent hit of \(s=M\), \(|y|\ge K\) or the original stop, \(|Q-p_j|\le C(1+\log(K+M+2)+|\log s|)\) for all integers \(M,K\ge2\), uniformly in \(j,N\).

Then a subsequential limit of the joint laws of the stop, success flag and all marks and slopes has probability at least \(1/2\) of success at time zero with
\[
 |x_{\rm end}-x_j+p_j r_j|\le K_0 r_j
\]
for infinitely many \(j\), for one fixed \(K_0<\infty\). Fill unobserved coordinates with fixed dummy values in the compact ranges.

## Why it works

**CHECKED** In the frame, the increment is \(h(\xi(Q-p_j)+e)\). Error velocities are unchanged. Conditional on arriving at the mark the free time walk starts at 1. In the interval of \(m'=M/h\) steps its escape probability before a return to level \(k\) is \((1/k+1/(m'-k))/2\ge2/m'\). Thus expected visits to any level are at most \(m'/2\). The right-endpoint sums for \(|\log s|^2\) on \((0,1]\) are bounded by its integral. Consequently the expected squared variation of the martingale part is \(O_M((1+\log(K+M+2))^2)\) and \(\mathbb E h^2\#\mathrm{steps}=O(M^2)\). Take the segment empty on a missed mark. Cauchy–Schwarz then bounds expected total error travel by \(O_M(\sqrt B)\) **without conditioning the error budget on arrival**.

Doob's inequality and Markov's inequality give horizontal exit probability at most \(C_M(1+\log(K+M+2)+\sqrt B)/K\). Time exit costs at most \(1/M\). Fix \(M\ge8\), then \(K=K_0\) making the first probability at most \(1/8\). At each mark success with localization has probability at least \(1/2\).

Keep all marks and the terminal point in one countable compact product. In the prelimit use the actual terminal time in the closed event \(|x_{\rm end}-x_j-p_j(t_{\rm end}-r_j)|\le K_0r_j\) together with success. Portmanteau retains the lower bound for each fixed \(j\). Each tail union has probability at least \(1/2\), so the limsup does too. No independence across marks is used.

## Limits

In the paper [optimizer drift](optimizer-drift.md) pays for \(e\). A uniform upper bound and lower expectation for the drift variable force contact at each fixed mark if that variable tends uniformly to \(-\infty\) on compact subsets of an open noncontact region. Indeed positive limit mass there would give positive prelimit mass by the open-set inequality. This direction of Portmanteau differs from the localization step. Separate limits for different marks could lose the common endpoint. The abstract lemma alone gives no contact or PDE.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use seen. A family of good volumes need not be marks of a single process with a uniform error bound. Test projective consistency before inferring an identified phase. For sharper infinity-harmonic gradient regularity, the first test is a power-law gain in the frame error beyond bounded localization.
