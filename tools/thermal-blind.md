---
name: A large subspace invisible to several Gibbs probes
does: Force a common low-information subspace to contain an untouched tensor factor and quantify the entropy cost of rotations there.
use_when: Spectrally bounded directions occupy most dimensions but very little thermal weight.
kind: counterexample
field: Quantum information
status: proved
checked: Codex checked the dimension loss and scalar cancellation for general finite Gibbs families
source: https://hexagonmath.org/2612.08388v1 §5, Lemma 11 and equation (24), pp. 14–16
found: 2026-12-26
---

## Statement

PROVED in a two-probe model. CHECKED finite-family formulation. Split a $D$-dimensional space as $A\otimes B$, $\dim A=a$. For Hermitian $K_i$, radii $R_i>0$, $\beta_i>0$, let $F_i=1_{\{|K_i|>R_i\}}$ and $\rho_i=e^{-\beta_i K_i}/Z_i$. There exists $Q=I_A\otimes Q_B$ with
$\operatorname{rank}(I-Q)\le a^2\sum_i\operatorname{rank}F_i$, $F_iQ=0$.
For every unitary $W$ equal to identity on $Q^\perp$,
\[
 D(W\rho_iW^*\Vert\rho_i)\le
 8\beta_i D R_i(e^{\beta_i R_i}-1)/Z_i ,
\]
where the left side is quantum relative entropy using natural logarithms.

## Why it works

CHECKED. Exclude from $B$ the partial coordinates of bases of all bad ranges. This costs at most $a$ dimensions per bad vector before tensoring back. For a fixed probe, $\|KQ\|\le R$, $\|(\rho-I/Z)Q\|\le(e^{\beta R}-1)/Z$. Write $Y=W-I=QYQ$. The entropy equals $\beta\operatorname{Tr}\rho W^*[K,W]$. The term linear in $Y$ drops by commutation, and $\operatorname{Tr}Y^*[K,Y]=0$ by normality. Subtract $I/Z$ from $\rho$ in the remaining term, then use $\|[K,Y]\|\le4R$ and $\|Y\|\le2$. No commutation of $Q$ with the probes is needed.

## Limits

The estimate can be vacuous without a large partition function or a small excluded fraction. The paper gets a lower bound on $Z$ by selecting disjoint Pauli terms with no other interaction in their product span and using scalar Jensen on sign sectors. I did not check the subsequent packing.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, diagnostic only. Search for sectors invisible to a short list of thermal probes before inferring a uniform bound. The estimate needs finite dimension and a preserved subsystem. A gauge-constrained Hilbert space need not factor this way, and weak measurement sensitivity does not imply small energy.
