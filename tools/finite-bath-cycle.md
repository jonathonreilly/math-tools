---
name: Finite-bath cycle criterion
does: Detect a strict three-way reversal of mean transfers from a derivative of the canonical heat capacity.
use_when: One scalar is supposed to order all pairwise transfers under a conserved total.
kind: counterexample
field: Statistical mechanics
status: proved
checked: CHECKED by Codex by expanding the normalized moment and substituting all three preparations.
source: https://arxiv.org/pdf/2612.40877v1 pp. 18–20, (54)–(59), Appendix L.5 p. 42
found: 2026-12-26
---

## Statement

PROVED. A body has density of states $w$ positive a.e. on an interval with finite lower endpoint $b$, zero off it, and $Z(\theta)=\int w(x)e^{-x/\theta}dx$ finite on a nonempty open positive temperature interval. Include comparison bodies $G_m$ of density $x^{m-1}$ on $x>0$ for every positive integer $m$. In each fresh pair with initial energies $a,d$ the final first energy has density proportional to $w_1(x)w_2(a+d-x)$ on its allowed range. Consider defined, finite means and interior preparations. A partner-independent real score for each preparation, strictly higher for the mean donor in every nonzero transfer, exists iff $w(x)=K(x-b)^{c-1}$ a.e. on the entire upper half-line, $K,c>0$.

Write $u$ for the canonical mean, $C=u'$, $k=-\theta^2 C'/2$. At any interior $\theta$ with $k\ne0$, take $a=u+3k/(4n)$ and give $G_n,G_{2n}$ the energies $n(\theta-k/(8nC))$, $2n(\theta+k/(8nC))$. These form a strict cycle for all sufficiently large $n$.

## Why it works

CHECKED. With bath energy $m t$, the correction to the canonical law at $t$ is proportional to $e^v(1-v/m)_+^{m-1}$, $v=(x-a)/t$. Normalization changes the mean by $\mathrm{Cov}(x,v-v^2/2)/m+O(m^{-2})$. Since $\kappa_2=t^2 C$ and $\kappa_3=t^2\kappa_2'$, this covariance equals $(a-u)C-t^2 C'/2$. The Taylor remainder up to $v=m^{1/4}$ is bounded by a constant times $(1+|v|^4)/m^2$, and beyond it the factor is bounded by $e$ with an exponentially small canonical tail. Substitution gives gains by the first body of $k/(8n)$ and $-k/(8n)$ up to $O(n^{-2})$. Beta integration gives the smaller bath a gain $k/(6C)$ against the larger one. Thus acyclicity forces constant $C>0$. Then $Z=K_0 e^{-b_*/\theta}\theta^C$ and Laplace uniqueness fixes the density and $b_*=b$. Conversely the score is energy above threshold divided by the power parameter.

## Limits

The argument needs a whole sequence of bath sizes. Identical densities alone give equal sharing by symmetry. The equilibrium law is an input. I did not verify the dynamical realization or the numerical molecular examples.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, no direct use. The two Wilson volumes are separate partition functions. They have no stipulated microcanonical exchange law. A proposed scalar comparison via a reservoir must first derive that convolution law including boundary links.
