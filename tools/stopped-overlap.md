---
name: Stopped overlap bound for a restricted partition function
does: Converts an overlap exponential moment into a maximal logarithmic concentration bound even at a slowly diverging deviation speed.
use_when: The restriction can be exponentially rare and a union bound over disorder steps would be too costly.
kind: concentration
field: Disordered statistical mechanics
status: proved
checked: Codex checked the stopping normalization, moment order and compensator. The pure-state exponential estimate is an input.
source: https://doi.org/10.5281/zenodo.25646293 §4, pp. 4–5, Lemma 4.1 and §2, Lemma 2.1
found: 2026-12-27
---

## Statement

**PROVED** Let \(\mu\) be a spin law on \(N\) binary \(\pm1\) sites. Sample \(m\) independent pairs of independent uniform sites, allowing repeats. Fix \(0<u<1\). Write \(S=N^{-1}\sum\sigma_i\), \(Q=N^{-1}\sum\sigma_i\sigma'_i\) for two independent copies, \(R=1+uS^2\), and \(W_k=\prod_{j\le k}(1+u\sigma_{i_j}\sigma_{l_j})\). Along a sequence let \(K\to\infty,\ b\downarrow0,\ mb\le2K\). Suppose \(\mu e^{9KS^2/b}+\mu^{\otimes2}e^{9K|Q|/b}\le e^{CK}\). For a deterministic event \(A\) let \(M_k=\mu(\mathbf1_AW_k R^{m-k})\). For fixed \(D,\epsilon>0\), if \(M_0\ge e^{-DK}\), then eventually
\[
\Pr\{\max_{k\le m}|\log(M_k/M_0)|>\epsilon K\}\le C' e^{-cK\log(1/b)}
\]
with constants independent of the event.

## Why it works

**CHECKED** Stop on crossing below \(e^{-(D+1)K}\). Before step \(k\), normalize \(\mathbf1_A W_{k-1}R^{m-k}\mu\) to \(\nu\). The increment ratio is \((1+v)/(1+\mathbb E_{k-1}v)\) with \(v=u\nu(\sigma_{i_k}\sigma_{l_k})\), whose conditional second moment is \(u^2\nu^{\otimes2}Q^2\). The normalizer is at least \(e^{-(D+1)K}/(1+u)\) until the stopping step inclusive. Averaging a past edge in two copies gives \(1+uS^2+u(S')^2+u^2 Q^2\). Use \(Q^2\le|Q|\) and Hölder to bound the expected stopped posterior exponential of \(K|Q|/b\) by \(e^{O(K)}\).

At moment order \(n=\lceil K\rceil\), \(x^{2n}\le(2n)!e^x\) gives the stopped posterior second moment \(L^n\)-norm \(O(b^2)\). Their sum exceeds \(K\sqrt b\) with probability at most \((C'\sqrt b)^n\). The absolute log drift and conditional variance are bounded by constants times these moments. For bounded centered increments of size at most \(C_1\), the exponential remainder costs \(O(t^2 e^{C_1t}K\sqrt b)\) on the good event. Take \(t=c_1\log(1/b)\), \(c_1C_1<1/4\), and apply the exponential maximal inequality in both directions. A stop already costs a downward deviation of \(K\).

## Limits

**CHECKED** Distinct pairs sampled without replacement change the identity. The constants deteriorate near \(u=1\). Almost sure use across sizes needs summability. I did not rebuild the underlying scaling law or the profile large deviations.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no direct use seen. The disorder variables here are independent of the original spin law. A reveal of ordinary Wilson plaquettes has neither that independence nor the displayed overlap identity.
