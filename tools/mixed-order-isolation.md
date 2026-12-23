---
name: Isolating binary defects by unequal cyclic orders
does: Force a large defect for every splitting of a prescribed alternating form.
use_when: A common rotation masks the desired binary constraints on several blocks.
kind: algebraic
field: Nonlocal games
status: proved
checked: Codex checked the rotation cancellation, surviving exponents and rank losses by hand
source: https://hexagonmath.org/2612.05697v1 §2, Proposition 3 and (4)–(6), pp. 3–5
found: 2026-12-22
---

## Statement

PROVED. For every positive even \(d\) put \(e_i=4+2i,\ 0\le i\le3,\ R=\bigoplus_i(\mathbb Z/2^{e_i})^d,\ A=R\oplus R\). There is a perfect alternating pairing \(\omega:A^2\to\mathbb R/\mathbb Z\) and a self-adjoint automorphism \(T\) with \(T-I\) invertible and \(\omega(x,Tx)=0\) such that every biadditive \(B\) with \(B-B^t=\omega\) has
\[
 \log_2|\{D(x,\cdot):x\in A\}|>d/96,\qquad D(x,y)=B(x,Ty)-B(Tx,y).
\]

## Why it works

Use the standard integral symplectic matrix \(J\) with upper right identity. Put \(M_{ii}=0,\ M_{0j}=I\) for \(j>0\), lift the three binary matrices of [the rank test](three-commutator-tests.md) to blocks \(12,13,23\), and use \(M_{ji}=-JM_{ij}^tJ\) for reverses. Set \(U_{ij}=2^{3+i-j}M_{ij}\), \(T(x,y)=(-y,x-y)+(Ux,Uy)\). The two terms commute, the first has order three and the second fourth power zero. Take \(\omega=w\oplus(-w)\), \(w(x,y)=\sum_i2^{-e_i}x_i^tJy_i\). The symmetric weights \(2^{-1-i-j}\) give the adjoint relation.

CHECKED. For a form \(B\) define \(B^\natural((u,v),(x,y))=B(u,y)+B(v,x)+B(v,y)\). Pair generators in the two copies of \(R\) as \(p_{ia}=((r_{ia},0),(0,r_{ia}))\). The rotation sends each such pair to \((v,-u-v)\), self-adjoint under this operation, so it cancels in \(D^\natural\). Define binary \(C_i\) by interpreting \(2^{e_i-1}B^\natural(p_{ia},p_{ib})\) in the two-torsion subgroup. In \(2^{i+j}D^\natural(p_{ia},p_{jb})\) an intermediate layer \(k\) has exponent \(3+i+k\) in the first term, exceeding or equaling its annihilating exponent except at \(k=i\), by the difference \(|i-k|-1\). The second term retains \(j\). Thus \(C_iM_{ij}-M_{ji}^t C_j\) modulo two has rank at most twice the log image size \(l\) of \(D\), since two rows determine a contracted row.

Identity edges allow replacing both end matrices by \(C_0\) at total rank cost \(4l\). For \(S=J\bmod2,\ Y=SC_0\), the skew part of \(S(Y-aI)\) is \(S\), so every scalar distance is at least \(d/2\). All three commutator ranks are at most \(6l\), proving the claim.

## Limits

Both copies and unequal orders matter. This bounds the quadratic obstruction. The later replacement of arbitrary local tests by phases and its external estimates were not independently checked.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use. The exact filtration by powers of two does not model a continuous Wilson link.
