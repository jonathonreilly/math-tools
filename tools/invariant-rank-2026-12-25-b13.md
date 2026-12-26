---
name: Rank bounds by a normalized quadratic lift
does: Use ordinary endpoint mixing to bound how many singular directions survive arbitrary bounded path weights.
use_when: Conditioning on the endpoints of a random path leaves a bounded scalar multiplier of a Markov transition.
kind: decay-and-gaps
field: Ergodic theory and operator estimates
status: proved
checked: CHECKED by Codex by extending the library's invariant quadratic lift to two families, with scalar steps in work/Comparisons.lean.
source: https://arxiv.org/pdf/2612.40993v1 — Lemma 4.6, pp. 74–78, (64)–(66). Extends LIBRARY invariant-rank.md of 2026-12-20, C170 §§1–2 and C171 §§1–3
found: 2026-12-26
---

## Statement

PROVED. Let $P$ be a stationary Markov kernel on a standard Borel probability space $(X,m)$ and $\Pi f=\int f\,dm$. Write $p(dx,dy)=m(dx)P(x,dy)$ and assume $\|P-\Pi\|_{2\to2}\le r\le1$. Define $Af(x)=\int w(x,y)f(y)P(x,dy)$ for measurable $|w|\le1$. For any two orthonormal $n$-tuples in complex $L^2(m)$ the paper bounds $n^{-1}\sum_j|\langle g_j,Af_j\rangle|$ by $n^{-1/2}+C r^{1/4}$.

CHECKED refinement here. The same average is at most
$$\sqrt{r+(1-r)/n}.$$
For $\sqrt r<\epsilon\le1$, the spectral projection of $|A|$ on $(\epsilon,1]$ has rank at most $\lfloor(1-r)/(\epsilon^2-r)\rfloor$. Keeping this subspace gives operator error at most $\epsilon$. No reversibility or pointwise density is assumed.

CITED prior case. For a stationary, reversible, positive semidefinite Markov operator $T$ of discrete spectrum commuting with a measure-preserving action of $H=(\mathbb Z/2)^3$, let $t_i$ denote the decreasing eigenvalues and $\nu_i$ the invariant ones, counting multiplicities and padding by zeros. Then $t_9^2\le(1+\nu_2)/2$. For positive integral $u$, if $T^u$ is trace class, all $\operatorname{Tr}(hT^u)$ are nonnegative and $\sum_i\nu_i^u\le3/2$, then $\sum_{i\ge9}t_i^{57u}\le12(3/4)^{28}<1/200$. See [C170 §§1–2](https://github.com/nihilist-narwhal/yang-mills/blob/0e3da767e7b085119cc94bd7a95fd07c924ae4c7/codex/research/170-collision.md) and [C171 §§1–3](https://github.com/nihilist-narwhal/yang-mills/blob/0e3da767e7b085119cc94bd7a95fd07c924ae4c7/codex/research/171-neutral.md) as cited by the library.

## Why it works

Rotate each $g_j$ by a scalar phase and set $F=(f_j)$ and $G=(g_j)$. The sum is bounded by $E_p|G^*F|$. The paper truncates lengths. Instead put $U=FF^*/|F|$ and $V=GG^*/|G|$, zero at zero. Then
$$
(E_p|G^*F|)^2\le E_p(|F||G|)\ E_p\operatorname{tr}(UV)\le n E_p\operatorname{tr}(UV).
$$
Both matrix fields have mean square Hilbert–Schmidt norm $n$. Their means have Hilbert–Schmidt norms $a,b\le1$. Indeed, for each $j$ apply Bessel to $f_j/|F|$ against the $f_i$ and sum in $j$. Apply the centered mixing bound entrywise and Cauchy–Schwarz across entries. This gives
$$
E_p\operatorname{tr}(UV)\le ab+r\sqrt{(n-a^2)(n-b^2)}
\le rn+(1-r)(a^2+b^2)/2\le rn+1-r .
$$
For the rank assertion take orthonormal $f_j$ in the projection and their images under the polar isometry as $g_j$. Each pairing exceeds $\epsilon$. For $r=0$, a Fourier phase matrix on $n$ uniform points has all singular values $1/\sqrt n$, attaining the average bound.

CHECKED prior case. Two of nine simultaneous eigenvectors carry the same character. Use them for both families. Each entry of the normalized matrix is then invariant, so only the invariant contraction $\nu_2$ is needed. The proof above at $n=2$ applies directly, including at points with nontrivial stabilizer. Apply it also to $T^u$ to get $t_9^{2u}\le3/4$. Averaging the eight twisted traces gives the invariant trace, hence $\operatorname{Tr}T^u\le12$. Use $56u$ powers for contraction and the remaining $u$ for summability. [Lean](../work/Comparisons.lean) and [axioms](../work/Comparisons-2.log) cover the two-family scalar estimate and flat-tail identities.

## Limits

CHECKED limitations. On $N$ uniform points take $P=\Pi+r(I-\Pi)$ and $w=1$. For fixed $0<r<1$, the excited trace of $P^k$ is $(N-1)r^k$ for every $k\ge1$. Operator mixing alone gives no uniform heat trace. Conversely use the same chain on $H$ with translations. Its invariant trace is one while all seven charged eigenvalues approach one as $r\uparrow1$. The strengthened estimate is a hand derivation. The full dynamical resolvent argument was not verified.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, open for bounding multiplicity above a threshold in a scalar-weighted transfer sector. First isolate an unsigned quotient kernel with an independently known contraction and exhibit the disintegration. Test the remaining small eigenvalues at an earlier physical time with a trace estimate. The example above kills the transfer if only the contraction is available. The neutral full kernel itself with weight one gives no new gap input.
- Yang–Mills mass gap (2026-12-20) — CITED earlier open test at $u=D/16$. The library's rank-one route requires mean swap information at most $1/3600$ across 64 pairs for the squared center-averaged half kernel, and mean twist ratio at least $3/4$. See [sector-bridge](sector-bridge.md) for a different test targeting the remaining leaders.
