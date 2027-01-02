---
name: Masking two different means toward one symmetric mixture
does: Produce nearly indistinguishable partially observed Gaussian laws while retaining a prescribed independent mask component pointwise.
use_when: An adversary can hide but cannot replace values and must preserve a fixed fraction of every mask pattern.
kind: counterexample
field: Robust statistics
status: proved
checked: CHECKED by Codex by bounding the score curvature, minimizing the hyperbolic cosine factor and deriving an explicit tail estimate.
source: https://arxiv.org/pdf/2612.36050v1 §§4.1–4.3, pp. 26–30 and Appendix A.1, pp. 58–60
found: 2026-12-26
---

## Statement

PROVED. Take $d\ge1$, $v=\mathbf1/\sqrt d$, $0<\epsilon\le1$, $0<r\le\epsilon/32$, $\theta=\pm r$. For $X\sim N(\theta v,I)$ one can reveal a subset $S$ of coordinates with conditional probabilities $K_\theta(S|x)\ge(1-\epsilon)2^{-d}$ for **every** $S,x$, yet make the revealed data nearly identical for the two signs. Both are within $\exp(-\Omega(d\epsilon^2/r^2))$ in total variation of the same experiment which draws from the equal mixture with means $\pm h v$, $h=2r/\sqrt\epsilon$, and reveals each coordinate by independent fair coins.

Set $l=\epsilon/(16r)$. Outside $\|x-\theta v\|\le l\sqrt d$ use fair coins. Inside choose one common $t=\pm h$ with equal probabilities and independently reveal coordinate $i$ with probability
$$p_i(t)=\min(1,\tfrac12\varphi(x_i-t/\sqrt d)/\varphi(x_i-\theta/\sqrt d))$$
for standard Gaussian density $\varphi$.

## Why it works

CHECKED. Inside the ball the log ratio is at most $3\sqrt\epsilon/16$, so $p_i<2/3$. Let $f$ be the log probability of the specified pattern conditional on $t$. Each revealed term has second derivative $-1/d$. Each hidden term has second derivative at least $-6((x_i-\theta/\sqrt d)/\sqrt d-(t-\theta)/d)^2$. Thus $f''\ge-13l^2$. Taylor-expand at $\theta$ and average **after** exponentiating. Relative to fair coins this gives
$$e^{-26h^2l^2-\theta f'(\theta)}\cosh(hf'(\theta))\ge e^{-26h^2l^2-(r/h)^2}\ge e^{-3\epsilon/4}.$$
Here $\log\cosh y-by\ge-b^2$ for $|b|\le1/2$ by minimizing over $y$. Without the ball cutoff the revealed subdensity is the minimum of the source density and half the target density in each coordinate. The excess under the latter requires a standard normal fluctuation of at least $1/(2|\Delta|)$ for shift $|\Delta|\le3r/\sqrt{d\epsilon}$. Summing costs at most $(d/2)e^{-d\epsilon/(72r^2)}$. Restoring the cutoff adds at most $\Pr(\chi_d^2>l^2d)\le e^{-dl^2/8}$ by the Gaussian exponential moment.

## Limits

ARGUED. The shared sign and the substitution on outliers are essential for this proof. Matching each coordinate separately does not suffice for the pattern floor. I did not audit the regression extension or the large-contamination regime.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, untested. A common sign could symmetrize two opposite seam perturbations. Reject a direct use of the curvature bound if its sum grows with the number of seam links or if the mixture changes the gluing law.
