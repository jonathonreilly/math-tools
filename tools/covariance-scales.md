---
name: Integrated information in capped covariance observations
does: Sum a continuum of Gaussian information tests using a single matrix derivative budget.
use_when: A diffuse spectrum defeats fixed-scale probes and off-diagonal derivatives may be small.
kind: multiscale
field: Information theory
status: proved
checked: CHECKED by Codex by scalar integration, mixed eigenbasis expansion and trace weighting
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-dimension-free-logarithmic-Sobolev-inequality-for-subgaussian-log-concave-measures-September-23-2026/paper.pdf §7, integrated upper bound and covariance stability
found: 2026-12-22
---

## Statement

**PROVED** (finite estimate in the proof, smooth version). Let $Y$ have a smooth positive density on Euclidean space satisfying $2\lambda D(\nu\|\mu)\le I(\nu\|\mu)$ for its law $\mu$, all smooth probability tilts with finite Fisher information $I$, and $\lambda>0$. Take smooth bounded positive semidefinite real symmetric $R(Y)$ of finite size with bounded derivatives. Set
$$
 h_T(v)=\sqrt{1+Tv^2/(1+Tv^2/L)},\quad L\ge1,\quad Z_T=h_T(R(Y))G
$$
for independent standard Gaussian $G$ of matching size. Write $E_0=E\sum_i\|\partial_iR\|_F^2$ and let $E_*$ be its part in an eigenbasis with $\max(v,w)>2\min(v,w)$ for row and column eigenvalues. Then in nats
$$
 \int_0^\infty I(Y;Z_T)\frac{dT}{T^2}
 \le\frac{9(E_0-E_*)+4\log(1+L)E_*}{4\lambda}.
$$
Here $I(Y;Z_T)$ denotes mutual information. For any two positive semidefinite matrices $A,B$ of the same size, the integral with integrand $\|h_T(A)-h_T(B)\|_F^2$ is at most $\log(1+L)\|A-B\|_F^2$.

## Why it works

**PROVED** Apply the entropy inequality to the posterior density for each output. Gaussian fourth moments price each covariance derivative by $\|C^{-1/2}\partial_i C C^{-1/2}\|_F^2/(4\lambda)$ for $C=h_T(R)^2$. Its divided difference cancels the $T^2$ in the measure.

**CHECKED** The remaining multiplier is $(v+w)^2$ times the integral in $dT$ of the reciprocal of $\prod_{s=v,w}(1+Ts^2/L)(1+(1+1/L)Ts^2)$ with both factors counted at a tie. Keeping only the larger eigenvalue gives $4\log(1+L)$. For comparable positive eigenvalues keep $(1+T\min(v,w)^2)^2$ to get 9. Both zero costs zero. For stability integrate $|h'_T(v)|^2$ by $x=Tv^2$ to get at most $\log(1+L)$, then use Cauchy along the scalar segment and sum with squared overlaps between the two eigenbases.

**CHECKED** A converse for the distance integral follows separately. Write $b_v(T)=h_T(v)-1$ in $L^2(dT/T^2)$. Scaling gives $\|b_v\|=\sqrt{\kappa_L}v$ for $v\ge0$, where
$$
 \kappa_L=\int_0^L \frac{du}{(1+\sqrt{1+u})^2}>0
$$
by $u=T/(1+T/L)$ at $v=1$. The reverse triangle inequality gives $\|b_v-b_w\|\ge\sqrt{\kappa_L}|v-w|$. Expanding in the two eigenbases with weights $|\langle e_i,f_j\rangle|^2$ gives a lower bound $\kappa_L\|A-B\|_F^2$ for the matrix distance integral. This does not lower bound mutual information.

## Limits

**PROVED** If $\partial_i R=(H_iR+RH_i)/2$ with symmetric $H_i$, then $E_*\le(9/4)E\sum_i\|[H_i,R]\|_F^2$ by the eigenvalue ratio. The cap must stay fixed until that error vanishes for a cap-independent limit. I did not check the paper's lognormal lower-bound limit.

## Tried on

- **CHECKED** Yang–Mills (2026-12-22), the integrated distance between projections $P,Q$ is exactly $\kappa_L\|P-Q\|_F^2$ since $h_T(P)=I+b_1(T)P$. Even on two orthogonal rows this only reweights the variance. A constant matrix can carry many modes and zero information. A separate [squared Gaussian tilt](gaussian-purity.md) gives a two-sided information comparison. **ARGUED** The mixed-matrix version is worth testing only if one has a cheaper derivative estimate, especially on noncomparable eigenvalues.
