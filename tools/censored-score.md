---
name: Composing a censoring correction with a residual score
does: Obtain a site-additive score whose conditional bias contains only products of nuisance errors.
use_when: Sites have different baseline and censoring laws but share a treatment contrast in a fixed basis.
kind: comparison
field: Semiparametric statistics
status: proved
checked: Codex rederived the censoring sign by integration and the residual expansion for continuous hazards.
source: https://arxiv.org/pdf/2612.36215v1 pp. 6–8 and 37–39, equation (3), Lemma 5 and Theorem 6
found: 2026-12-28
---

## Statement

PROVED · State the continuous, no-ties case. Work within each site conditional on separate training data. Let $Z=(X,W)$, $W$ binary with $0<e_0(X)=P(W=1\mid X)<1$. Event and censor times $T,C>0$ are independent given $Z$, with continuous hazards and positive survivals $S_0,G_0$ through horizon $L$. Use fixed candidate continuous hazards, censoring hazard $c$, survivals $S,G$ positive there, and assume all integrals finite. Write $\pi(s)=1-S(L)/S(s)$ and use subscript zero for truths. Let $U=\min(T,C)$, $\Delta=1_{T\le C}$, $N_C(s)=1_{U\le s,\Delta=0}$. Set
$$Y^*=\frac{\Delta 1_{U\le L}}{G(U)}+\int_0^{U\wedge L}\frac{\pi(s)}{G(s)}(dN_C(s)-c(s)\,ds),$$
taking the first term as zero off the observed event. Let $m_0(X)=P(T\le L\mid X)$ and suppose the treated minus untreated risk given $X$ equals $\tau(X)=\phi(X)^T\beta_0$ at all sites. For arbitrary candidates $e,m$, put $d_e=e-e_0,d_m=m-m_0$. Then
$$E[(W-e)(Y^*-m-(W-e)\tau)\mid X]=d_ed_m-\tau d_e^2+E[(W-e)b(Z)\mid X],$$
$$b(Z)=\int_0^L S_0(G_0/G)(\pi_0-\pi)(c-c_0)\,ds.$$

## Why it works

CHECKED · Since $(G_0/G)'=(G_0/G)(c-c_0)$, integrate the excess weight of each observed event from zero to its event time. Swapping the order yields $S_0\pi_0$ times this derivative. The augmentation contributes $-S_0\pi$ times it. Now substitute $E[Y^*|Z]=m_0+(W-e_0)\tau+b$ and expand using $E[W-e_0|X]=0$.

Use inner folds to generate training pseudo-outcomes for $m$ and hold out the entire outer fold from fitting. With $z_i=(W_i-e_i)\phi_i$ send sums of $z_i z_i^T$ and $z_i(Y_i^*-m_i)$. Invert the pooled first sum if nonsingular and multiply by the pooled second.

## Limits

A causal reading also requires consistency and conditional exchangeability within sites. A correct censoring or event model kills only $b$. A common misspecified basis can change the target. I did not check the asymptotic remainder bounds, intervals or simulations.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No direct use. Orthogonality to estimation error is not a bound on the deterministic Wilson defect.
