---
name: Contraction toward ordered carry targets
does: Bound the length of a primitive equal-count collision by the number and duration of carry runs.
use_when: Affine words agree in slope and a minimal budget orders the possible targets.
kind: bound
field: Discrete dynamics
status: proved
checked: CHECKED here, integer carry normalization, exceptional fixed point and run bound by hand
source: https://arxiv.org/pdf/2612.31375v1 Lemmas 3–6 and Theorem 7, pp. 4–7
found: 2026-12-22
---

## Statement

PROVED. For odd $a\ge3$, $b=\pm1$, iterate $x/2$ on even integers and $(ax+b)/2$ on odds. Two distinct positive starts first meet at step $s+e$ with the same counts of odd and even steps. Then $e\ge h=\operatorname{ord}_a(2)$. At $e=h$, up to swap, the first word is $1^s0^h$, the second has $k_i$ zeros before odd step $i$ where $0\le k_1\le\cdots\le k_s=h$. Exactly the following lists occur. Start with $c_s=(2^h-1)/a$ and require each
\[
 c_i=(2^{k_i}-1+2c_{i+1})/a
\]
to be integral, scanning backwards. For $a\ge5$,
$s\le1+(h+1)\lfloor\log_a(2^h-1)\rfloor$. For $a=3$ every $s\ge1$ occurs.

## Why it works

The word with preceding counts $k_i$ has numerator $a^s x+b\sum_i a^{s-i}2^{i-1+k_i}$ over $2^{s+e}$. Its parity requirements specify one residue class modulo the denominator by successive two-way lifting. Comparing the last different count forces a nonzero difference of preceding zero counts divisible by $h$. At equality this exhausts all zeros, and a common trailing odd suffix would contradict first meeting. Dividing the numerator difference successively by $a$ gives the carries, with source displacement $bc_1$. Choose the first source large in its class. Equality of numerators forces the other class.

CHECKED put $Q=(a-2)c+1$, $B=2^h$. For target $p=2^{k_i}$, $Q'-p=2(Q-p)/a$. The initial $Q$ lies strictly between $B/2$ and $B$ for $a\ge5$. It stays there until the first lower target and thereafter stays strictly above each current target and below $B$. A run of length $r$ costs $a^r\mid Q_{\rm start}-p\ne0$. There are at most $h+1$ runs. At $a=3$, $c=1,k=1$ repeats forever.

## Limits

Only the minimum even budget orders these targets this way. I did not check the sharper two-phase estimate or the enumeration.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen. A real contraction can approach its target indefinitely without a divisibility obstruction.
- Collatz conjecture (2026-12-22) — ARGUED the lemma concerns coalescence. Raising the even budget tests whether ordered targets persist. It gives no descent theorem.
