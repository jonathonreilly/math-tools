---
name: Single-run calibration under a conditional divergence budget
does: Reduce a family of robust binary tests to the same nominal error test at a smaller prespecified threshold.
use_when: Only one binary outcome per case is affordable and the adversary can change the conditional input distribution.
kind: bound
field: Statistical learning
status: proved
checked: CHECKED by the reader, a direct weak duality argument and the flat-conjugate exception.
source: https://arxiv.org/pdf/2612.40035 §§3.2–3.4, pp. 4–6 and Apps. B, D, E, pp. 13–16
found: 2026-12-26
---

## Statement

**PROVED** For finitely many fixed rules, draw independent identically distributed cases $(X,C)$ and one binary error $Y$ for each rule per case. Preserve the law of $X$ and the error channel given $(X,C)$. Allow the conditional law of $C$ to change by a density $w\ge0$ with $E(w\mid X)=1$ and $E(f(w)\mid X)\le\rho$, for convex $f$ on $[0,\infty)$, $f(1)=0$, $\rho>0$. For fixed $\eta>0,\nu\in\mathbb R$, write
\[
d(y)=\nu+\eta\rho+\eta f^*((y-\nu)/\eta),\qquad f^*(s)=\sup_{w\ge0}(ws-f(w)).
\]
Require finite $a=d(0)<b=d(1)$. Worst error is at most $a+(b-a)P(Y=1)$. For target $0<\alpha\le1$, choose a pair before sampling with $t=(\alpha-a)/(b-a)\ge0$. Reject nominal nulls $P(Y=1)>t$ with familywise error $\delta$. With probability at least $1-\delta$ all rejected rules have worst error at most $\alpha$.

## Why it works

**CHECKED** Multiply $Y-\nu$ by $w$ and apply Fenchel's inequality, then average. This bypasses strong duality. Every normalized binary score equals $Y$ itself. To maximize the common threshold by bisection use the convex perspective constraint $(1-t)a+tb\le\alpha$ for fixed $t\in[0,1]$. A certified feasible pair suffices. For $n$ cases and $L$ rules, rejecting when the sample error plus $\sqrt{\log(L/\delta)/(2n)}$ is at most $t$ works by Hoeffding and a union bound.

## Limits

If $a=b$, use the constant bound directly. E.g. the Pearson conjugate is flat below $-2$, so finiteness alone does not justify (18). Multiple runs averaged before the transform lose the binary identity. I did not check the experiments or attainment of the optimum.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — No use seen for a proof of the pressure bound. A finite-sample confidence statement cannot supply a deterministic uniform estimate.
