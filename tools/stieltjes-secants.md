---
name: Uniform secants for finite Stieltjes samples
does: Controls moment and offset differences by finitely many resolvent samples without separating the poles.
use_when: Two atomic spectra have known common mass and different unknown additive offsets.
kind: rigidity
field: Numerical analysis and inverse problems
status: proved
checked: Codex checked the divided difference and polynomial separation argument by hand. No proof replay.
source: https://hexagonmath.org/2612.08373v1 §2 Lemma 1 and §3
found: 2026-12-26
---

## Statement

**PROVED.** Let positive atomic measures $\mu,\nu$ on $[a,B]$, $0<a<B$, have equal known mass $W>0$ and a combined list of at most $r$ nodes counting a common node twice. Each has a constant offset in a fixed compact interval. Write $G(t)=b-b'+\int (t+x)^{-1}d(\mu-\nu)(x)$. At $r$ fixed distinct positive tags $t_j$,
$$
 |b-b'|+\sum_{k=1}^{r-1}\left|\int x^k\,d(\mu-\nu)\right|\le C\max_j |G(t_j)| .
$$
The constant may depend on the fixed interval, $r$, tags and mass.

## Why it works

**CHECKED.** Multiply by the product $D$ of all node factors $t+x$, padded by repeats to degree $r$. Equal masses give $DG=(b-b')D+N$ with $\deg N\le r-2$. The order $r-1$ divided difference sends $D$ to $\sum t_j+\sum x$ and kills $N$. Interpolate $N$ and compare Laurent coefficients at infinity.

## Limits

**CHECKED.** The constant can deteriorate as tags approach one another. The proof uses a uniform bound on the number of lines. It need not recover their positions stably. For $K$ separated lines versus at most $K-1$, squaring the monic polynomial on the rival support yields separation of order at least $w_*(\Delta/2)^{2K-2}$ up to a fixed factor if each true weight exceeds $w_*$.

## Tried on

- Yang–Mills mass gap (2026-12-26). **ARGUED · failed for a general lower edge.** Moving arbitrarily small weight to energy near zero costs at most that weight divided by the smallest tag. Useful on a separately justified finite-line class only.
