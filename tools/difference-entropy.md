---
name: Entropy of a difference forced to vanish on a subspace
does: Find a coupling of two random maps that retains randomness in the map but makes its value at a random point cheap.
use_when: A random linear map has almost as much entropy as recording separately its values on a random basis.
kind: bound
field: Information theory
status: proved
checked: Codex derived the uniform-direction version with an explicit correction for sampling outside a subspace
source: Note 000080 [§§5.4 and 9.2, Lemmas 5.6 and 9.4(c), pp. 13–14, 22–23](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000080-shortened-codes-become-random/shortened-codes-become-random.pdf)
found: 2026-12-22
---

## Statement

**PROVED** in the paper with flatness and stability hypotheses. The following **CHECKED** specialization uses uniform probes and keeps the sampling cost explicit.

Let $Z:V\to W$ be a random linear map of finite-dimensional spaces over $\mathbb F_q$, $K=\dim V\ge2$. Let $v$ be independent uniform on $V\setminus\{0\}$. Use bits. Put $B=H(Zv\mid v)$ and $\delta=KB-H(Z)$. Fix a subspace $W_0\le W$ and write $r=H(Zv\mid v,Zv\bmod W_0)$. For $1\le t<K$ set $s=(q^t-1)/(q^K-1)$ and $c=t-(K-t)s/(1-s)$.

There is a fixed $t$-plane $S$ and a copy $Z'$ with the same law such that $A=Z-Z'$ vanishes on $S$, takes values in $W_0$ and satisfies
$$H(A)\ge(K-t)r-\delta,\qquad c\, H(Av\mid v)\le tr+2\delta.$$
The probe is independent of the pair. Here $c>0$ since $s<t/K$.

## Why it works

**CHECKED.** Averaging over a uniform ordered basis bounds any random map's entropy, also conditionally, by $K$ times its mean probe entropy. Thus $\delta\ge0$. For $Y=Z\bmod W_0$, $H(Y)\le K(B-r)$. Some first $t$ basis vectors span an $S$ with $H(Z_{|S}\mid Y)\le tr$ by the same averaging and conditioning. Draw $Z'$ independently given $(Y,Z_{|S})$. Then
$$H(A)\ge H(Z\mid Z')\ge(K-t)r-\delta,\quad H(Z,Z')\ge K(B+r)-tr-2\delta.$$

Conversely describe $(A,Z)$. For $b=H(Av\mid v)$ a random basis of $V/S$ lifted uniformly costs at most $(K-t)b/(1-s)$ bits to describe $A$, since each lift is uniform outside $S$ and probes in $S$ cost zero. Given $A$, each value of $Z$ costs on average at most $B+r-b$ bits. Indeed the two outputs share their residue, so joint entropy given the probe is at most $B+r$, and the difference is already known. Hence $H(Z,Z')\le K(B+r)-cb$. Compare bounds.

## Limits

A low output entropy does not imply large rank or small operator norm. Replacing $1-s$ by one without an error term would assume the complement probes have the original distribution. The paper uses additional work for nonuniform probes and for rank. No formal replay.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, no direct use.** The analogue would couple two boundary responses by agreeing on a small span and a common quotient. First test linearity of the fluctuating response on all probes and the entropy deficit $\delta$. Neither is supplied for nonlinear Wilson observables, and continuous output entropy would require a separate argument.
