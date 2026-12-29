---
name: Fourth-moment drift under successive projections
does: Force logarithmic loss near square samples even when a frame nearly saturates the Welch bound.
use_when: A volume is built by random Gram–Schmidt and a first-moment comparison loses all curvature near equality.
kind: bound
field: Frame theory
status: proved
checked: CHECKED by Codex. Checked the discrete second difference, quartic term, phase split and complementary determinant identity.
source: https://hexagonmath.org/2612.09656v1 §§1–3, profile theorem, drift lemma and complementary samples.
found: 2026-12-28
---

## Statement

PROVED. Let $F$ be an $m$ by $n$ matrix with unit columns, $n>m\ge1$, over $\mathbb R$ or $\mathbb C$ of real scalar dimension $\beta=1,2$. For a uniform $k$-subset $J$, put $G_J=F_J^*F_J$ for $k\le m$, $F_JF_J^*$ otherwise. With $L=\min(k,m)$, $M=\max(k,m)$ set
\[
D_k=\log[(n/m)^L\binom ML/\binom nL]-E\log\det G_J,\quad
T_k=\beta^{-1}\log(1+L(n-M)/[(n+1)(M-L+1)]).
\]
Use empty determinant one and infinite deficit for any singular sample. With $R=\min_F D_m$, an absolute $C$ works for all $0\le k\le n$:
$T_k-C\le D_k\le T_k+C+D_m-R$.

## Why it works

CHECKED. For full spark delete a random direction, project and normalize survivors. At dimension $r\ge2$, $N=n-m+r$, let $p_{ij}=v_i^*v_j$, $z=|p_{ij}|^2$, $w=(N-r)/(r(N-1))$, brackets denoting distinct pair averages. The second forward difference at $m-r$ is $E\langle-\log(1-z)\rangle+\log(1-w)$ since the next squared distance picks up $1-z$. Welch and Jensen bound it below by $E(e+M_4/2)-w^2/2$ for $e=\langle z\rangle-w$, $M_4=\langle z^2\rangle$.

PROVED key step. Set $B=\min(r,N/r)^{1/100}$, $\tau=B^3/\sqrt r$. Replace $x^4$ beyond $\tau$ by its tangent and call its expected pair average at $|p_{ij}|$ $V_r$. For $r\ge3$,
\[
V_{r-1}-V_r\ge [c-C E(1+r^2(e+M_4))/B]/r^3,\quad c=6\text{ real},\ 4\text{ complex}.
\]
Subtracting $d=p_{ik}p_{kj}$ from $p=p_{ij}$ gives quadratic gain $4|p d|^2+2\Re(\bar p^2d^2)$. Restrict to rows with $N^{-1}\sum_{j\ne i}|p_{ij}|^4\le B^3/r^2$. Triple sums are four and two times cubic traces of the off-diagonal matrices $|p_{ij}|^2,p_{ij}^2$ respectively. Adding the diagonal gives tensor Gram matrices. Negative eigenvalues thus cost at most their squares. Only in the real case do both traces coincide. Summation by parts reserves a fraction of $M_4$ to absorb the drift error. For $k>m$, orthonormal rows $V$ spanning the orthogonal complement give $\det G_J/\det FF^*=\det(V_{J^c}^*V_{J^c})$ by Sylvester.

## Limits

ARGUED. A tangent cutoff on modulus is essential to the given expansion near parallel vectors. The absolute constant is unspecified. I did not audit the bad-triple estimates, final summation or Haar comparison. An additive constant can dominate far from the square case.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct gap estimate. The logarithmic penalty is a warning for randomly projected determinants. Check first whether the covariance reduction really samples uniform columns and whether the loss cancels between volumes. The real versus complex coefficient alone does not distinguish the needed gauge dynamics.
