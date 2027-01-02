---
name: Detecting memory by simultaneous operator returns
does: A full block of exact short-time correlation powers fixes the initial matrix Schur coefficients.
use_when: Single-probe autocorrelations lose transport between distinct sites or species.
kind: decay-and-gaps
field: Floquet dynamics
status: proved
checked: Codex checked coefficient orders by formal series and a delayed-return example. Resonance estimates not checked.
source: https://arxiv.org/pdf/2612.35643v1 pp. 2–3 (6)–(10), pp. 4–5 (16)–(18), supplement I
found: 2026-12-26
---

## Statement

PROVED with the standard matrix Schur recursion (CITED). Let $U$ be unitary and $W$ an isometry from a finite seed space. Set $C_j=W^*U^j W$, $C=C_1$. Assume $\|C\|<1$ and $C_j=C^j$ through $1\le j\le t$ for an integer $t\ge1$. Form
$$F(z)=I+2\sum_{j\ge1} C_jz^j,\qquad f_0=z^{-1}(F-I)(F+I)^{-1}.$$
The Schur coefficients $\alpha_j=f_j(0)$ satisfy $\alpha_0=C$ and $\alpha_j=0$ for $1\le j<t$. Here $f_{j+1}=z^{-1}(I-\alpha_j\alpha_j^*)^{-1/2}(f_j-\alpha_j)(I-\alpha_j^* f_j)^{-1}(I-\alpha_j^*\alpha_j)^{1/2}$, in one defect convention. In the paper the seeds include all translated single-site probes, so one step retains ballistic motion invisible to an autocorrelation.

## Why it works

CHECKED. $F=2(I-zC)^{-1}-I+O(z^{t+1})$ gives $f_0=C+O(z^t)$. The first step costs one power and each subsequent zero coefficient just divides by $z$. Only the **constant term** must vanish at each of these stages. The whole iterate need not vanish, despite the wording before (10).

## Limits

CHECKED. The cyclic shift of length $t+1$ with one coordinate seed has $C_j=0$ through $t$ and $C_{t+1}=1$. Its $f_0=z^t$ has a nonzero later return. ARGUED. Setting the remaining coefficients to zero is a model for dissipation. A finite block projection and its eigenvalues cannot alone certify the long-time decay rate. Singular defects require restriction or deflation.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, open via [odd-slab](odd-slab.md). For a positive Euclidean transfer, $C_2-C_1^2$ instead equals the Gram matrix of escape from the seed span. Before inferring any gap, append a hidden direct summand. The correlations cannot see it. The companion estimate charges a full short trace for precisely this reason.
