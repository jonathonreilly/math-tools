---
name: A balanced sign test for two nearly stationary eigenvectors
does: Converts a lower tail bound on the likelihood of two opposite slices under independent marginals into a gap and a trace bound.
use_when: The positive transfer kernel is visible through its square and pointwise minorization fails on rare configurations.
kind: decay-and-gaps
field: Spectral theory and lattice gauge theory
status: conditional
checked: CHECKED the sign argument and the extension allowing bad pairs by hand. No kernel replay.
source: https://hexagonmath.org/2612.12554v1 · Yu Tong, §2, Lemma 4 and (2.4), pp. 9–10. Pair-exception version derived here.
found: 2027-01-01
---

## Statement

**CHECKED · Extension.** Let $A$ be a real symmetric, entrywise nonnegative, positive semidefinite Hilbert–Schmidt integral operator of Hilbert–Schmidt norm one on $L^2(dx)$. Let $J=A(x,y)^2dx\,dy$ have marginal $\mu(dx)=p(x)dx$. Define $R=dJ/d(\mu\otimes\mu)$ on the marginal support. Take $0<c\le1$, $\delta=(\mu\otimes\mu)\{R<c\}$ and $a=(1-\delta)\sqrt c$. If $a>0$ and $\sqrt\delta\le a^2/8$, then for decreasing eigenvalues, with zeros appended,
$$
 \lambda_0\ge a,\qquad \lambda_1/\lambda_0\le1-g,\quad g=\sqrt c\,a/4,
 \qquad
 \sum_{i>0}(\lambda_i/\lambda_0)^p
 \le(a^{-2}-1)(1-g)^{p-2}\quad(p\ge2).
$$

## Why it works

**CHECKED.** Test against $\sqrt p$ for the first assertion. Work with kernel $B=\sqrt R$ in $L^2(\mu)$, which is a unitary change on the marginal support. Its rows have norm one. Put $\sigma=\lambda_0$, $\zeta=\lambda_1/\sigma$. If $\zeta\ge3/4$, choose a real unit $f$ in the top two-dimensional subspace with $\|f_+\|^2=\|f_-\|^2=1/2$, by continuity along a semicircle. Each self-pairing is at least $\sigma(\zeta-1/2)$ since the other is at most $\sigma/2$ and the cross term is nonnegative. Row Cauchy–Schwarz gives $\int f_\pm\,d\mu\ge\sqrt2\,\sigma/4$. On the bad pairs the integral of $f_+(x)f_-(y)$ is at most $\sqrt\delta/2\le\sigma^2/16$. Thus
$$
 \sigma(1-\zeta)\ge\langle |f|,B|f|\rangle-\langle f,Bf\rangle
 =4\langle f_+,Bf_-\rangle\ge\sqrt c\,\sigma^2/4.
$$
For $\zeta<3/4$ the conclusion follows from $g\le1/4$. Peel two powers off the final sum and use $\sum\lambda_i^2=1$.

## Limits

**ARGUED.** Smallness is under independent marginals. Under the joint law even a disconnected chain can give no bad samples. Increasing the final exponent changes the geometry on which one must establish the input.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **ARGUED · Open.** Use $A$ proportional to the neutral projection of a positive power of the Wilson transfer, or that full power. Test a measured rectangle $E\times F$ first. Its deficit $\mu(E)\mu(F)-J(E,F)/c$ lower-bounds $\delta$. A single large deficit can rule out the proposed floor.
