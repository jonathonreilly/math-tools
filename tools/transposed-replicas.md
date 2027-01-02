---
name: Cancelling marginal invariants with two three-copy positivity tests
does: Exclude prescribed pure-state marginals by combining ordinary and whole-copy-transposed positive contractions.
use_when: Local swap data determine most permutation moments but each positivity test leaves free moments.
kind: rigidity
field: Quantum marginal problems
status: proved
checked: Codex checked the deletion and Gram formulas by hand and expanded both polynomials. Lean 4.37.1 checked the supplied orbit sums and margin without axioms.
source: https://arxiv.org/pdf/2612.37243 §§3.1–3.3, Apps. A–B, PDF pp. 3–4 and 6–8
found: 2026-12-29
---

## Statement

PROVED. Take a pure state $\rho$ on $n$ parties of equal dimension $d$. Assign to each party a permutation of three copies, in order $e,r,r^2,s,rs,r^2s$ with $r=(123),s=(12)$. Let $L$ denote the real part of its expectation in $\rho^{\otimes3}$ averaged over assignments with given counts. Work linearly with real coefficients. Multiplication of letters below means placement at **different sites** followed by averaging.

Group counts by sorting the three even counts and the three odd counts separately, then sorting the two triples. For maximally mixed marginals through size $\lfloor n/2\rfloor$, put the largest even count $z$ at $e$ and largest odd count $w$ at $s$. With $k=n-z-w$, $h=w+\#r+\#r^2$, one has
\[
 k\le\lfloor n/2\rfloor\ \Longrightarrow\ L=d^{-k-\min(h,n-h)}.
\]
Use either of two coefficient systems $(X,Y,M)$.
1. $X=\sum_g g$, $Y=\sum_g\operatorname{sgn}(g)g$, $M=\sum_g\pi(g)\otimes g$ with $\pi(r)=\operatorname{diag}(e^{2\pi i/3},e^{-2\pi i/3})$, $\pi(s)$ swapping the two coordinates.
2. For $X,Y,M_{11},M_{12},M_{21},M_{22}$ use respectively the rows
\[
\begin{pmatrix}
d+1&-1&-1&d+1&-1&-1\\
d-1&1&1&1-d&-1&-1\\
0&1&1&0&1&1\\
0&-1&1&0&1&-1\\
0&1&-1&0&1&-1\\
0&-1&-1&0&1&1
\end{pmatrix}.
\]
In either system take factors $X,Y$ or copies of $M$ contracted against any auxiliary vector, using $n$ sites in total and real polynomial coefficients after contraction. Then $L$ of the product is nonnegative. Hence any nonnegative combination cancelling the free orbits and giving a negative known sum rules out the marginals.

## Why it works

CHECKED. Global left and right permutations fix the copy state. Together with inversion after taking real parts they give the 72 symmetries of the parity triples. Only $k$ parties move copy three. Inserting its uniform marginal deletes it at price $d^{-k}$ and leaves $h$ swaps. Complementary purities agree by purity of the state.

The first system consists of group averages. For the second, transpose the third copy at **every** party. The state stays positive. With $V|i\rangle=\sum_j|ijj\rangle$, $V_\pm=(I\pm s)V$, the transformed matrix is the Gram product of the column $(V_+,-V_-)^t$ with its adjoint. The transformed scalars are $(d\pm1)(I\pm s)-V_\pm V_\pm^*$, positive since $V_\pm^*V_\pm=2(d\pm1)I$. Singlet contraction of two matrix factors gives $AD-BC$ for entries $A,B,C,D$ after averaging.

PROVED example. At $(15,3)$ twelve ordinary and four transposed terms suffice. CHECKED. My [expansion](../work/2026-12-23/b18/orbits.py) of the factored certificate gives 448 rows with 34 active free orbits, all at $k=8$, opposite coefficients, and known sum $-15257631744$ in units of $3^{-15}$. [Lean](../work/2026-12-23/b18/Orbit.lean) checks that cancellation, the known sum and two error charges from the supplied rows. Log.

## Limits

CHECKED extension by hand, conditional on the expansion. Let $\delta$ be the largest trace norm distance of a seven-party marginal from uniform. All smaller marginals have distance at most $\delta$ by contraction. Replacing copy three costs at most $\delta$ by operator norm duality when $k>0$, zero otherwise. The remaining purity error is at most $\delta^2$ by expanding about the identity. Thus positivity requires
\[
15257631744\le334490269211428418369100\,\delta+
3113651793340126330128\,\delta^2 .
\]
The charges sum absolute **combined** orbit coefficients with weights $3^{15}1_{k>0}$ and $3^{15-k}$ on known orbits. Hence $\delta>1/25000000000000$. This is a crude robustness check. The paper cites prior quantitative work. Lean checks the aggregate arithmetic, not extraction, exhaustiveness, contraction positivity or the trace norm argument. I did not check the separate Scott endpoint proof.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Open for a purification of a transfer density. A swap on one half measures its purity. First test whether local constraints fix enough other words to eliminate all mixed contractions. An immediate failure of a local-only version is the identical proper marginals of a GHZ vector and its dephased mixture, despite different global purities. Never apply pure-state deletion directly to a thermal state.
- Quantum marginal problem (2026-12-29) · ARGUED. The minimum mixed rank realizing the fifteen-qutrit data is a natural next test. At rank two include the purifying qubit as a separate species. Complementary purity then involves that qubit.
