---
name: A conductor variable detects contracted ideals by syzygies
does: Characterize coherence of a polynomial pullback by finite generation after contraction from a fraction field.
use_when: A relation module reduces into a larger Noetherian ring and the common ideal is not finitely generated.
kind: algebraic
field: Commutative algebra
status: proved
checked: CHECKED by hand the kernel reduction and the extra-coordinate surjection.
source: https://arxiv.org/pdf/2612.36799v1 §2 pp. 3–5 Lemmas 2.1–2.2 and Theorem 2.3
found: 2026-12-29
---

## Statement

PROVED. For a domain $D$ with fraction field $K$ put $V=K[w]_{(w)}$, $R=D+wV$. Write $A[n]$ for a polynomial ring in $n\ge0$ variables. Set $B=D[n],C=K[n],E=V[n],W=wE,S=R[n]$. Then $S$ is coherent (all finite matrices have finitely generated kernels) iff $B$ is coherent and every prime of $C$ contracts to a finitely generated ideal of $B$. One may equivalently test all ideals of $C$.

## Why it works

CHECKED. For a matrix over $S$ with $r$ columns and kernels $H,L$ over $S,E$ respectively, write $\pi$ for reduction modulo $w$. Then $H/WH=\pi(L)\cap B^r$. Indeed a lift with residue in $B^r$ lies in $H$. The kernel is $wL$ by cancellation. For finite generators $\ell_i$ of $L$ clear their residual denominators by one $d\in D\setminus0$. Now $we\ell_i=(we/d)(d\ell_i)$ with $d\ell_i\in H$ and $we/d\in W$. This proves the equality and shows generators of the reduction lift to generators after adding the $d\ell_i$.

PROVED. Apply a CITED prime filtration of $C^r/\pi(L)$. In each prime quotient a finitely generated $B$-submodule embeds after clearing denominators in the finitely presented contracted quotient. For an extension, present the image of the submodule in the last factor to see its intersection with the preceding term is finitely generated. Induct to get finite presentation of the image of $B^r$, hence finite generation of its kernel.

Conversely matrices over $B$ lift their relations unchanged. For $I=(f_i)C$ with $f_i\in B$, map a relation on $(f_i,w)$ to the residue of its last entry. Subtract the reduced relation and divide by $w$ to get membership in $I\cap B$. Every $h=\sum d_i f_i\in B$, $d_i\in C$, lifts by $(-wd_i,h)$.

## Limits

CHECKED. The image of a kernel need not equal the kernel of the reduced matrix. For the one-entry matrix $[w]$ they are zero and the whole residue ring. I did not reprove the general prime-filtration theorem.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no direct use.
