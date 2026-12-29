---
name: Transferring a cylinder estimate through low modes
does: Bound a periodic insertion by a few positive boundary matrix elements and a decaying spectral tail.
use_when: An event around a source has a cylinder estimate but is surrounded by other defects on a torus.
kind: comparison
field: Six-vertex model
status: proved
checked: Two-sided cutoff, truncation loss and order of limits by Codex
source: https://hexagonmath.org/2612.07483v1 §4, Far away and near a split edge, proof of the near-source lemma, Steps 2–4
found: 2026-12-26
---

## Statement

PROVED in the six-vertex setting. Here is the finite matrix step. Let $U$ be a real symmetric contraction, $Y$ entrywise nonnegative with $\|Y\|_{\rm HS}\le M$, $L=U^q Y U^q$ entrywise nonnegative, $q\ge aN$ for $a>0$. Let $\Pi$ project onto eigenvectors with $|\lambda|\ge e^{-D/N}$ for $D,N>0$. Suppose its rank is at most $r$ and it has an orthonormal basis $e_i$ with approximants $b_i$ satisfying
$$\|e_i-b_i\|_2\le\epsilon\le1,\qquad |b_i|\le C v_i$$
entrywise for nonnegative unit vectors $v_i$. Set $p=\max_{i,j}\langle v_i,Lv_j\rangle$, zero for empty range. Then for any exterior matrix $W$,
$$|\operatorname{Tr}WL|\le\|W\|_{\rm HS}\left[2M e^{-aD}+r(3M\epsilon+C^2p)\right].$$
Only pairs of blocks connected by $L$ matter when the $b_i,v_i$ respect the same blocks.

## Why it works

CHECKED. Remove the complement at the left and then the right. Each costs $M e^{-aD}$ in Hilbert–Schmidt norm. Replacing both vectors in one surviving entry costs $M\epsilon(2+\epsilon)$. Entrywise positivity now bounds the entry between the approximants by a cylinder value times $C^2$. Sum squares over at most $r^2$ entries before pairing with the exterior. If $L$ inserts a restricted event between positive ground states, the corresponding entry is the unrestricted amplitude times the event probability.

For sequences, keep $D$ fixed and then $\epsilon$ fixed while sending the normalized cylinder event to zero. One needs $r$ uniform at fixed $D$ and $C$ uniform at fixed $D,\epsilon$. Then send $\epsilon$ to zero and only then $D$ to infinity.

## Limits

The cylinder conclusion in the source depends on CITED control of the low spectra, sector ground states, reflected exterior and cylinder field limits. I did not verify those. Without uniform approximation, a rare event for $v$ can carry almost all of a low mode. For a fixed positive $v$, clipping $e$ componentwise to $[-Cv,Cv]$ gives the least possible squared error $\sum_x(|e(x)|-Cv(x))_+^2$.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open, worth testing on normalized slab insertions after a fixed time buffer. The fastest check is the clipping loss of low modes relative to the proposed positive state as the cutoff changes. Failure to make it uniformly small rules out these majorants. A uniform bound on $\operatorname{Tr}U^N$ for even $N$ gives $r\le e^D\operatorname{Tr}U^N$ and is itself substantive. Bounded rank alone allows several large eigenvalues.
