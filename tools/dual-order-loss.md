---
name: Quadratic negative error for dual order observables
does: Bounds a possibly negative dual-cone correlation by the square of a density error.
use_when: A log-supermodular coupling is close to independence but the observables are only dual to increasing functions.
kind: decay-and-gaps
field: Correlation inequalities
status: proved
checked: CHECKED by Codex by hand for the transport identity, rectangular minor sign and constant. Scaling-limit hypotheses not replayed.
source: https://doi.org/10.5281/zenodo.25643977 §2.6 Lemma 2.10 pp. 12–13, application to Theorem 2.7
found: 2026-12-28
---

## Statement

**PROVED** inside the Ising argument. **CHECKED** finite form. Let $\mu,\nu$ be full-support laws on finite partially ordered sets. A coupling has density $p$ relative to $\mu\otimes\nu$, $|p-1|\le q<1$. For every $x\le x'$, $y\le y'$ suppose
$p(x',y')p(x,y)\ge p(x',y)p(x,y')$.
If $E_\mu[gF]\ge0$ for all increasing $F$ and $E_\nu[hG]\ge0$ for all increasing $G$, then
$$ E_p[g(X)h(Y)]\ge-\frac{q^2}{1-q}\|g\|_{L^1(\mu)}\|h\|_{L^1(\nu)}.$$

## Why it works

**CHECKED.** Constants of both signs force centering. By **CITED** monotone transport, move $g_-\mu$ to $g_+\mu$ along ordered pairs, with mass $\|g\|_1/2$. Do the same for $h$. Integration against both signed measures becomes integration of $a-b-c+d$, with $a,d$ the upper and lower corners and $b,c$ the crossed values. Since
$$d(a-b-c+d)=ad-bc+(b-d)(c-d)\ge-4q^2,$$
the two half masses give the result. Thus a density error $O(e^{-mt})$ costs only $O(e^{-2mt})$ on the negative side. In the source this disappears when taking the first mass coefficient. Dual representatives are obtained by orthogonal cone decomposition.

## Limits

**CHECKED.** Small covariance for a few observables does not give an all-assignment density bound. The minor sign is essential. Self-duality alone allows two independent copies.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, failed for a naive order.** For a shared link with collinear diagonal staples the Boltzmann term can contain $\exp(\beta\cos(x-y))$. Its mixed log derivative is $\beta\cos(x-y)$, negative near opposite angles. Test any proposed gauge-invariant order on the actual integrated kernel. This failure concerns the angle order only.
