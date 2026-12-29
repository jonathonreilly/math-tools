---
name: Unfolding a twisted trace by a sector permutation
does: Compare a twisted positive integral with a longer untwisted cycle at a boundary cost in the logarithm.
use_when: A symmetry permutes nearly independent sectors and both periods admit the same cuts.
kind: comparison
field: Statistical mechanics
status: proved
checked: Codex checked the permutation, marginal costs and finite integral argument by hand.
source: https://doi.org/10.5281/zenodo.25646488 §§7–8 and 11, pp. 10–12 and 15–16, Lemmas 7.1 and 8.1
found: 2026-12-26
---

## Statement

PROVED, finite integral form of the argument. A time step has two positive kernels \(P(x,y),Q(y,x')\) on probability spaces with measures \(\mu,\nu\). Let \(Z_k\) integrate \(k\) such steps cyclically with one marginal per vertex. Assume finite positive integrals. Make the same restrictions and replacements per step for \(k=1,m\), with total log error at most \(kE\). Require that the replacement uses product vertex measures over \(m\) identical sectors, and
\[
 P=\prod_{j\bmod m}P_0(x_j,y_j),\qquad
 Q=\prod_{j\bmod m}Q_0(y_j,x'_{j-p}),\quad (p,m)=1.
\]
Then \(|\log Z_1-m^{-1}\log Z_m|\le2E\). Any residual rotation or internal action can remain inside \(Q_0\).

A sufficient error budget adds the uniform absolute log errors of both kernels and both marginals per step. For a joint-to-product density kernel, deleting a patch costs at most the absolute conditional joint-to-product log bound between that patch and the opposite observation given the retained observations. For a list of paired blocks with joint log density relative to the product of pair laws bounded in absolute value by \(u\), decoupling the kernel costs \(3u\), and replacing each marginal costs \(u\).

## Why it works

CHECKED. The conditional ratio is the extra likelihood factor. Integrating the joint two-sided bound gives the same bound for each marginal, explaining the three terms in the kernel. After replacement the arrows send \((l,j)\) to \((l+1,j-p)\). The short period gives one cycle of length \(m\), the long period \(m\) identical cycles of that length. Their integrals are \(I,I^m\). Subtract the log errors after division.

## Limits

The step error must include omitted boundary variables on *both* incidents. The paper uses CITED conditional bounds for arbitrary conditioning regions and a dyadic cover by depth from meridians. Its continuum assumptions and uniform angular asymptotics were not verified here. Signed integrands need a separate argument.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, failed as a direct seed. Comparing a screw boundary to its cover changes the short trace. A per-area loss on a raw three-dimensional seam already grows like \(D^3\), and a small relative bulk error cannot pay the absolute seed. No proposed cancellation here.
