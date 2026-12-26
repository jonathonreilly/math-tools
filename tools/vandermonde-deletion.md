---
name: Deletion losses in a Vandermonde lift
does: Bounds total leave-one-out rank loss by two consecutive lifted ranks.
use_when: Several subspaces overlap and copies need to retain a label for their destination.
kind: algebraic
field: Coding theory
status: proved
checked: CHECKED by Codex for the triangular injection and the order reduction
source: https://arxiv.org/pdf/2612.41270#page=9 (§4, Lemmas 2–3, pp. 9–12, Proposition 1)
found: 2026-12-26
---

## Statement

**PROVED.** Let $X_i$ be finitely many subspaces of a finite-dimensional vector space $V$ over a field with distinct labels $z_i$. Put $v_i^t=(1,z_i,\ldots,z_i^{t-1})$, $R_t(I)=\dim\sum_{i\in I}X_i\otimes v_i^t$, $R_0=0$. For $t\ge1$,
$$\sum_{i\in I}(R_t(I)-R_t(I\setminus\{i\}))\le(t+1)R_t(I)-tR_{t+1}(I).$$
If all $X_i\subset W\subset V$, adjoining $W\otimes v_\ell^t$ with a fresh label gives rank $\dim W+R_{t-1}(I)$.

## Why it works

**CHECKED.** On $\prod X_i$ put $L_r x=\sum z_i^r x_i$, $K_t=\bigcap_{r<t}\ker L_r$. Deleting $i$ costs $\dim X_i-\dim\pi_i K_t$. Complement $K_{t+1}$ in $K_t$ by $B$. Into $\prod_i\pi_i K_t$ inject $K_t\oplus B^t$ by $(y,b_1,\ldots,b_t)\mapsto y+\sum_s(z_i^s b_{s,i})_i$. In a zero image apply $L_{t-s}$ for the last nonzero $b_s$. Only $L_t b_s$ survives, impossible by injectivity. Count dimensions. For the second formula use adjacent differences $y_{r+1}-z_\ell y_r$ on $W^t$. They kill exactly the fresh block and scale every shorter old block by a nonzero factor.

## Limits

Field extension permits extra labels without changing original ranks. This measures dimension, not conditioning or nonlinear information. The induction combining these inequalities for the tradeoff was not fully checked.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Counting a span of boundary observables leaves their spectral weights uncontrolled.
