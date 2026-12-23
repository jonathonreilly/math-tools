---
name: Matching parity with escaping denominators
does: Construct rational dynamics matching every start for a growing parity horizon while forcing eventual nonrepetition.
use_when: A global conclusion is inferred from uniform finite itinerary tests.
kind: counterexample
field: Arithmetic dynamics
status: proved
checked: CHECKED here by hand, loss of a binary digit versus gain of ternary factors
source: https://arxiv.org/pdf/2612.31378v1 §9 pp. 9–10, Lemmas 14 and 16 and Theorems 15 and 17
found: 2026-12-22
---

## Statement

PROVED. For $j\ge1$ take $P=3^{2j}$, $Q=P+2^j$. For rationals with odd denominator use parity $b$ of the reduced numerator and define $U(x)=Q(3^b x+b)/(2P)$. On integers put $T(n)=(3^b n+b)/2$. For every nonnegative integer $n$,
$U^t(n)\equiv T^t(n)\pmod {2^{j+1-t}}$ for $0\le t\le j+1$ (invert odd denominators). Yet for fixed $n>0$ and $2j\ge v_3(n)+2$, the reduced denominator after $t+1$ iterations of $U$ is at least $3^{2+t(2j-1)}$ and strictly increases from step one onward.

## Why it works

CHECKED matching modulo $2^{k+1}$ fixes parity. Divide the matching even numerators by two, then use $Q/P\equiv1\bmod 2^k$ for $k\le j$. At step one the power of three left below the fraction bar is at least two. From $u/3^e$, $e\ge2$, $3\nmid u$, the even branch adds $2j$ to $e$. On the odd branch $3u+3^e$ has exactly one factor of three, giving a net gain $2j-1$. Also $3\nmid Q$.

## Limits

Parity matches through time $j$. The escape threshold depends on the starting integer. The argument gives no divergence in the real norm and changes the state space. I did not check the separate rational cycle classification.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct transfer. A warning about exchanging a cutoff with an observation horizon.
- Collatz conjecture (2026-12-22) — CHECKED the proposed inference from finite agreement to periodicity fails in this enlarged class.
