---
name: Bounding a stable complement by the numerical reflector
does: Replaces unknown stabilizing summands by two prescribed ones using a nilpotent lifting error.
use_when: Maps are inverse modulo factorization through a simple subcategory and a quotient computes the relevant ranks.
kind: algebraic
field: Integral Chow motives
status: proved
checked: CHECKED by Codex via a finite inverse formula and an explicit complementary idempotent.
source: https://arxiv.org/pdf/2612.40983v1 §3, Lemma 3.4 and Theorem 3.13 with Lemmas 3.14–3.16, pp. 11, 14
found: 2026-12-26
---

## Statement

**PROVED** for integral Chow motives over a field. If $M,N$ become isomorphic modulo morphisms factoring through finite sums of Tate motives $\mathbb Z(i)$, then
$$M\oplus T(N)\simeq N\oplus T(M),\qquad T(X)=\bigoplus_i \mathbb Z(i)^{\oplus\operatorname{rk}CH^i_{\rm num}(X)}.$$
Here numerical classes are taken modulo the vanishing of all intersection pairings.

**CHECKED** abstract version. Let $\mathcal C$ be idempotent complete additive, $\mathcal T$ a full additive subcategory closed under summands up to isomorphism, with cancellation for direct sums. Suppose an additive quotient $Q$ is full and faithful **on** $\mathcal T$, is full on the mixed Hom groups to and from it, and every $QX$ admits a universal map to $Q\mathcal T$ represented by $QT(X)$, with $T$ additive and $T|_{\mathcal T}\simeq{\rm id}$. Then the same formula holds for an isomorphism in $\mathcal C/[\mathcal T]$, the quotient by maps factoring through $\mathcal T$.

## Why it works

Lift inverse maps $a:M\to N$, $b:N\to M$ modulo $[\mathcal T]$. In the numerical category factor $Q(1-ba)$ through the universal map to $QT(M)$ and lift the two factors to $u,v$. The error $d=1-ba-vu$ factors as $ji$ through some $S\in\mathcal T$ and $Qd=0$. Then $i\circ d\circ j$ vanishes by faithfulness on $S$, so $d^3=0$. The column $(a,u)^t$ has left inverse $(1+d+d^2)(b,v)$. The complement idempotent on $N\oplus T(M)$ vanishes modulo $[\mathcal T]$ because $ab=1$ there. Its image $P$ thus has identity factoring through $\mathcal T$ and belongs to it. Apply $T$ to $M\oplus P\simeq N\oplus T(M)$ and cancel $T(M)$ **inside** $\mathcal T$.

## Limits

**CITED** from §§3.1–3.2 for application here, numerical cycle groups are finite free and dual ranks agree. These facts give the universal map by choosing bases of maps to Tate objects. I did not reprove numerical finiteness. One cannot cancel an arbitrary Tate summand in the ambient category.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — No direct use. A quotient by vacuum or gauge directions would need genuine nilpotence of the lifted error. A small multiple of a rank-one projection fails that test.
