---
name: Exponential localization for a count of conditional events
does: Bounds atypical extensive event counts under every squared vector from a low heat-bath spectral band.
use_when: An ordinary equilibrium tail may disappear after weighting by an unknown slow function.
kind: concentration
field: Probability
status: proved
checked: Codex checked the one-coordinate inequality, spectral norm maximization and two Wilson applications.
source: https://doi.org/10.5281/zenodo.25555998 Theorem 1, §§2–3 and Lemma 7
found: 2027-01-01
---

## Statement

PROVED. On a finite product of standard Borel spaces with any probability measure let $P_e$ average coordinate $e$ given the others and $H=\sum_e(I-P_e)$. On $m\ge1$ selected coordinates choose functions $0\le\phi_e\le1$, $P_e\phi_e\le q$ a.s. Let $N=\sum\phi_e$ and bound the oscillation of $N$ when coordinate $i$ alone changes by $K_i$ for every coordinate. For $0<q<\theta_0<\theta_1<\theta_2<1$ set $I(t)=(\sqrt{t(1-q)}-\sqrt{q(1-t)})^2$. If $a,\lambda\ge0$ and
\[
 \lambda+2\sum_i\sinh^2(aK_i/2)\le mI(\theta_0),
\]
then all $f\in{\rm ran}\,{\bf1}_{[0,\lambda]}(H)$ obey
\[
 \|{\bf1}_{N\ge m\theta_2}f\|^2\le \frac{\theta_1}{\theta_1-\theta_0}
    e^{-2a(\theta_2-\theta_1)m}\|f\|^2 .
\]

## Why it works

CHECKED. For $\kappa>0$ let $g>0$ solve $\kappa=g(1+g)/(g+q)$. Conditional expectation of $1/(1+g-\kappa\phi_e)$ is at most one by the chord between zero and one. Weighted Cauchy gives $H\ge\kappa N-mg$. Maximizing $\kappa\theta_0-g$ gives $I(\theta_0)$ by setting $g+q=\sqrt{\theta_0q(1-q)/(1-\theta_0)}$.

With $G=e^{aN}$ the exchangeable redraw-pair identity for $H[Gf]$ gives an upper bound $\operatorname{Re}\langle G^2f,Hf\rangle+2\sum_i\sinh^2(aK_i/2)\|Gf\|^2$. Take unit approximate top eigenvectors of $\Pi G^2\Pi$ on the low subspace $\Pi$. For these vectors the first term is at most $\lambda\|Gf\|^2+o(1)$. Comparing gives $E(N|Gf|^2)\le m\theta_0\|Gf\|^2+o(1)$. At least the fraction $1-\theta_0/\theta_1$ stays below the intermediate count, bounding the squared operator norm by $e^{2a\theta_1m}/(1-\theta_0/\theta_1)$. Apply that norm to every vector and remove $G$ on the upper tail.

## Limits

Applying the spectral cutoff to $H$ after multiplying by $G$ would be invalid. The conclusion controls $|f|^2$. It need not control the innovations divided by their possibly tiny total. A reverse comparison after hard conditioning requires more hypotheses.

## Tried on

- Wilson energy (2027-01-01), CHECKED. In a periodic 4D box of lengths at least four use all links and $\phi_e=1/2\pm(r_e X_e-r_e m(\beta r_e))/24$ with $r_e X_e$ the incident sum of half traces and $m$ the one-link axial mean. Then $q=1/2,\ K_i\le19$. Every fixed positive discrepancy between energy per site and the average conditional staple score costs exponentially small squared mass for modes through $R/V$ at fixed $R$.
- Wilson color (2027-01-01), CHECKED. Apply separately to the two translated small-ball events from [adjoint refresh](adjoint-refresh.md). The proportions remain small even for modes chosen after the sets are specified.
- Wilson redraw excess, CHECKED. With $Y=\beta r(1-X)$, conditional on a field of length $r>0$, the density ratio to a unit-rate gamma variable of shape $3/2$ is proportional to $\sqrt{(2\beta r-Y)_+}$. The resulting upper tail works as $q$. At $r=0$ the excess vanishes. This test alone misses a central configuration with all faces negative in one orientation and positive elsewhere, since each link is then already aligned with the majority of its staples.
