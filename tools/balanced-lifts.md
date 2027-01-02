---
name: Equalizing allowed lifts before character averaging
does: Removes a possible real-character bias while sieving for a prime at a prescribed location.
use_when: Congruence constraints leave slack on every fiber and an exceptional character can dwarf the main term.
kind: comparison
field: Analytic number theory
status: proved
checked: Codex checked fiber equalization, the signed error norm and both exceptional-character cases.
source: https://github.com/jrusakie/erdos-675/blob/5894d927f5795fdaa49517155d4dd8c79fbf459b/675-squarefree.pdf pp. 2–5, Theorem 4, §§2.3–2.6
found: 2026-12-26
---

## Statement

**PROVED** Fix integer \(k\ge2\), real \(K>0\). For all sufficiently large \(N\) let \(x=N^{1/k}\) and choose any residues \(s_p\bmod p^k\) for primes \(p\le x\). Put \(B_0=\{1\le a\le N:p^k\nmid s_p+a\ \forall p\le x\}\). If \(h\in B\subseteq B_0\), \(p\nmid s_p+h\) for every prime \(p\le x\), and \(|B_0\setminus B|\le Kx/\log x\), then some positive \(t\) with \(\log t=O_{k,K}(x)\) satisfies \(t\equiv s_p\bmod p^k\) for all \(p\le x\), with \(t+h\) prime and \(\{a\in[1,N]:t+a\text{ is }k\text{-free}\}=B\).

## Why it works

**PROVED** Give each deletion a fresh prime \(q\in(x,(K+3)x]\) avoiding \(h-a\), fixing a unit progression for \(t+h\) of modulus \(P\) combining these powers with the original ones. At each remaining \(x<p\le N\) enlarge the forbidden lifts of each unit mod \(p\) to exactly \(\lceil(1-2^{-k})N/p+2\rceil\) mod \(p^k\). In the relevant progression of positions every \(2^k\)-th one was already excluded by prime 2.

**CHECKED** A real character on this odd prime power factors through the first digit since the kernel has odd order. Equal fiber sizes therefore kill every nontrivial such component. On the independent unit product, write \(b_0\) for the fixed class indicator, \(Z\) for the medium failure count and \(W\) for the large failure count through a finite outer cutoff. For even \(r\), \(U=\sum_{j=0}^r(-1)^j\binom Zj\), \(L=U-\binom Z{r+1}\). Use \(f=b_0(L-UW)\) below \(g=b_01_{Z=0}\). If \(E(g-f)=o(Eg)\), then \(E|f|\le Eg+E(g-f)\) and every coefficient changes by \(o(Eg)\). An exceptional character supported on \(P\) is constant on the support of \(f\), so keep its small multiplicative factor on the entire mean. Otherwise its coefficient on \(g\) vanishes.

## Limits

The paper takes \(r\) of order \(x/\log x\) to control conductor and error simultaneously. The aggregate prime-character estimate is CITED from Gallagher via Motohashi. I did not verify it or the effective exceptional-zero bound. Equalization may fail when a fiber is full.

## Tried on

- Erdős 675(iii) (2026-12-26) — PROVED without a GRH assumption in the paper, using \(s_p=0,h=1,B=B_0\).
- Yang–Mills (2026-12-26) — ARGUED no direct use. Forcing equal fibers changes a Wilson weight, and characters beyond a single exceptional one can contribute.
