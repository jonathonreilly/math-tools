---
name: Logarithmic contraction at nested recovery optima
does: Converts a comparison paid in relative entropy into a uniform multiplicative bound after nested optimizations.
use_when: An additive recovery error can exceed the quantity being estimated and one has room for a sequence of collars.
kind: multiscale
field: Quantum information and statistical mechanics
status: proved
checked: Codex derived the abstract recursion from the first variation and verified the entropy secant in two eigenbases.
source: https://arxiv.org/pdf/2612.34269 §§12–13 pp. 39–46, Proposition 12.2, Lemmas 13.3–13.5 and Proposition 13.6
found: 2026-12-22
---

## Statement

PROVED in the block setting of the source. CHECKED abstract version — In finite dimension let \(G,H>0,\ m\ge1,\ \eta=m/(m+1)\). Define
\[
a(T)=(\operatorname{Tr}(G^{-1}TG^{-1})^\eta)^{1/\eta},\quad
b(D)=(\operatorname{Tr}(GDG)^{-m})^{-1/m}
\]
for \(T\ge0,D>0\) (powers inside traces). For nested nonempty compact convex sets of quantum channels \(\mathcal P_i\supseteq\mathcal P_{i+1}\), \(0\le i\le k\), choose \(R_i\) maximizing \(f_i=b(R_i^*H)\) at that level. Put \(D_i=R_i^*H/f_i,\ r_i=(GD_iG)^{-m},\ T_i=G r_i^{1+1/m}G,\ y_i=\log(b(H)/f_i)\).

Assume \(y_k\le B\), \(B\ge0\), and for every \(i<k\) a faithful density \(\gamma_i\) satisfies
\[
D(r_i\Vert\gamma_i)\le m\log(f_i/f_{i+1})+C_1,\qquad
\max_{R\in\mathcal P_i}\log a(R(T_i))\ge-D(r_i\Vert\gamma_i)-C_2
\]
with nonnegative constants and \(D(r\Vert g)=\operatorname{Tr}r(\log r-\log g)\). Then
\[
y_0\le C_1+C_2+(m/(m+1))^k B .
\]

## Why it works

CHECKED — \(r_i\) has trace one. Differentiating \(b\) at \(f_iD_i\) gives the trace pairing with \(T_i\). Every feasible direction has nonpositive derivative, so \(\operatorname{Tr}H R(T_i)\le f_i\), in particular \(\operatorname{Tr}D_{i+1}T_i\le f_i/f_{i+1}\). Reverse Hölder gives \(\operatorname{Tr}H R(T_i)\ge b(H)a(R(T_i))\) (diagonalize \(GHG\) and use concavity of the power). Combining yields \((m+1)y_i\le C_1+C_2+my_{i+1}\).

For \(\gamma_i=r_{i+1}\) the first input holds with zero cost. The log of \(\operatorname{Tr}\gamma_i^{1-t}r_i^t\) is convex by eigenbasis expansion with squared overlap weights. Compare its derivative at 1 to the secant ending at \(1+1/m\), where the trace is exactly \(\operatorname{Tr}D_{i+1}T_i\). The paper regularizes and localizes this density so the second input applies. This step uses interior modular evolution and averaging over site unitaries. The recovery estimate itself uses a separate strip argument.

## Limits

The channel can depend on \(H\). A common measurement requires an additional minimax step. In the paper the growing cores are traced out and reconstructed inside a fixed domain. Finite local dimension, locality and a polynomial bound on block volume enter the estimates. The analytic strip variation is checked separately. I did not verify the many-body boundary estimates or the storage theorem. With identity channels both optima agree and the recursion alone supplies no strict improvement.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED worth testing only for a relative comparison of successive collars after cancelling the common bulk term. Check whether the localized comparison costs are summable with constants independent of the spin cutoff. A cost proportional to face area, a depth larger than the physical box, or an unchanged optimum in a surviving flux sector kills this use. Even a uniform constant still needs conversion to the numerical threshold. Open.
