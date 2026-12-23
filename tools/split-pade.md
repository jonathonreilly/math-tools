---
name: Weighted Padé boxes with repeated exponential scales
does: Force all sufficiently late integer points in shrinking product boxes into one fixed rational subspace.
use_when: Several exponential factors coincide and a Wronskian may collapse onto a proper block subspace.
kind: rigidity
field: Diophantine approximation
status: proved
checked: Codex checked the slope gap, determinant order and dual pairing argument
source: https://hexagonmath.org/2612.05926v1 §2, Lemma 2, pp. 1–3
found: 2026-12-22
---

## Statement

PROVED. Let $A=D C\operatorname{diag}(e^{\lambda_i})$ with $C\in GL_k(\mathbb Q)$, $\lambda_i\in\mathbb Q$ possibly repeated, and $D$ invertible real diagonal. If fixed real $\beta_j$ have negative sum, one proper rational linear subspace contains every $x\in\mathbb Z^k$ satisfying $|(Ax)_j|\le e^{\beta_j T}$ for some $T\ge T_0$, with $T_0$ sufficiently large.

## Why it works

Absorb row factors into small slack. For the inverse transpose put $B=C^{-t}\operatorname{diag}(e^{-\lambda_i})$, $a_j=1+(\beta_j-\bar\beta)/c>0$ with $c$ large. Among nonzero rational planes splitting over equal-exponent blocks minimize $w(S)/t$, where $t=\dim S$ and $w$ is the maximum weight of a row basis of $C^{-t}|_S$. Break ties by least dimension. CHECKED. Only finitely many weights occur. Take $\kappa<t/w(S)$ near it but larger than every proper split subplane's reciprocal slope.

In an integral block basis of $S$, replace exponentials by functions of $z$. Impose order $\lfloor\kappa a_j M\rfloor$ at zero on the decreasing-weight greedy row basis times a polynomial column of degree below $M$ in divided powers. Pigeonholing gives integer coefficients of size $e^{O(M)}$. Earlier rows imply all omitted orders. On the split coefficient span $U$, dimension $u$, the Wronskian after stripping exponentials is nonzero by independence within blocks and distinct exponential growth across them. It has degree at most $u(M-1)$ and order at least $\kappa w(U)M-u^2$. Thus $U=S$.

At one, extra derivatives of order at most $(t-\kappa w(S))M+O(1)$ beyond the first $t$ restore spanning. Clearing factorials and exponent denominators, the Taylor tail and Cauchy estimate yield integer spanning vectors with $|(By)_j|\le Q^{1-a_j+\delta}$ for any fixed $\delta>0$, first at $Q=M^M$, then between successive scales. At $Q=e^{cT}$ their integer pairing with $x$ is at most $k e^{(\bar\beta+c\delta)T}<1$ in modulus. Hence $x\in S^\perp$.

## Limits

The proper-plane contradiction requires the minimal-dimension tie break. A changing mixing matrix or nonnegative sum is outside the result. I did not audit the separate broad E-value generalization or the imported product theorem.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. No direct use seen. Wilson spectral sums do not supply integer pairings with rational exponential slopes.
- Normality of e (2026-12-22) · ARGUED. This tests early repetitions. Even superlinear complexity alone cannot give digit frequencies.
