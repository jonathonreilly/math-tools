---
name: Echo by conjugating a suffix of an active circuit
does: Cancels static phase on a control using a suffix whose conjugate costs only single-qubit corrections.
use_when: A phase commutes through both blocks but flipping a complete phase oracle would require an extra entangling gate.
kind: construction
field: Quantum control
status: proved
checked: CHECKED by Codex by hand on basis bits, phase polynomial and sign of each error term. No device or simulation replay.
source: https://doi.org/10.5281/zenodo.25643916 §2.3 Proposition 2 pp. 7–8
found: 2026-12-28
---

## Statement

**PROVED.** Let $C$ add the left bit $L$ to the middle bit $M$ modulo two and $D$ add $M$ to the right bit $R$. Let $X$ be a bit flip, $Z=\operatorname{diag}(1,-1)$, $T=\operatorname{diag}(1,e^{i\pi/4})$. Apply products right to left. Set
$$B_1=T_R^\dagger D C T_R D T_M^\dagger C T_L T_M T_R,\qquad
 B_2=D C T_R^\dagger D C.$$
In $B_2$ replace both $C$ by $X_M C$ to form $\widetilde B_2$. Then $X_L\widetilde B_2X_L B_1=B_2 B_1$ multiplies a basis vector by $(-1)^{LMR}$ and leaves its bits unchanged. The echo adds four single-qubit flips and no entanglers. Assume instantaneous ideal echo flips, a commuting detuning Hamiltonian $\delta Z_L/2$ for actual half durations $t_1,t_2$, and an identical extra $Z_L$ rotation of angle $\theta$ per $C$. The residual angle is $\delta(t_1-t_2)$.

## Why it works

**CHECKED.** Tracking bits gives $B_1$ output $(L,M,R\oplus L)$ and $B_2$ restores $R$. In units of $\pi/4$ the net phase is
$$L+M+R-(M\oplus L)+(R\oplus M\oplus L)-(R\oplus L)-(R\oplus M)=4LMR.$$
Since $X_L C X_L=X_M C$ and the other suffix gates ignore $L$, the two flips around the edited suffix restore the ideal product. All internal gates commute with $Z_L$. The sign reversal subtracts the suffix error $\delta t_2+2\theta$ from $\delta t_1+2\theta$.

## Limits

**PROVED.** For a diagonal sign $(-1)^{f(x)}$, conjugating the whole oracle by $X_i$ costs the correction with exponent $f(x)\oplus f(x\oplus e_i)$. This can still entangle. The cheap cut is specific to the gate sequence. **ARGUED.** Unequal scheduling, drift, pulse width or a noncommuting residual interaction need separate measurements. Gate count alone does not establish improved performance.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED.** No direct use. Reversing the sign of a commuting coherent error does not suppress a positive transfer weight.
