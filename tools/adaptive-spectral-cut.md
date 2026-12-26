---
name: Spectral rank cut before adaptive compression
does: Transfer a lower bound on a partially damped resolvent to a clipped average of the true resolvent.
use_when: The successful subset can depend on the disorder and a small true spectral window has a rank estimate under the original law.
kind: comparison
field: Random Schrödinger operators
status: proved
checked: Reconstructed the rank cut before compression, the column comparison and clipping constants (Codex, by hand)
source: OpenAI 261 [§9, spectral readout, true finite-volume resolvent bound](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Absolutely-Continuous-Spectrum-for-Weak-Disorder-Anderson-Models-in-Dimensions-at-Least-Three-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED finite part. Let $H=H^*$ have size $N$, $E\in\mathbb R$, $\eta>0$, and assume $H-E$ and its block on $A^c$ invertible. Suppose a nonempty coordinate subset $A$ carries $r_i$ with $|r_i|\le B,\ 0<p_-\le\Im r_i\le p_+$, and

$$
 \Im (H-E-\eta\operatorname{diag}_A r)^{-1}_{ii}\ge q_*>0
 \quad(i\in A).
$$

Set $c=q_*/[p_+(1+(B+1)/p_-)^2]$, $q_i=\Im(H-E-i\eta I)^{-1}_{ii}$. For $0<\epsilon\le1$, let $r_Q$ count eigenvalues including multiplicities within $\epsilon\eta$ of $E$. Then

$$
 N^{-1}\sum_i\min(2(1+\epsilon^{-2})q_i,c)
 \ge c|A|/N-8r_Q/(\eta N).
$$

If a certificate with $|A|\ge N/2$ exists with probability at least $1/2$, and the true rank has $E_{\rm prob} r_Q\le \epsilon\eta N/\lambda$, choosing $0<\epsilon\le \min(1,c\lambda/64)$ yields mean at least $c/8$. No independence of $A$ is required.

## Why it works

CHECKED. Let $T=(H-E)^{-1}$, $P=P_A$ and $f(x)=x/(1-i\eta x)$. Schur reduction gives $G_A=f(PTP)$ on $A$ for scalar damping there. The resolvent identity and the certified inverse norm $\le1/(\eta p_-)$ bound its certified column norm by $(1+(B+1)/p_-)\|G_A e_i\|$. The imaginary part identity then forces $\eta\|G_Ae_i\|^2\ge c$.

Cut $T$ by the true spectral projection $I-Q$ **before** compressing, giving $G_c=f(PT(I-Q)P)$. The resolvent difference formula shows $G_A-G_c$ has rank at most $r_Q$, with norm at most $2/\eta$. Outside the window $\eta/(x-E)^2\le(1+\epsilon^{-2})\eta/((x-E)^2+\eta^2)$, so $\eta\|G_c e_i\|^2\le(1+\epsilon^{-2})q_i$. Square the triangle inequality and sum the clipped lower bounds. Use the rank penalty under the original law, including failures.

## Limits

ARGUED. The paper obtains the rank input by single-site spectral averaging for independent uniform potentials. This controls a bounded observable at one energy. Purity of spectral type needs additional infinite-volume and own-site arguments. It differs from a sum rule integrated over an energy-independent bad set. I did not verify the construction of successful certificates.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, diagnostic only. A narrow-window **upper** count near the physical vacuum would already be substantive. The test here gives a lower bound on spectral response, with an error inversely proportional to resolution. Kill a proposed gap proof if it needs the missing count as an input or reverses that inequality.
- Anderson transition in three dimensions (2026-12-22). ARGUED, open for other disorder laws. Check whether a true-law Wegner bound of order window width holds before trying an adaptive damping construction. A discrete site law need not provide it.
