---
name: Six-label cancellation for block multiplication
does: A signed tensor product of six small pairings realizes order 2t² multiplication using (t+2)⁶ block products.
use_when: Several contractions should share the same grid and the mixed terms need exact cancellation.
kind: algebraic
field: Matrix multiplication
status: proved
checked: Parity proof of the mixed cancellations without exhaustive search by Codex (hand check)
source: https://hexagonmath.org/2612.05811v2 §§4–5, pp. 4–5
found: 2026-12-22
---

## Statement

PROVED over the reals. Write each row, column and inner index as one bit and two digits in $[0,t-1]$, $t\ge2$. Use slots $0,1,2$ for $A_{ih},B_{hj},Z_{ij}$ in the tested product $\sum A_{ih}B_{hj}Z_{ij}$. For each code $c=(j_0,i_0,h_0)$ use the indicated block in each slot (slot $s$ ignores bit $s$). Put $\epsilon=(-1)^{\sum c_i}$ and $x_s=\bigoplus_{a\ne s}c_a$. Labels are $(s,b)$ with $s$ modulo three, $b$ a bit. Set
$$O_s=((s,x_s),(s+\epsilon,1-x_{s+\epsilon})),$$
reversing the ordered pair when $\epsilon=-1$. Slot $s$ uses constants on $O_s$. Its digit pairs use labels $(O_1,O_2),(O_2,O_0),(O_1,O_0)$ for slots $0,1,2$ respectively.

Each label has $t+2$ positions numbered from zero, common nonzero weights $\omega$ summing to zero. When active slots for that code are $r<h$, let $v_i$ list positions other than $r,h$ in order. In those slots encode digit $i$ respectively by
$$e_{v_i}-(\omega_{v_i}/\omega_h)e_h,\qquad e_{v_i}/\omega_{v_i}-e_r/\omega_r.$$
Take tensor products on labels. For $\epsilon=-1$ multiply each input slot's contribution by $(-1)^{x_1}$, never the test slot. Sum over codes separately per slot, multiply pointwise, sum with product weights. This equals the tested product. Transpose the test transform to obtain the output.

## Why it works

CHECKED by parity. Each column has weighted mean zero and paired columns give the digit delta. Thus the three chosen omissions must partition all labels. For codes $u_s$ chosen by the slots, the second first-coordinate indices $s+\epsilon_s$ must permute the three positions, so all parities coincide. Put $d_s=x_s(u_s)$. Partition forces $x_{s+\epsilon}(u_s)=d_{s+\epsilon}$. Each $x$ has even parity, so its remaining bit is fixed. For even $d$ all codes coincide. For odd $d$, flipping the ignored bit of every code changes the common parity and preserves $d$. This pairs the two choices.

For each pair the block choices agree. To see that the digit order also matches, simultaneous XOR by any even code shifts the label bits by a common even vector, preserving total sign. This acts transitively on odd $d$. Thus check just $(000,101,011)$ against $(100,111,010)$. In label numbers $2s+b$ the permutation $(0,1,2,3,4,5)\mapsto(4,5,1,0,2,3)$ carries every ordered pair in every slot across. The products have opposite signs, so cancel.

## Limits

This identity counts block multiplications only. Addition, scaling and memory costs change comparisons. I did not certify the separate all-orders recursive cost bound or GPU measurements.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. Exact signed cancellation here depends on specially designed weights, not Wilson coefficients.
- Matrix multiplication exponent (2026-12-22) — ARGUED. This grid alone gives no exponent improvement over cubic as $t\to\infty$. Its use is finite-size sharing.
