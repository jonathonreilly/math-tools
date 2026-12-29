---
name: Choosing the smoothing radius from the excess susceptibility
does: Convert an averaged source covariance and an exterior prediction error into a cutoff-independent bound on a response ratio.
use_when: A point insertion pays for every microscopic annulus but a smoothed one can be matched back to the point.
kind: multiscale
field: Near-critical Ising theory
status: proved
checked: CHECKED by Codex by tracking the normalization, tail error and differential exponent
source: https://hexagonmath.org/2612.07009v1 §3, bond production part 3, and §7, two ensembles and return to a bond
found: 2026-12-26
---

## Statement

PROVED in the source model. CHECKED sufficient abstract form. On an interval \([b_0,b_0+t/2]\) let a positive differentiable susceptibility \(\chi\) be nondecreasing. Fix \(r,A,d>0\) independent of the running parameter, put \(H=\chi/(r^3 A)\), and suppose \(tr^3d\ge c_0>0\). At every sufficiently large \(H\) suppose there exist an integrable microscopic observable \(B\), a proxy \(Y\), a factor \(b>0\), an exterior sigma field \(\mathcal F\) and an integrable nonnegative \(\mathcal F\)-measurable \(Z\), with integrable products and
\[
\begin{split}
 \|\mathbb E[Y-bB\mid\mathcal F]-\mathbb E[Y-bB]\|_\infty&\le C b d H^{-6},\\
 \mathbb E Z&\le C(rH\log(2+H))^3\chi,\\
 \operatorname{Cov}(Y,Z)&\ge c b(d/A)\chi^2 H^{-p},\\
 \chi'&\ge c\operatorname{Cov}(B,Z)
\end{split}
\]
for uniform \(0\le p<1,\ c,C>0\). Then \(H(b_0)\) is bounded in terms of these constants, \(c_0\) and the large-\(H\) threshold alone.

## Why it works

CHECKED. The first two bounds give a covariance error at most \(C^2 b(d/A)\chi^2 H^{-4}\log^3(2+H)\), using \(r^3 A=\chi/H\). Absorb this, cancel the possibly tiny \(b\), and divide by \(r^3A\). Now \(H'\ge c' r^3 d H^{2-p}\). When \(H(b_0)\) is large, integrate \(-(H^{p-1})'\ge(1-p)c'r^3d\) over the interval. Thus \(H(b_0)^{1-p}\le2/[(1-p)c'c_0]\).

PROVED use. Freeze \(r\) at a small fixed fraction of the stability scale. The Ising proxy is a product of two normalized separated spin averages at radius \(s=\lfloor r H^{-D}\rfloor\). A prediction loss \((s/r)^\omega\) costs at most \(H^{-6}\) for \(D\omega\ge6\). A preliminary \(H\le r^{o(1)}\) keeps \(s\) large. Averaging outer current sources at the distinct radius \(\lfloor r H^{-\epsilon}\rfloor\) and joining the two families yields inner and outer masses at least \(c b d A\) and \(c\chi^2 H^{-p}\). Joining costs a factor proportional to \(A^{-2}\), producing the required covariance.

## Limits

CITED current switching, arm estimates and preliminary exponent control enter upstream. I did not verify those or all exceptional-set estimates. The exterior error must be uniform or paired with a stronger moment bound. The argument fails at \(p=1\). Differentiating a moving \(r\) instead of freezing it would introduce another term.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Worth testing for the crossover in S1e. CHECKED identity. For \(e_L\) the mean Wilson action **without** \(\beta\) per site on the \(L^4\) torus, \(\partial_\beta\Phi_2(D)=16D^4(e_{2D}-e_D)\). A scale-independent positive lower bound on this derivative throughout \(1/100\le\Phi_2\le S\), \(S>1/100\), would give a crossover after a coupling increment exceeding the band width divided by that bound. A downward crossing of either level would be impossible. Test a smeared plaquette response with the same matching coefficient on both tori. An uncancelled separate-volume error larger than the proposed \(D^{-4}\) signal, or a wrong derivative sign in the band, kills this version. Open. No such sign or nonabelian lower bound follows from the Ising estimates.
