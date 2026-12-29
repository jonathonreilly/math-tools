---
name: Entropy cutoff for overlapping tests under independent erasures
does: Converts a full-string operator discrepancy into a dimension-free lower bound on partial-string trace distance.
use_when: Conditional vectors overlap too much for summing their projectors and observations erase coordinates independently.
kind: comparison
field: Quantum information
status: proved
checked: CHECKED by Codex — dyadic geometric sum, entropy sign and strip exponent by hand
source: https://hexagonmath.org/2612.09711v1 §3, spectral cutoff and interpolation from partial strings
found: 2026-12-28
---

## Statement

PROVED. For binary strings $x$ of fixed finite length with probabilities $p_x>0$ on the support, take unit vectors $u_x$ in a common finite-dimensional Hilbert space, $P_x=u_xu_x^*$, $\tau=\sum p_xP_x$. Use bits and put $C=H(p)-S(\tau)$, Shannon minus von Neumann entropy. Let $A_x$ be Hermitian, $\|A_x\|_1\le2p_x$ (trace norm), and $\sum\operatorname{tr}(P_x A_x)\ge d>0$. Set $\log_2 L=64(C+1)/d^2$. There are $M_x\ge0$ with $\sum M_x\le4LI$ and $\sum\operatorname{tr}(M_xA_x)\ge d/2$.

CHECKED consequence. Reveal each bit independently with probability $0<q<1$, retaining positions, with channel $W(y|x)$. Then for $\alpha=\min(1,q/(1-q))$,
$$\eta=\sum_y\left\|\sum_x W(y|x)A_x\right\|_1\ \ge\ 2(d/(16L))^{1/\alpha}.$$

## Why it works

CHECKED. In an eigenbasis of $\tau$ sample $(x,j)$ with probability $p_x|\langle j,u_x\rangle|^2$. The mean of $\log_2(\lambda_j/p_x)$ is $C$. Its negative part has mean at most one because $\log_2^+ v\le v$ and $p_x\langle u_x,\tau^{-1}u_x\rangle\le1$ on the support. In bin $2^{-h-1}<p_x\le2^{-h}$ set $Q_h=1_{\tau\le L2^{-h}}$, $M_x=Q_hP_xQ_h$. The discarded mean squared length is at most $d^2/64$, losing at most $4\sqrt{d^2/64}$. Bin sums are bounded by $2^{h+1}Q_h\tau Q_h$. At eigenvalue $\lambda$ sum only $2^h\le L/\lambda$, giving $4L$.

Now $f(z)=\sum_{x,u}\operatorname{tr}(M_xA_u)z^{d_H(x,u)}$ has $f(0)\ge d/2$ and unit-disk bound $8L$. Erasure replaces $z$ by $1-q+qz$ and gives bound $4L\eta$ on that disk by summing revealed mismatches. The map $(1+z)/(1-z)$ sends its boundary to real part $(1-q)/q$. Three lines at $1$, or direct inclusion of zero, gives the exponent.

## Limits

The dimension is absent but unbounded $C$, vanishing $d$ or vanishing reveal probability can destroy the bound. For identical vectors $C=H(p)$. The quantum recovery and symmetric-extension arguments supplying $d$ were not verified.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — Open. Encode a finite gauge-invariant boundary reading in bits and test whether a proposed invisible sector remains distinguishable after thinning. First calculate $H(p)-S(\tau)$ for the conditional boundary states. An area-divergent deficit kills this bound. Independent erasure is an observation channel, not an assertion that plaquettes are independent.
