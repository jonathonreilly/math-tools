---
name: Lifting a conjugate Jacobian to the coarse bimodule
does: Turn a lower bound on a free Jacobian into an exact two-factor gradient evolution and a curvature estimate.
use_when: The derivative cuts a word into left and right factors and an algebraic commutator has a bounded remainder.
kind: decay-and-gaps
field: Free probability
status: proved
checked: Reader checked right-action order and the closed-operator passage to semigroups
source: https://arxiv.org/pdf/2612.40824 §2 Lemma 2.2 and §4 Definitions 4.1–4.4, Proposition 4.5 and Corollary 4.6, pp. 12–14
found: 2026-12-26
---

## Statement

PROVED. In a von Neumann algebra $M=W^*(x_1,\ldots,x_d)$ with faithful normal tracial state $\tau$ and bounded self-adjoint generators, suppose the free polynomial derivations $\partial_i x_j=\delta_{ij}1\otimes1$ into $L^2(M\bar\otimes M^{op})$ are well defined and closable. On a word they sum the prefix tensor suffix over occurrences of $x_i$, deleting that occurrence. Let $D$ be the joint closure, $\Delta=D^*D$. Assume $\xi_i=\partial_i^*(1\otimes1)$ exist, lie in $\mathrm{dom}\,D$, and $J_{ij}=\bar\partial_j\xi_i$ are bounded elements of $M\bar\otimes M^{op}$ with $J\ge K I$ in matrix order for real $K$.

Use $(a\otimes b^{op})(c\otimes d^{op})=ac\otimes(db)^{op}$. On the $d$ copies of the tensor Hilbert space put $S=(\Delta\otimes I+I\otimes\Delta)\otimes I_d$ with the second generator acting on the opposite copy, and $R\eta=\eta J$ (row convention). Then $R\ge KI$ and
$$D e^{-t\Delta}f=e^{-t(S+R)}Df,\qquad f\in\mathrm{dom}\,D,\quad t\ge0.$$
This is a geometric Ricci lift. The tracial Markov extension is the free product with $d$ independent standard semicircular generators, evolving only the original algebra. The one-letter subspace spanned by $a s_j b$ implements $e^{-tS}$. For $K>0$ one gets gradient norm decay $e^{-Kt}$ and no spectrum of $\Delta$ in $(0,K)$.

## Why it works

CITED Dabrowski commutation gives $D\Delta=(S+R)D$ on $\mathrm{dom}\,\Delta^{3/2}$ including domain membership. CHECKED. Multiplication on the right reverses products, but a positive square still acts positively. For smooth $f$ differentiate $e^{-(t-s)(S+R)}D e^{-s\Delta}f$ in $s$. Its derivative vanishes. Spectral cutoffs converge in the graph norm of $D$, extending the identity. Apply the norm bound to vectors spectrally supported strictly inside $(0,K)$ to exclude that interval.

## Limits

The order is on the full matrix over the tensor algebra. Positivity only after tracing is insufficient. The product semigroup acts on the gradients before adding $R$, which need not commute with $S$. I did not reprove the imported commutation theorem or complete entropy inequalities.

## Tried on

- Yang–Mills (2026-12-26), CHECKED obstruction. Ordinary link coordinates on the SU(2) sphere satisfy $\sum x_i^2=1$. Cutting the relation would give $x_j\otimes1+1\otimes x_j$, nonzero for a nonconstant coordinate. Thus the literal free calculus fails. ARGUED alternative in [the trace comparison](two-copy-trace.md) uses only the two-factor form and needs a new map on physical states.
