---
name: Counting sign profiles by operator Fourier mass
does: Bound the number of separated approximate sign responses using an averaged Hilbert–Schmidt cost and a collision probability.
use_when: A short random sequence of tests distinguishes patterns, but their witnessing vectors may overlap and the tests need not commute.
kind: counting
field: Probability and operator theory
status: proved
checked: Codex derived a finite collision correction and checked a common smoothing variant by hand
source: Note 000074 [§10.2, Lemma 10.7, p. 27 and equation (10.1), p. 24](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000074-pke-from-3sat-refutation/pke-from-3sat-refutation.pdf)
found: 2026-12-22
---

## Statement

**PROVED** in the note for clusters of near-solutions of binary constraints, using stochastic matrices and random samples. **CHECKED** in the following finite form. Let $Q$ be random, $A_Q(z)$ an operator for $z\in\{0,1\}^k$ uniform, and
$$F_Q(c)=2^{-k}\sum_z(-1)^{c\cdot z}A_Q(z),\qquad \mathbb E_{Q,z}\|A_Q(z)\|_{\rm HS}^2\le B.$$
For $m$ objects, let $c_j(Q)$ be binary strings of length $k$ with pairwise collision probabilities at most $p$. Suppose $\Pr(\|F_Q(c_j(Q))\|_{\rm op}\ge t)\ge1-\epsilon$ for each $j$, $t>0$. Then
$$m(1-\epsilon)-\binom m2p\le B/t^2.$$
If $\|A_Q(z)\|_{\rm op}\le1$, a unit vector $v_j$ with $\mathbb E_Q\Re\langle v_j,F_Q(c_j(Q))v_j\rangle\ge1-\eta$ suffices with $\epsilon=\eta/(1-t)$ for $0<t<1$.

## Why it works

Parseval entry by entry gives the expected sum of squared Hilbert–Schmidt norms at most $B$. Each distinct large coefficient costs at least $t^2$. Count successful objects, subtract at most one per colliding pair, and take expectations. The last assertion is Markov on the nonnegative deficit.

**CHECKED.** If $Q$ samples $k$ independent coordinates and strings disagree on fraction $\delta$ or more, use $p=(1-\delta)^k$. For $A_Q(z)=U_k^{z_k}\cdots U_1^{z_1}S$ with contractions $U_i$, $F_Q(c)$ is the ordered product of $(I+(-1)^{c_i}U_i)/2$ acting on $S$. This needs no commutation. Taking $S$ Hilbert–Schmidt gives $B=\|S\|_{\rm HS}^2$ even in infinite dimension, by summing squared matrix entries. If an estimate becomes vacuous for large $m$, test a subset of fixed size.

## Limits

Different vectors with identical responses count once. The note uses its own random walk estimates to supply the responses. These and the attached formalization were not verified. There is no converse from a bound on the number of strings to a bound on $B$.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, open as a veto.** Smooth by a normalized half transfer and compare responses of trial states to ordered insertions. For a positive trace-class transfer $T$, $S=T^{u/2}/\|T\|^{u/2}$ costs $\operatorname{Tr}(T^u)/\|T\|^u$. Test two slow neutral vectors first. If the probes are only electric-center transformations their strings coincide exactly. Counting these strings can never control multiplicity within the neutral sector. A useful veto needs separating noncentral probes and an independent trace budget.
