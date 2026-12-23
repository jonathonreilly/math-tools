---
name: Great-circle redraw under a linear tilt on the three-sphere
does: Compare random circle conditional variance to full variance uniformly in the strength of a single linear field.
use_when: A Haar orbit argument loses unitarity after weighting the sphere by an exponential of one coordinate.
kind: comparison
field: Probability on compact groups
status: claimed
checked: CHECKED by Codex by hand. Lean checked only the ordered-ring inequalities in work/Checks.lean. The analytic extension is new to this scan.
source: [115 · orbit calculation](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000115-reversible-circuits-spectral-gap/tex/ring.tex#L49-L75) and [114 · conjugated projections](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000114-t-wise-independence-linear-rounds/tex/angles.tex#L21-L23) inspire the comparison. Neither source states it.
found: 2026-12-22
---

## Statement

**ARGUED · independent extension of [orbit-angle](orbit-angle.md).** Identify $SU(2)$ with the unit quaternions $S^3$. Let $\mu_t(dx)=e^{t x_0}\sigma(dx)/Z(t)$, $\sigma$ uniform probability, $x_0$ the real part, $0\le t<\infty$. For a uniform imaginary unit $a\in S^2$ let $P_a$ redraw $x$ on the circle $\{e^{a\theta}x\}$ with density proportional to $e^{t(e^{a\theta}x)_0}$ relative to uniform angle. For every real $f\in L^2(\mu_t)$,
$$
\operatorname{Var}_{\mu_t} f\ \le\ 13116\,E,\qquad
E=\mathbb E_a\|(I-P_a)f\|_{L^2(\mu_t)}^2 .
$$
The reverse comparison $E\le\operatorname{Var}_{\mu_t}f$ costs one. The numerical constant is deliberately loose. No uniform bound for a fixed single circle is claimed.

## Why it works

**CHECKED by hand.** Each circle average is conditional expectation by disintegration of Haar measure. Thus $K=\mathbb E_aP_a$ is reversible and $E$ is half the integral of $(f(x)-f(y))^2$ under $\mu_t(dx)K(x,dy)$. Let $\theta$ denote geodesic distance and $R$ the maximum real part on the circle through $x,y$. Off the null set $y=\pm x$,
$$
\frac{K(x,dy)}{\mu_t(dy)}
=\frac{Z(t)}{2I_0(tR)\sin^2\theta},\qquad
I_0(u)=\pi^{-1}\int_0^\pi e^{u\cos s}\,ds .
$$
Indeed $ax$ is uniform on the unit tangent sphere. Folding the angle gives density $1/\pi$ before the tilt, against $(2/\pi)\sin^2\theta$ for Haar. Along the circle the real part is a shifted cosine of amplitude $R$.

**Core.** Put $C=\{t(1-x_0)\le48\}$. For $t\ge1$ integration over $x_0\in[1-1/t,1]$ with density $(2/\pi)\sqrt{1-x_0^2}$ gives $Z(t)\ge 4e^t/(3\pi e\,t^{3/2})>e^t/(8t^{3/2})$. Also $I_0(tR)\le I_0(t)\le e^t/\sqrt t$ by $1-\cos s\ge2s^2/\pi^2$ and the Gaussian integral. For $x,y\in C$, $\sin^2\theta\le |x-y|^2\le384/t$ by the triangle inequality through the pole. Hence the density ratio is at least $1/6144$. For $t<1$ use $Z(t)\ge1$ and $I_0(tR)\le e$.

For the angle $s$ from a maximizing point with density proportional to $\sin^k(s)e^{-u(1-\cos s)}$ on $[0,\pi]$, $u\ge0$, $k=0,2$,
$$
\Pr[u(1-\cos s)\ge b]\le 2^{k+1}e^{-b/2}.
$$
Apply exponential Markov at $1/2$. To bound the integral with $u/2$, substitute $s=2v$ and use $1-\cos(2v)\ge2(1-\cos v)$ on $[0,\pi/2]$ and $\sin(2v)\le2\sin v$. Thus $\mu_t(C)>1/2$ by $k=2$. Subtract the conditional mean on $C$ from $f$. The core pair integral gives $M=\int_C f^2\,d\mu_t\le12288 E$.

**Tail.** The tangent component toward the pole has normalized coordinate $U$ uniform on $[-1,1]$ away from the poles. Then $R^2=x_0^2+(1-x_0^2)U^2$. When $U^2\ge1/2$, $1-R\le(1-x_0)/2$ by dividing $1-R^2$ by $1+R$. The same bound holds at the poles. From $x\notin C$ this gives $t(R-x_0)>24$. The chance that the redraw misses the maximum by at least $12/t$ is at most $2e^{-6}<1/128$ by $k=0$. Hence from the tail the event $t(y_0-x_0)\ge12$ has probability at least $(1-1/\sqrt2)(1-1/128)>1/4$. The reversed event from **any** point has probability at most $1/128$ since the starting coordinate is at most the maximum.

Use these directed uphill pairs once. Reversibility supplies their disjoint reversals and cancels the factor $1/2$. Write $B=\int_{C^c}f^2\,d\mu_t$. Since $(f(x)-f(y))^2\ge f(x)^2/2-f(y)^2$, we get $E\ge B/8-(M+B)/128$. Now $\operatorname{Var} f\le M+B\le13116 E$. **CHECKED in Lean** only the square inequality and the last linear combination (tailSquare and joinRegions). The integral estimates have no kernel proof.

## Limits

The axis must be independent and uniform. A minorization on the whole sphere from the displayed density would lose a factor of order $t$. The uphill argument avoids that loss. One linear tilt is essential to this proof. A mixture of separated peaks can retain slow labels.

## Tried on

- **CHECKED by hand · Wilson one-link law (2026-12-22), worked locally.** Fix all other links on a periodic lattice of sides at least three. Each incident plaquette contributes a real linear functional of the link quaternion, including inverse occurrences since inversion is conjugation. Sum them and rotate the pole. Uniform tangent directions make the kernel rotation covariant. Conditioning and summing gives the same comparison between the two sums of single-link Dirichlet forms for every cutoff and volume. For a quick veto, keep the same stationary law but make the auxiliary physical transition hold with probability $1-1/D$. The link variance comparison is unchanged while that transition can become arbitrarily slow. Even a comparison of two update generators says nothing by itself about physical time. A bound for the full Wilson variance or transfer matrix remains open.
- **CHECKED by hand · large tilt (2026-12-22).** The loss ratio for a transverse linear coordinate under uniform axes tends to $1/3$, by isotropy and the vector calculation in [tilted-angle](tilted-angle.md). Thus any constant in this comparison valid for every tilt must be at least three. The upper constant here is far from sharp.
