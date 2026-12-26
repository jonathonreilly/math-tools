---
name: Paired carries and four small Pascal vectors
does: Reduce close pairs of binary digital points to opposite carries and a constant-size residual table.
use_when: Both a digit string and its upper Pascal transform must be unusually close as real numbers.
kind: counting
field: Quasi-Monte Carlo theory
status: proved
checked: Codex checked the parity and block identities by hand and the residual inequalities in Lean 4.33.1.
source: https://arxiv.org/abs/2612.40175 §§3–6 pp. 5–9, Lemmas 4.1–4.3 and 5.1–5.3
found: 2026-12-26
---

## Statement

PROVED. Over $\mathbb F_2$ put $(P_m)_{ij}=\binom ji\bmod2$ for $0\le i,j<m$. Read $[g]=\sum g_i2^{m-1-i}$ and map $g$ to $2^{-m}([g],[P_mg])$. Put $m=V+L$, $V=2^v$, $v\ge1$, $1\le L\le V-2$. For distinct words $g,h$ with scaled sup distance $2^m d_\infty<c\le2^L$ (integer $c$), the leading $V$ digits in each output coordinate are consecutive integers, in **opposite** orders. Name $g$ smaller in the first coordinate. The tails $a=g'',b=h''$ satisfy
\[
 [b]+2^L<[a]+c,\qquad [P_La]+2^L<[P_Lb]+c .
\]
When $L=2W$, $W=2^w$, $w\ge1$, $M=2^W$, $c=2M$, write $\mathbf1$ for all ones and $e$ for the last unit vector at the relevant length. Put $r=\mathbf1+a,\ s=e+b$ (binary sums). At least one is zero and both belong to
$\{0,\kappa(1,0),\kappa(0,1)\}$, where $\kappa(i,j)=(ie\mid j\mathbf1+ie)$ in two blocks of length $W$.

## Why it works

CHECKED. The two prefix differences are at most one. Pascal acts by $f(T)\mapsto f(T+1)$, hence squares to identity. The power-of-two split sends $(u,v)$ to $(P_Vu+\overline{P_Lv},P_Lv)$ with right zero padding. Last prefix bits are unchanged, so equality in either prefix forces both, hence identical inputs. The penultimate bit changes by the last bit. Equal carry directions would force the same penultimate-bit difference in both prefixes, impossible.

The inequalities now read $[r]+[s+e]\le2M-2$ and $[P_Lr+e]+[P_Ls]\le2M-2$. Each word and transform is below $2M$. Their first $W-1$ digits vanish, which by the block formula forces $\kappa(i,j)$, transformed to $\kappa(j,i)$. In order $00,10,01,11$ the values are $0,M+1,M-1,2M-2$ and after toggling the last bit $1,M,M-2,2M-1$.

## Limits

CHECKED in work/LocalChecks.lean, DigitBox.opposite eliminates the other table pairs for every $M\ge4$. DigitBox.parallelEven checks the final two-choice inequality of Lemma 5.3. The word reduction and full record-distance classification are outside the Lean check. At $L=V$ even the parity step needs a top-bit restriction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Near coincidence for this binary order does not bound a weighted group integral. A natural further test is minimum separation for higher-dimensional digital sequences, checking whether the last two prefix bits remain triangular after splitting.
