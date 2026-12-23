---
name: Packing commutation constraints by coprime powers
does: Forces a list of conjugated commutators to vanish by one commutation relation on a nested word.
use_when: Repeated conjugation creates a chain of overlapping cyclic subgroups with coprime indices.
kind: algebraic
field: Combinatorial group theory
status: proved
checked: Reader verified both end extractions and the two Bézout steps. No audit of the word-problem encoding.
source: Long-word lemma https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000189-two-relators-undecidable/tex/relator.tex#L1-L45
found: 2026-12-22
---

## Statement

PROVED · In any group write \(x^s=s^{-1}xs,\ [x,y]=x^{-1}y^{-1}xy\). Suppose \((t^n)^\ell=t^{n+1}\) with integer \(n\ge1\). Put \(b=t,\ a=t^\ell\). Fix integers \(u,v\) and words \(W_0,g_i,h_i\) in \(a,b\), \(1\le i\le m\). Set
\[
X_i=[(a^u)^{g_i},(b^v)^{h_i}],\qquad
W_i=(g_iX_i g_i^{-1})^{\ell^{-i}} W_{i-1}
(h_iX_i h_i^{-1})^{\ell^i}.
\]
If \(W_m\) commutes with \(\ell\), then every \(X_i=1\) and \(W_m=W_0\).

## Why it works

CHECKED · Write \(t_k=t^{\ell^k}\). For \(i<k\), \(z_{ik}=t_i^{(n+1)^{k-i}}=t_k^{n^{k-i}}\) is a power of every intervening generator. The entire word commutes with \(z_{-m,m+1}\), hence with its shifts to both end exponents at \(t_0\) because it commutes with \(\ell\). Coprimality implies commutation with \(t\) and all its shifts.

The shorter common power \(z_{-m,m}\) commutes with the first two factors and the product, hence the last. Unshift to see that \(h_m X_m h_m^{-1}\) commutes with \(b^{n^{2m}}\), and also with the central \(b^{n+1}\) in \(\langle a,b\rangle\), hence with \(b\). Use \(z_{1-m,m+1}\) on the opposite end to obtain commutation of \(g_m X_m g_m^{-1}\) with \(a\). Thus the commutator commutes with both its inputs. Its \(n\)-th and \((n+1)\)-st powers are trivial by centrality of \(a^n=b^{n+1}\). Remove it and repeat.

## Limits

CHECKED · The inner words must be confined to the two indicated generators before shifting. A relation identifying powers of noncoprime exponents does not justify either Bézout step. The result detects exact commutation only.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no use seen. Approximate Wilson holonomy relations do not give a uniform error through powers growing exponentially with the number of layers.
