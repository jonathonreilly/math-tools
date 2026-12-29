---
name: Matching self and cross transport errors by a noisy midpoint
does: Turns a signed second-moment drift into two nonnegative regression errors, allowing a singular input law.
use_when: A direct entropy comparison of the self coupling is infinite but the reference is Gaussian.
kind: decay-and-gaps
field: Entropic optimal transport
status: proved
checked: CHECKED by Codex — checked conditional independence, Gaussian integration by parts and cancellation of both cross coefficients.
source: https://hexagonmath.org/2612.09622v1 §4, Gaussian optimal plan and time integral
found: 2026-12-28
---

## Statement

PROVED. Let $\epsilon>0$, $q$ any probability on $\mathbb R^d$ with finite second moment and $\gamma$ a centered Gaussian of diagonal covariance $\beta_i>0$. For each pair of marginals take the coupling maximizing $E(X\cdot Y)-\epsilon\,{\rm KL}(\pi\mid q\otimes p)$, with $p$ the second marginal. Use $(X,X')$ for $q,q$ and $(X,Y)$ for $q,\gamma$. Set $V(X)=E[Y-X'\mid X]$, $Z=(X+X'+\sqrt\epsilon G)/2$ for independent standard Gaussian $G$, $w=E[X\mid Z]$, $g=E[X\mid Y]$. For each coordinate suppress the index and choose $0<\rho<1$ with $\beta(1-\rho^2)=\epsilon\rho$. Then
$$\beta-E X^2-(\rho+\rho^{-1})E[XV]=\rho^{-1}E[((1+\rho)w-2\rho Z)^2]+E[(\rho Y-g)^2].$$

## Why it works

CHECKED. The self coupling is a Gaussian distance kernel times identical factors. Completing squares with the conditional density of $Z$ makes $X,X'$ conditionally iid. Hence $Ew^2=EXX'$ and $EwZ=(EX^2+EXX')/2$. The first square with its prefactor becomes $(\rho+\rho^{-1})EXX'-2EX^2+\epsilon\rho$. The reverse Gibbs mean satisfies $\epsilon\partial_i g_i=\operatorname{Var}(X_i\mid Y)$. Integrate against $\gamma$ to obtain $EX^2-Eg^2=(\epsilon/\beta)EXY$. The two $a=\rho+\rho^{-1}$ terms now combine as $-aE[XV]$.

## Limits

The means condition on the entire vector. The paper uses the optimal-plan factorization, Gaussian logarithmic Sobolev inequality and entropy evolution for its flow theorem. I did not verify all those analytic steps. Avoid replacing the cross marginal by a non-Gaussian one without redoing integration by parts.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Open. For a normalized Wilson two-slice kernel try a latent midpoint and a second coupling whose reverse response has the matching coefficient. Test first on a single plaquette with both the fundamental and adjoint observables. Reject if their conditional variances leave an additive constant per plaquette. The Euclidean Gaussian identity by itself is group blind.
