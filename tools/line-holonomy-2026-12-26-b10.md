---
name: Summing spins along a conditionally independent line
does: Bound a holonomy density and the cost of Gauss projection with a geometric spin sum that stays bounded already at length proportional to coupling.
use_when: A trace requires all spins and each link on a path has a translated exponential tilt after conditioning.
kind: decay-and-gaps
field: Compact group harmonic analysis and lattice gauge theory
status: conditional
checked: CHECKED by hand the Bessel bound, Fourier sum, Wilson conditioning and comparison. CITED the predecessor's crossed operator estimate. The new group argument is separate from the paper.
source: https://hexagonmath.org/2612.07056v2 §4.3 and §6.4 (conditional averaging motivation only) | Read-only library, line-holonomy and staple-commutator, Statement and Why it works (2026-12-22)
found: 2026-12-26
---

## Statement

CHECKED improvement of the library entry. Condition on an exterior. Let $H=g_1\cdots g_n$ be a product of independent SU(2) variables, each an arbitrary fixed left and right translate of Haar probability tilted by $e^{\kappa_i\operatorname{Re}g}$, $0\le\kappa_i\le A$, $\operatorname{Re}g=\operatorname{tr}g/2$. Inversion is allowed. Put
$$t=\frac{3}{2A+3},\quad x=e^{-nt},\qquad
\delta_n=\frac{1+x}{(1-x)^3}-1.$$
Then $\|f_H-1\|_\infty\le\delta_n$ for every $n\ge1$. Thus for $n\ge c(1+A)$, $c>0$, the bound is independent of $A$. One can still take the smaller of this bound and $B^2p^{n-4}$ for $n\ge4$, where $K=A+4$, $B=(3\pi e/4)K^{3/2}$ and $p=1-3/(2K)$.

CITED retained weighted estimate. For $n=2m,\ m\ge4$, weight the product law by $a(g_2,g_4,\ldots)b(g_1,g_3,\ldots)$, with scalar square-integrable factors. Its pushforward density $F$ satisfies
$$\|F-Ea\,Eb\|_\infty\le B^4(1-1/(75K^2))^{m-4}\|a\|_2\|b\|_2.$$

CHECKED application. On a four-dimensional periodic Wilson lattice with periods at least three, Haar link probability and factor $e^{\beta\operatorname{Re} U_p}$ per geometric plaquette, $\beta\ge0$, use $A=6\beta$. If time has length $n$ with $M$ spatial sites and $Z_n^0$ fixes every temporal link to identity, then
$$0\le \log(Z_n^0/Z_n)\le M\log(1+\delta_n)\le M\delta_n.$$
The absolute total error substituting the unprojected transfers in the four successive rectangular doublings is at most $240D^3\delta_D$ for $D\ge3$. Any common plaquette normalization cancels.

## Why it works

CHECKED. Put $I_j(\kappa)=\pi^{-1}\int_0^\pi e^{\kappa\cos\theta}\cos(j\theta)\,d\theta$. CITED SU(2) representation theory. In dimension $d\ge1$ the character is $\sin(d\theta)/\sin\theta$ and the Haar angle density is $2\sin^2\theta/\pi$. Schur's lemma gives the central multiplier
$$a_d(\kappa)=\frac{I_{d-1}-I_{d+1}}{d(I_0-I_2)}=\frac{I_d}{I_1}\quad(\kappa>0)$$
by integration by parts, $I_{j-1}-I_{j+1}=2jI_j/\kappa$. At zero only $a_1=1$ survives. Translates give unitary factors.

CHECKED new step. Let $J_j=\int_{-1}^1 e^{\kappa y}(1-y^2)^{j-1/2}\,dy$. Then $I_j=\kappa^j J_j/(\pi(2j-1)!!)$ with $(-1)!!=1$. The first two cases follow by substitution and integration by parts. Integrating the derivative of $y(1-y^2)^{j-1/2}e^{\kappa y}$ gives the same recurrence for the rest, using $\int y(1-y^2)^{j-1/2}e^{\kappa y}dy=\kappa J_{j+1}/(2j+1)$ on this interval. Under the normalized $J_j$ density the ratio $r_j=I_{j+1}/I_j$ is $E y$. Thus
$$(2j+1)r_j=\kappa E(1-y^2)\le\kappa(1-r_j^2).$$
For $j\ge1$ this gives $0\le r_j\le(1+(j+1/2)/\kappa)^{-1}\le e^{-t}$, using $1+r_j\le2$ and $\log(1+u)\ge u/(1+u)$. Therefore the product multiplier has norm at most $x^{d-1}$. Peter–Weyl inversion costs $d^2$ per spin. Summing $\sum_{d\ge2}d^2x^{d-1}$ proves the claim.

CHECKED retained alternatives. Restricting $1-\operatorname{Re}g$ to $[0,(1+\kappa)^{-1}]$ gives density at most $B$ by integrating $2\sqrt{u(2-u)}/\pi$ with weight $e^{-\kappa u}$. Hence $a_d\le\sqrt B/d$ by character orthogonality, and $r_1\le A/(A+3/2)\le p$ for $A>0$. Spend four steps on the first bound, using $\sum_{d\ge2}d^{-2}\le1$. For the weighted version use the library's crossed estimate for the operator with kernel $\rho_d(vu)$, acting between the two tilted $L^2$ spaces. It gives norm at most $1-1/(75K^2)$ on nontrivial irreducibles. At Haar the norm is $1/d$ since the kernel of $TT^*$ is $\chi_d(uu'^{-1})I/d$, a matrix coefficient projection divided by $d^2$. Changing densities costs at most $B$. Four pairs use $B/d$, the remaining pairs use the crossed bound, integrating pairs backwards with spectator variables. Unit vectors at both ends test operator norm.

CHECKED Wilson step. No plaquette contains two links on one straight temporal line. Its six staples per link give a quaternionic linear tilt of norm at most $6\beta$. Integrate a nonnegative test one line at a time against the conditional density upper bound, valid for every exterior. The joint density of the $M$ holonomies is at most $(1+\delta_n)^M$. Changing each last link to the product gives continuity. Gauge-transform the first $n-1$ links of each line to identity by partial products. At all holonomies identity the density is $Z_n^0/Z_n$. For the lower bound the unprojected transfer has kernel $\sqrt{w(X)w(Y)}\prod_e e^{\beta X_e\cdot Y_e}$ for spatial plaquette weight $w$ and quaternion links. It is positive by the tensor power series and commutes with spatial gauge averaging $P$. The seam gives $Z_n=\operatorname{Tr}(PT^n)$ while $Z_n^0=\operatorname{Tr}(T^n)$. The discarded trace is nonnegative. Each rectangular log error $2e_D-e_{2D}$ is bounded absolutely by $2M\delta_D$. Sum with weights $8,4,2,1$ and $M\le8D^3$.

CHECKED. [SpinBounds.lean](../work/SpinBounds.lean) verifies the cleared adjacent-ratio inequality on nonnegative rational inputs. The integral identities, representation theory and Wilson transfer calculation are hand arguments. The [kernel log](../work/spin-second.log) lists the axioms used.

## Limits

CHECKED. The new bound is for unweighted products. For alternating endpoint data the crossed order matters. Allowing either endpoint to see both lists can cancel the character. In U(1) even separated endpoint phases can do that. The unweighted smoothing has abelian analogues.

CITED retained obstruction. For $C=\chi_d(g_1\cdots g_{2m})$, $d\ge2$, across the odd and even lists, the least sum of products of $L^2$ norms of a rank-one expansion is the nuclear norm. Its square-sum of singular values is at least $1-\delta_{2m}$ by the density estimate, and its maximum singular value is at most $d(1-1/(75K^2))^m$ by the crossed estimate. Their ratio bounds the nuclear norm below. At Haar the cyclic index expansion gives $d^{2m}$ equal singular values $d^{-m}$ by orthogonality, exactly canceling the advantage of a separated estimate.

## Tried on

- Yang–Mills mass gap (2026-12-26) · CHECKED. For $\beta=O(\log D)$ the Gauss projection error vanishes, and the shorter scale $n\asymp1+\beta$ now gives a bounded one-line density. See [the commutator test](commutator-tail.md). Failure as a sufficient gap criterion persists. Tensoring with a gauge-trivial transfer of eigenvalues $1,s$, $0<s<1$, preserves the projection ratio and adds $\log((1+s^n)^2/(1+s^{2n}))$ to the temporal doubling defect. This tends to $\log 2$ when $n(1-s)\to0$. A useful estimate must see invariant excitations.
