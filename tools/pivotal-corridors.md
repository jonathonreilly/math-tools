---
name: Pivotal corridor deformation
does: Penalizes forced connections so that a row sum can fall rapidly while the operator norm changes slowly.
use_when: A positive connection kernel has a large susceptibility and a separate averaging walk contracts on counting-measure L².
kind: decay-and-gaps
field: Percolation on nonamenable graphs
status: proved
checked: CHECKED here by recalculating the cancellation, the two orientations, the exponential versus polynomial scale choice and the torus obstruction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nonuniqueness-of-percolation-on-nonamenable-quasi-transitive-graphs-September-24-2026/paper.pdf — §7, corridor calibration, norm and row-sum bounds, §§8–9, escape paths and final spectral contradiction
found: 2026-12-22
---

## Statement

**PROVED.** On an infinite connected simple locally finite nonamenable quasi-transitive graph with a closed unimodular quasi-transitive group action, run iid bond percolation with $p_c/2\le p<p_c$, $q=1-p$. Set $d$ equal to the maximum degree. The symmetric walk $P$ gives $1/(2d)$ to each neighbor and holds otherwise. Use $\rho=\|P\|_{2\to2}<1$ on counting measure. Average over root orbits with normalized inverse stabilizer Haar volumes $\sigma_i$, denoted by brackets.

For integer $k\ge3$ consider every $k$-step walk $w:u\to v$ with probability $\mu_u(w)$. Erase loops chronologically and remove holds. Keep paths with remaining length $\ell\ge3$ and internal vertex set $I$. The $b$ off-path edges incident to $I$ are blockers. Give each original walk weight $c(w)=\mu_u(w)p^{-\ell}q^{-b}$. In induced $D$, let $N^D_{xy}$ sum these weights when the erased path lies in $D$, its edges are open and each pivotal for $x\leftrightarrow y$, and blockers are closed or absent. Use the original weights even after deletion. Define
$$T_t^D(x,y)=\mathbb E[1_{\{x\leftrightarrow y\text{ in } D\}}\exp(-tN^D_{xy})],\qquad s_t^D(x)=\sum_yT_t^D(x,y).$$
Omit the superscript in the full graph. Set $m_t=\|T_t\|_{2\to2}$, $\chi_t=[s_t(o)]$, $\chi^+=\sup_xs_0(x)$, $a_3=[T_0^3(o,o)]$. For $t\ge0$ and graph constants $C,C'>0$,
$$0\le T_0-T_t\le 2t T_0 P^k T_0\ \text{entrywise},\qquad
m_t\ge m_0-2t\rho^k m_0^2,$$
$$-\chi_t'\ge e^{-t e^{Ck}}\left(\mathbb E_w[1_{\ell\ge3}s_t^{V\setminus I}(u)s_t^{V\setminus I}(v)]
-C'(\chi^+)^2\rho^k a_3\right),$$
where the walk starts at a type-averaged root and discarded walks contribute zero.

## Why it works

**CHECKED.** The forced pattern costs $p^\ell q^b$ exactly, canceling the weight's denominator. Its bits all touch $I$. Outside, the endpoint clusters must differ and the terminals lie on opposite sides. BK on their disjoint connections yields one $T_0P^kT_0$ per orientation after summing and restoring dropped paths. Entrywise positivity controls the norm by testing on absolute values. Operator positivity of $T_t$ is unnecessary.

**PROVED.** For the lower bound, templates sharing the forced path cost at most $e^{Ck}$. Others count against one exterior leg. Deleting $A$ can reduce a weighted connection only if an old path visits $A$ or a neighbor, including the case of a lost blocker. Exposing the first exterior cluster and bounding this loss for the second by the three-arm sum costs $C'(\chi^+)^2T_0^3(u,v)$. Averaging gives the stated error by trace cyclicity and positivity of $T_0^3$. The paper obtains the positive term by continuing past both ends of a walk segment and smoothing away from the deleted path.

**CHECKED · How to choose the window.** Write $R=\chi^+/m_0$, $S=\log(1/(p_c-p))$. In the contradiction regime $m_0\gtrsim e^S$, $\log R,\log a_3=o(S)$. Given a positive term $\gtrsim (kR)^{-b_*}\chi_t^2$ throughout the window, take $k=\lceil K(\log(2R)+\log(2+a_3)+\log S)\rceil$ with $K|\log\rho|>b_*+4$, and $t_*=(kR)^{b_*+2}/m_0$. Then $t_* e^{Ck}=o(1)$, $t_*m_0\rho^k=o(1)$ and $(kR)^{b_*}R^2a_3\rho^k=o(1)$. Thus $\chi_t\ge(\min\sigma_i)m_0/2$ by row domination, yet integrating its differential inequality gives $\chi_{t_*}\lesssim m_0/(kR)^2$.

## Limits

The escape lower bound and the subpower susceptibility ratio and triangle estimate are major model-specific inputs. I have not independently proved those inputs. The walk must disperse on the space used for the upper norm estimate. A row bound alone gives no contradiction.

## Tried on

- **CHECKED · Yang–Mills (2026-12-22), failed for the base torus.** A stochastic symmetric spatial walk fixes constants, so its full norm is one. Even on the orthogonal complement the first Fourier eigenvalue for this walk is $1-(1-\cos(2\pi/D))/8$ in four dimensions. No cutoff-uniform geometric gain results. A replacement on color variables would need its own contraction and positive pivotal decomposition without assuming the desired transfer gap.
- **ARGUED · Nonuniqueness for dependent percolation (2026-12-22), untested.** First test whether calibrating a forced corridor against its exterior conditional law leaves a positive two-leg lower bound and a disjoint upper bound.
