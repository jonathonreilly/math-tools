---
name: Testing exterior embeddings by prescribed derivations
does: Force surjectivity of evaluation at a Lefschetz element from an exterior algebra embedding.
use_when: A proposed algebra of harmonic representatives has few derivations.
kind: rigidity
field: Kähler geometry
status: proved
checked: CHECKED by Codex for the restriction argument and contraction sign
source: https://arxiv.org/pdf/2612.41349 · §2.1 Lemma 2.1 and Proposition 2.3, pp. 4–6
found: 2026-12-26
---

## Statement

**PROVED** for flag cohomology by an argument with these hypotheses. Let $A=\bigoplus_{j=0}^n A_j$ be a finite real commutative graded algebra with $A_0=A_n=\mathbb R$ (one dimensional), perfect multiplication pairings $A_j\times A_{n-j}\to A_n$, and $h\in A_1$ with $h^{n-2j}:A_j\to A_{n-j}$ bijective for $2j\le n$. Suppose $A$ embeds unitally into the exterior algebra of a finite real vector space, sending $A_j$ to degree $2j$. Then for each $d\ge1$, evaluation at $h$ maps degree $d-1$ ordinary derivations onto $A_d$.

## Why it works

**CHECKED.** View elements as forms. Restrict to a $2n$-plane on which $h^n\ne0$. The restriction stays injective since each nonzero homogeneous element multiplies to a top generator. On this plane $h$ is symplectic. Its lowering operator $\Lambda$ preserves $A$ by primitive decomposition, since the equation $h^{n-2j+1}b=0$ for a primitive $b$ is unchanged. For $a\in A_d$ use
$$D(b)=-[\Lambda(ab)-(\Lambda a)b-a\Lambda b]/(2d).$$
Each double interior product in $\Lambda$ leaves only the two cross contractions in brackets. Their dependence on $b$ is first order with the ordinary Leibniz rule on even forms. The commutator with multiplication by $h$ acts by $n-2d$ and $\Lambda h=n$, giving $D(h)=a$.

## Limits

Surjectivity is necessary. Testing it requires only the linear equations for a derivation on generators modulo relations. If derivations in degrees $0,\dots,q-1$ are Euler multiples then $A_d=hA_{d-1}$ for $1\le d\le q$. I did not check all flag types.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. An algebraic obstruction to harmonic products gives no rate for transfer decay.
- **ARGUED · Geometric formality of homogeneous spaces (2026-12-26).** Test the first primitive class in an even Lefschetz presentation against the evaluation image. A missing class precludes an embedding.
