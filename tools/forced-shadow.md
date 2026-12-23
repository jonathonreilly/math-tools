---
name: Amplifying a rare event by a random forced shadow
does: Convert a coarse global counting bound into an exponentially small single-site probability by forcing many sites jointly.
use_when: A symmetric increasing event fixes several higher-rank choices and a single event is smaller than the counting error.
kind: concentration
field: Extremal set theory
status: proved
checked: CHECKED by Codex for the endpoint constants and independence of the restricted witness sets.
source: [120 · correlation, rate and forced-set lemmas](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000120-long-secrets-cheap-sharing/tex/sizes.tex#L23-L92)
found: 2026-12-22
---

## Statement

**PROVED.** Let $n\ge10$, $h=\lfloor n/2\rfloor$, $N=\binom nh$. Draw uniformly from all upward-closed subfamilies of the Boolean lattice, including the empty and full families. The probability $p$ of containing any specified $(h-2)$-set is at most
$$
\exp\left(-\frac{(h-1)(h-2)(h-3)}{28h}\right).
$$
The reusable intermediate bound is the following. For a family $A$ of $(h-2)$-sets call an $h$-set forced if it contains a member of $A$. For $|B|=h-1$ let $c_B$ count its forced immediate supersets. Then
$$
h |A|\log(1/p)\ \ge\ \sum_B(3/7-2^{-c_B}).
$$

## Why it works

**PROVED.** Count families containing $A$ and everything above level $h$. Positive association (the note couples single-set toggles with the same coins) gives at least $2^N p^{|A|}$. To upper bound, let $Z_j(U)$ count upward-closed families truncated at rank $j$ with top layer contained in $U$. For $0\le j<h$ induction gives $Z_j(U)\le[2(8/7)^{1/(j+1)}]^{|U|}$. The base is immediate. Toss fair coins on $U$. A lower neighbor with all $d=n-j+1$ upper neighbors available contributes a factor $2(8/7)^{1/j}$ if all are chosen, one otherwise. Each coin occurs at most $j$ times. Finner's inequality (iterated Hölder) bounds the product expectation by the product of $j$-norms. The moments are at most $1+(8/7)2^{j-d}\le8/7$. There are at most $j|U|/d$ such neighbors by incidence counting.

At rank $h$ make the factor zero if a forced upper neighbor is missing. Its $h$-moment is at most $2^{-c_B}+4/7$. Comparing counts and using $\log x\le x-1$ gives the intermediate bound. Now independently include each small set in $A$ with probability $\rho=4/((h-3)\binom{h-1}2)$. For fixed $B$, witness forcing of $B+i$ by deleting two elements **of $B$**. These trials are independent across $i$ because each witness has exactly one point outside $B$. Each succeeds with probability at least $4/(h+1)$, so $\mathbb E2^{-c_B}\le e^{-2}<1/7$. Taking expectations and using $\binom n{h-1}\ge\binom n{h-2}$ gives the result.

## Limits

**CHECKED.** At $h=5$, $\rho=1/3$. The high-rank moment needs $d\ge h+1$, while the induction below it uses $d\ge j+3$. Independence applies only to the selected subevents. The unrestricted shadows overlap. The source cites earlier, stronger enumeration results. This is an elementary route to the tail.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Try forcing a sparse random family of block defects to overcome an extensive counting error. First check positive association of the required joint defects. Reflection positivity alone gives no such inequality, and the monotone Boolean order is absent for general holonomies. No direct application established.
