---
name: A minimum join for skew autocorrelation defects
does: Converts all attainable residues of the even autocorrelations modulo eight into an exact graph parity problem.
use_when: A reflected binary sequence should have small correlations at many specified lags.
kind: counting
field: Combinatorics of sequences
status: proved
checked: CHECKED by Codex by hand in both directions. Lean 4 checked the obstruction at length 17 from the two sign laws only.
source: https://doi.org/10.5281/zenodo.25652655 §§4.2–4.4, pp. 5–8, for the fold and the zero-defect doubling law. The join and converse are derived here.
found: 2026-12-26
---

## Statement

**CHECKED, extension.** Let $N=2k+1$, $k\ge2$, $A_0,\ldots,A_{2k}\in\{\pm1\}$, $A_iA_{2k-i}=(-1)^{k+i}$. Write $c_v=\sum_{j=0}^{2k-v} A_j A_{j+v}$. Put
$$b_u=\frac{(-1)^k c_{2k-2u}-1}{4}\pmod 2\qquad(0\le u<k).$$
These are integral before reduction and $b_0=0$. The following graph describes exactly which remaining bit strings occur.

1. On $1,\ldots,k$ form the permutation $D(t)=\min(2t,N-2t)$. Mark an arrow negative if $2t>k$. Make one vertex per cycle and distinguish the cycle containing $k$.
2. For $1\le u<k$ put an undirected edge labelled $u$ between the cycles of $u$ and $u+1$. Allow loops and parallel edges. Let $T$ include each undistinguished cycle with an odd number of negative arrows. Add the distinguished cycle precisely if needed to make $|T|$ even.
3. The edges with $b_u=1$ can be exactly any $T$-join, meaning an edge subset with odd degrees precisely at $T$. For $s$ cycles every such subset comes from exactly $2^{s+1}$ sequences, or $2^{s-1}$ with $A_0=A_1=1$.

Consequently for arbitrary nonnegative weights $w_u$,
$$\sum_{u=0}^{k-1} w_u c_{2k-2u}^2 \ \ge\ \sum_{u=0}^{k-1}w_u+8\min_{J\text{ a }T\text{-join}}\sum_{u\in J} w_u.$$
Every selected lag has absolute correlation at least three. The minimum is exact for the residue cost, with no claim of simultaneous attainment of the squared lower bounds.

## Why it works

**PROVED in the paper for Barker sequences at positive lags. CHECKED for arbitrary skew signs.** Reflection gives $(-1)^kc_{2k-2u}=2\sum_{j<u}(-1)^jA_j A_{2u-j}+(-1)^u$. With all paired products $+1$ the right side is one. Changing any one product changes the sum by four up to sign. Hence
$$(-1)^{b_u}=\prod_{j<u} A_jA_{2u-j}=A_u\prod_{j=0}^{2u}A_j.$$
Divide by the previous identity. For $y_t=A_{t-1}A_t$ this gives $y_{2t}y_t=(-1)^{b_{t-1}+b_t}$ for $1\le t<k$. Also $y_{N-t}=-y_t$. Thus $y_{D(t)}=\operatorname{sgn}(N-4t)(-1)^{b_{t-1}+b_t}y_t$. Doubling permutes nonzero residues modulo sign since $N$ is odd.

Multiply around every complete cycle. Each selected edge changes the parity at both ends, and loops contribute twice. The missing equation at $k$ cuts its cycle into a path. This proves necessity. Conversely assign one free initial sign per cycle or path and propagate. Extend by $y_{N-t}=-y_t$, choose $A_0$ and reconstruct successively. Reflection of $A$ follows by starting at the centre and moving out one step at a time. The reconstructed bits agree by induction from $b_0=0$. Fixing $A_0=A_1=1$ fixes the initial sign of the sequence and the free sign on the path through $1=D(k)$.

## Limits

**CHECKED.** The paper's Lemma 4.4(i) includes $u=k$ where the lag is zero and $c_0=N$. At $N=17$ the cycle $3,6,5,7$ contains three negative arrows. Its zero-defect condition fails, as on p. 8 despite the contrary remark on p. 7. The separate Lean lemma oddOrbit checks the sign contradiction. At $N=19$ the path $1,2,4,8,3,6,7,5,9$ leaves no further cycle. This test cannot prove the paper's general nonexistence theorem. I did not replay its formal proof.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. The centre has signs, but general Wilson correlators lack both this fold and the unit-modulus product constraint.
- Littlewood merit factor problem (2026-12-26) · ARGUED, open. Use the minimum join to prune skew sequences with a weighted energy budget. On lengths with just the distinguished cycle the extra bound vanishes, ruling out a uniform improvement by this test alone.
