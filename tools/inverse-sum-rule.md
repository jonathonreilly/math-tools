---
name: An inverse transfer sum rule for separated insertions
does: Converts a gap and locality under conjugation into a linear bound on the variance of a sum.
use_when: Ordinary correlations are unknown but a one-step conjugation has strictly bounded support.
kind: bound
field: Statistical mechanics
status: proved
checked: Codex · Checked the commutator cancellation and the estimate with a norm error for imperfect separation.
source: https://github.com/Jehu-Lara/yang-mills/blob/128eead22451eaf123e01aa6a4a3ad0e70166c7b/G24/paper/uniform-gap-excess.tex §2, sum rule lemma
found: 2026-12-26
---

## Statement

**PROVED.** Let $T$ be a real symmetric positive definite matrix with unit vector $\Omega$, $T\Omega=\Omega$, and $T|_{\Omega^\perp}\le e^{-m}I$, $m>0$. Take real matrices $b_j$ all satisfying $b_j^t=s b_j$ with the same $s\in\{1,-1\}$. Require $[Tb_iT^{-1},b_j]=0$ for $i\ne j$. With $\langle b\rangle=\Omega^t b\Omega$,
\[
 2\sinh(m)\Big\|\sum_j(b_j-\langle b_j\rangle I)\Omega\Big\|^2
 \le\sum_j\|b_j\|\cdot\|T^{-1}b_jT\|.
\]
In the paper $T$ is a normalized product of on-site factors, commuting nearest-neighbor diagonal weights and on-site factors. Conjugation enlarges each support by at most one site on each end. Separate those enlarged intervals from the other original supports.

## Why it works

**CHECKED.** Insert $M=T^{-1}-T$, zero on $\Omega$ and bounded below by $2\sinh m$ on the complement. For distinct indices
\[
 \langle b_i\Omega,M b_j\Omega\rangle
 =s\langle [Tb_iT^{-1},b_j]\rangle.
\]
To see the second term, transpose the scalar involving $T$ and insert $T^{-1}$ at the right. For a diagonal term discard the nonpositive contribution of $-T$, use $T\Omega=\Omega$, then Cauchy–Schwarz. In particular imperfect separation costs at most $\sum_{i\ne j}\|[Tb_iT^{-1},b_j]\|$ extra on the right.

## Limits

Reality and the common transpose sign matter for the cancellation as written. For a compact operator with unbounded inverse, domain and norm estimates are additional work. Even arbitrarily short range gives no bound on the size of the conjugation.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open as an obstruction.** Try a spatial array of gauge-invariant insertions. A superlinear variance against bounded total cost per insertion would contradict a fixed blocked gap. First test boundedness of inverse conjugation on high representation labels. A diverging cost makes the test inconclusive.
