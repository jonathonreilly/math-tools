---
name: Separating logarithmic coefficients from a faster expansion
does: Rule out a flat linear combination by testing only the first nonzero coefficient against slow functions.
use_when: Replacing the slowest sector by its formal series would introduce errors larger than all the scales of interest.
kind: multiscale
field: Asymptotic analysis and differential algebra
status: proved
checked: Codex checked the first-coefficient argument and its dependence on two distinct injectivity hypotheses.
source: https://hexagonmath.org/2612.06783v4 §4 real-ray quasianalyticity and semi-formal decoupling lemmas
found: 2026-12-26
---

## Statement

PROVED for the paper's coefficient algebra. CHECKED formulation. Take $E>0$, $V=v^{1/E}$ and $v\to+\infty$. A class of complex germs $w$ has Laurent asymptotics in $V^{-1}$ with a finite principal part and error $O(V^{-k-1})$ after degree $k$. Assume zero expansion implies the zero germ. Let finitely many complex functions $R_j(u)$ be polynomially bounded as $u\to+\infty$, with no nontrivial constant linear combination $O(e^{-a u})$ for any $a>0$. If
$$
 \sum_j w_j(v) R_j(\log v)=O(v^{-N})\quad\text{for every integer }N>0,
$$
then every $w_j$ vanishes identically as a germ. In particular one can use distinct monomials of slow jets if every nonzero polynomial in these jets fails to decay faster than every power of $1/u$.

## Why it works

CHECKED. Take the first index $k$ at which some Laurent coefficient $c_j$ is nonzero. After multiplying by $V^k$, the combination $\sum c_jR_j(u)$ is $O((1+u)^A e^{-u/E})$ for some fixed $A$, taking $N$ sufficiently large. This contradicts the hypothesis at $a=1/(2E)$. In the source a common summation direction supplies injectivity for the fast algebra. The slow tuple is kept exact until this last test. A formal identification of its asymptotic series is used only to reject flat polynomials in the slow variable.

## Limits

Without the fast hypothesis take $w=e^{-v}$ and $R=1$. Without the slow hypothesis take $R_1=1,R_2=e^{-u}$ with $w_1=-v^{-1},w_2=1,E=1$. A formal expansion of the combined expression alone cannot detect either failure. CITED summability results in the paper and the joint independence of its chosen prime functions were not rechecked.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED, failed as an inference from perturbative data. A term $e^{-c\beta}$ with $c>0$ is invisible to a power expansion at large coupling yet can survive a volume factor exponential in $\beta$. First supply an injectivity or remainder theorem on the actual family. An asymptotic expansion at each fixed volume does not suffice.
