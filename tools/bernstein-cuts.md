---
name: Degree elevation for narrow entropy averages
does: Convert an elevated polynomial coefficient bound into a single-cut entropy estimate.
use_when: A binomial average loses the entire entropy gain to curvature at its natural variance.
kind: comparison
field: Fermionic quantum information
status: proved
checked: CHECKED by Codex — checked the hypergeometric coefficient law, variance and entropy curvature loss.
source: https://hexagonmath.org/2612.05730v1 — §2 curvature lemma, §§4 and 6 spectral weights and averages over nearby cuts, §3 for the two windows
found: 2026-12-22
---

## Statement

PROVED. For a finite-dimensional permutation-invariant density operator on $n\ge2$ slots put $S_j=-\operatorname{Tr}\rho_j\log\rho_j$, $f_j=\binom nj\operatorname{Tr}\rho_j^2$ for the $j$-slot marginal, $f_0=1$. For integer $1\le k\le n/2$, $N>n$, expand
$$\sum_j f_j\binom nj t^j(1-t)^{n-j}=\sum_l b_l\binom Nl t^l(1-t)^{N-l}.$$
Randomize $l$ between the two adjacent integers bracketing $kN/n$, preserving that mean. Then
$$S_k-\log\binom nk\ge1-E b_l-\frac8k[k(1-n/N)+1].$$

## Why it works

CHECKED. Multiply by $(t+1-t)^{N-n}$. The new coefficient is $E[f_J|l]$ with probabilities $\binom nj\binom{N-n}{l-j}/\binom Nl$. Thus $EJ=k$, conditional variance $l(n/N)(1-n/N)(N-l)/(N-1)$, and the two conditional means differ by at most one. Entropy concavity in slot number gives $S_k\ge ES_J$. Use $S_j\ge-\log\operatorname{Tr}\rho_j^2$ and $-\log f_j\ge1-f_j$. Bound the factorial remainder at $m=k,n-k$ with shifts $\pm(J-k)$ by $4(J-k)^2/m$ after subtracting the linear term $h\log m$, by summing logs or integrating for negative shifts.

Choosing $N-n$ near $an k^{-1/3}$ gives width of order $k^{1/3}$ at fixed $a$. For fermions the polynomial is a convex combination of Legendre polynomials from the two-copy transfer, so degree elevation acts on known modes.

## Limits

Bounds on real polynomial values alone need not bound elevated coefficients sharply. The high-mode estimates and small excitation split were not fully checked. No conclusion here that every cut satisfies the sharp purity conjecture.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Untested. A pressure average over sides would need concavity in that same index and a controlled baseline curvature. Check three neighboring exact sizes first. Trace moments give log convexity in time, so the entropy argument cannot simply be copied.
