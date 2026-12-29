---
name: Gaussian fields with the constant mode removed
does: Realizes a quadratic penalty on a phase mean through a local random linear source.
use_when: A variational problem needs the square of each component mean before averaging mixtures.
kind: comparison
field: Statistical mechanics
status: proved
checked: CHECKED by Codex for the covariance cancellation and the order of the box limits.
source: https://hexagonmath.org/2612.07648v1 §5.1, Lemma 5.2 and equations (12)–(14), pp. 7–9
found: 2026-12-28
---

## Statement

**PROVED.** Use zero-field unit \(O(N)\) spins \(S=(X,Y)\) on \(\mathbb Z^d\), Haar single-site law, nearest-neighbor weights \(e^{\beta S_x\cdot S_y}\), \(N\ge2,d\ge1,\beta>0\). Assume the largest stationary mean length \(m>0\). Fix \(Q\in\mathbb R^{N-1}\) with \(|Q|<m,\ K\ge1,\ s>0\). On an even torus of volume \(V=L^d\), let \(B_R\) average translates over \(\{0,\dots,R-1\}^d\), \(C=I-B_R^*B_R\). Use independent centered Gaussian coordinate fields with covariance \(C\). Write \(P_L\) for the unperturbed expectation. For
\[
W=t\sum_x[sX_x+(K-1)X_x^2+2K Q\cdot Y_x]+\sqrt{2Kt}\sum_x g_x\cdot Y_x
\]
the successive upper and lower limits, \(L\to\infty,\ t\downarrow0,\ R\to\infty\) in that order, of
\[
(tV)^{-1}\mathbb E_g\log P_L(e^W)-(K-1/N+K|Q|^2)
\]
equal \(\sup_\mu[s\mu X_0-\mu X_0^2+1/N-K|\mu Y_0-Q|^2]\) over Gibbs phases ergodic under even translations. Here \(\mu X_0^2\) denotes the second moment.

## Why it works

**CHECKED.** Jensen adds \(Kt(\|Y\|^2-\|B_RY\|^2)\) to the deterministic exponent. Use \(|Y|^2=1-X^2\) and conserved spatial sum to complete the square. Convexity bounds the secant by a tilted expectation. At fixed range and vanishing tilt its limit is Gibbs. Jensen within each phase bounds the negative square from above by the negative square of the phase mean.

For the reverse bound the paper tiles separated cubes and uses conditional log normalizers with a surface entropy error. At fixed cube and range the order-\(t\) term from the linear noise is \(K\) times the contraction of the conditional covariance of \(Y\) with \(C\). Send volume to infinity before removing \(t\), then grow the cubes. Conditional means converge in the interior to the same phase mean by tail triviality. Their product contributes zero since \(C\mathbf1=0\), with boundary error vanishing at fixed \(R\). The remaining term is \(K\mu(|Y_0|^2-|(B_R Y)_0|^2)\) averaged over parities. Mean ergodicity across parities with common means gives the result.

## Limits

**PROVED inputs** in §§3–4 include the phase properties. I did not verify their entire derivation or the later analytic continuation. This argument has no uniform convergence rate. A soft penalty at fixed \(K\) does not impose the constraint exactly.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED, open as a phase test.** Couple to a bounded traced plaquette observable and subtract the local variance term explicitly. First test whether a suspected pair of phases differs in that observable and whether the block average has cutoff-uniform variance decay. A vanishing mean difference or an uncontrolled convergence scale kills the proposed use. The penalty alone also works for Abelian spins.
