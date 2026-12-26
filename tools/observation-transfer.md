---
name: Decay transfer by a compact observation
does: Combine local convergence and a uniform dissipative estimate to obtain a strict operator contraction on moving spaces.
use_when: Norm can escape to infinity or into unresolved scales even though the observed solutions converge.
kind: decay-and-gaps
field: Dispersive PDE
status: proved
checked: CHECKED by Codex by deriving the explicit convolution bound and testing invisible modes. Whole-space spectral proof and nonlinear PDE estimates not independently certified.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Stable-Self-Similar-Blowup-for-a-Supercritical-Defocusing-Schrodinger-Equation-on-the-Torus-September-24-2026/paper.pdf §§5.2–5.4, energy observation, stable evolution and expanding torus propositions
found: 2026-12-22
---

## Statement

**PROVED** The source proves the following transfer in an expanding torus model. **CHECKED** Here is the abstract implication with constants made explicit. For $L_s=Le^{s/2}$ take bounded linear evolutions $F_L^s:Y_L\to Y_{L_s}$ uniformly bounded on each fixed time slab for large $L$. Suppose the following hold.

1. Coordinates $\pi_L:Y_L\to\mathbb R^d$ have right inverses $E_L$, with $\|I-E_L\pi_L\|\le C_P$. The limit evolution $S(s)$ on $Y$ has coordinates $\pi$, $\pi S(s)=e^{s\Lambda}\pi$, and $\|S(s)|_{\ker\pi}\|\le C_S e^{-\eta s}$, $\eta>0$.
2. There are observations $O_L$ into one Hilbert space and a limiting observation $\|O\|\le C_O$. On every fixed $[0,M]$, any sequence $L_j\to\infty$, $\|x_j\|\le1$ has a subsequence and $x\in Y$ of norm at most $C_J$ for which $O_{L_{j,s}}F_{L_j}^s x_j\to OS(s)x$ strongly in $L^2$ in time. At $s=0,M$ the coordinates of the solutions converge to $\pi S(s)x$.
3. For $c>0$, $C\ge0$ independent of time and scale, the full norm satisfies
$$
\|F_L^t x\|^2\le e^{-ct}\|x\|^2+
 C\int_0^t e^{-c(t-s)}\|O_{L_s}F_L^s x\|^2\,ds .
$$

Then for fixed $M$ the coordinate error $\|\pi_{L_M}F_L^M-e^{M\Lambda}\pi_L\|$ goes to zero. Moreover

$$
\limsup_{L\to\infty}\|(I-E_{L_M}\pi_{L_M})F_L^M|_{\ker\pi_L}\|
\le C_P\sqrt{e^{-cM}+C(C_OC_SC_J)^2 I(M)}
$$

where $I(M)=(e^{-2\eta M}-e^{-cM})/(c-2\eta)$ if $c\ne2\eta$ and $I(M)=M e^{-cM}$ otherwise. In particular choose $M$ first, then $L$ large, to get a bound of $1/8$.

## Why it works

**CHECKED** Extract on near-maximizing unit vectors. For coordinates, both endpoints converge and the limiting identity kills the defect. For the other estimate the limiting initial vector is in $\ker\pi$. Pass only the integral to the limit. The first term already pays for all norm the local limit may have lost. Integrating the stable bound gives $I(M)$, then apply the projection bound. A slab constant growing with $M$ never multiplies the decay.

**PROVED** In the paper a cutoff identifies a central cell with whole-space data. If $J_L$ is this identification and $E_L$ the cut-off symmetry modes, the normalization $\pi_L=(\pi J_LE_L)^{-1}\pi J_L$ works because the matrix tends to identity. Local space and time derivative bounds give observation compactness. The 14 coordinates are phase, 12 translations and blowup time. Whole-space decay is established separately.

## Limits

**CHECKED** Local convergence alone is compatible with a stationary unit vector outside every observed region. If the observation tends to zero along its orbit, item 3 fails. The hypothesis on $S$ also requires actual decay in time. A list of eigenvalues alone need not imply that for a nonnormal evolution.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open, worth testing first.** Use centered probes and estimate the half-period transfer on their orthogonal complement. A winding sector is invisible to contractible loops. Compare the spatial center-twisted and untwisted traces before attempting exhaustion. The paper supplies neither the Wilson bound nor a limiting Yang–Mills semigroup.
- **CHECKED · Conditional transfer to a trace.** For a positive trace-class half-period transfer $A$ normalized by its top eigenvalue and restricted off one top vector, take any orthogonal probe projection $P$, $Q=I-P$, $q=\|QAQ\|$. Then $q^2\le\operatorname{Tr}A^2-\operatorname{Tr}(PA^2)\le q\operatorname{Tr}A$. The middle term is $\|QA\|_{\rm HS}^2$. Factor through $A^{1/2}$ for the upper bound. Without a uniform half-period trace bound, $N$ missed eigenvalues $N^{-1/2}$ give $q\to0$ while the missed trace is one. The [full argument](../work/openai/b11/transfer.md) derives this uniform input on all four rectangles from one finite bound at half the cube side, assuming positive rectangular transfers at a common coupling.
- **ARGUED · Three-dimensional Navier–Stokes regularity (2026-12-22), untested.** For a proposed localized singular solution, test first whether the pressure commutator in the rescaled energy estimate is compact after localization. The method concerns stability once a profile and stable decay exist.
