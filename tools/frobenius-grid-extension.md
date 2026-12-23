---
name: Extending arbitrary fibre data with a Frobenius product
does: Extends arbitrary values on one fibre of a matrix grid to uniformly low-degree functions on all rows and columns.
use_when: Line translations are unipotent, the target values may have arbitrarily high degree, and a finite field allows powers of Frobenius.
kind: construction
field: Algebraic approximation theory
status: proved
checked: Reader checked the two different telescoping products, the validity of translating a formal series and the order of truncation and evaluation by hand. No upstream Lean replay.
source: Grid and position https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000195-lueck-approximation-fails/tex/proof.tex#L3-L23 | Extension proposition and series lemma https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000195-lueck-approximation-fails/tex/proof.tex#L59-L116
found: 2026-12-22
---

## Statement

CITED and PROVED · Let \(h>2p\) be a power of the prime \(p\), \(q=h^2\), \(d=2h\), \(F=\mathbb F_q\). In \(2\times2\) matrices over \(F[z]/z^m\), \(m\ge2\), let \(E_1=z e_{12}, E_2=z e_{21}\) with \(e_{ij}\) matrix units. Set \(u_1(t)=I+t^h E_1,\ u_2(t)=I+t E_2\) and let \(G_m\) be the group they generate. Position \((a,b)\) is read from \(g\equiv I+a^h E_1+bE_2\pmod {z^2}\). Every \(F\)-valued function on position \((0,0)\) extends to \(f:G_m\to F\) with both \(t\mapsto f(g u_i(t))\) of degree at most \(d\) for every \(g\). The note attributes the proposition to an earlier note and gives the proof here.

## Why it works

PROVED · Regard the matrices as \(F\)-linear maps. Set
\[
 B=u_1(x-x^q)u_2(y-y^q),\quad B_k=B(x^{q^k},y^{q^k}),\quad W=\cdots B_2B_1B_0.
\]
Every monomial \(x^iy^j\) in \(W\) satisfies \(i\le h+dj,\ j\le1+di\). Moreover \(W(x+t,y)=u_1(t)W\) and \(W(x,y+t)=u_2(t)W\) for \(t\in F\).

CHECKED · Factor \(B=u_1(-x^q)C u_1(x)\) with \(C-I=(y-y^q)u_1(x)E_2u_1(-x)\). Consecutive factors telescope, leaving only one right factor \(u_1(x)\). Each \(C-I\) has \(x\)-degree at most \(2h\) and is divisible by \(y\). Thus the remaining product converges coefficientwise in \(F[x][[y]]\) and translating \(x\) conjugates every \(C_k\) by \(u_1(t)\). For the other bound factor \(B=u_2(-y^q)C' u_2(y)\), where \(C'-I=(x-x^q)^h u_2(y^q)E_1u_2(-y^q)\) has \(y\)-degree at most \(2q=dh\) and is divisible by \(x^h\).

PROVED · Interpolate the prescribed function by a polynomial \(\phi\) of degree \(D\) in matrix entries. Choose \(P=q^k>Dh\). For position \((a,b)\), take \(\phi(gW)\) modulo \((x^P,y^P)\) in the standard monomial basis, then evaluate at \((-a,-b)\). At position zero this returns \(\phi(g)\). On a row starting at \((0,b)\), truncate in \(y\) and evaluate \(y=-b\) first. The polynomial \(\psi(x)\) left has degree at most \(Dh+d(P-1)<(d+1)P\). At row parameter \(t\), reduce \(\psi(x+t)\) modulo \(x^P\) and substitute \(x=-t\). In \(s=x+t\) this means taking the remainder modulo \(s^P-t\) and extracting its constant term, exactly \(\sum_j [s^{jP}]\psi\,t^j\). This has degree at most \(d\). Exchange variables for columns using \(D\le Dh\).

## Limits

CHECKED · Substitution of a nonzero constant in an unrestricted formal series is invalid. Translating the finite truncation first would also lose terms. For \(\psi=s^P\) the correct output is \(t\), whereas premature truncation gives zero.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no direct use. The extraction relies on \((s-t)^P=s^P-t\) for all field elements. A finite spin truncation of SU(2) does not obey this identity.
- Chain dependence of normalized nullity (2026-12-22) · PROVED, the large-kernel half of the [two-chain example](trace-block-chains.md).
