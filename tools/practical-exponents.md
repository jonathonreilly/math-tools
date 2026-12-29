---
name: Matching two expandable exponents by varying an inverse modulo a square
does: Solves a prescribed difference equation while keeping each new prime small relative to the prefix that must accept it.
use_when: Two multiplicatively extensible sets need adjacent representatives and a generic congruence solution has factors too large.
kind: construction
field: Elementary number theory
status: proved
checked: Codex checked the lift, the interval endpoints and the sparse exclusion argument by hand.
source: https://hexagonmath.org/pdf/2612.07567v1 §4, Lemma 4 and §5, pp. 5–7
found: 2026-12-28
---

## Statement

PROVED. Set \(A_0=4641\) and \(B_0=55\prod_{19\le p\le83,\ p\ {\rm prime}}p\). For every sufficiently large integer \(j\) take \(B=B_0\,97^{2j-1}\). There are \(A=A_0\,89^i,\ i\ge1\), and odd positive \(m,q,r\) with
\[
 2Amq-Br=1,\quad (mq,A)=(r,B)=1,\quad
 p\mid m\ \text{prime}\Rightarrow p\le A/10,\quad
 q\le Am/10,\quad r\le B/10.
\]
With [cyclotomic blocks](cyclotomic-prefix.md) this gives \(a=Amq,\ b=Br=2a-1\). The integers \(2\cdot9^a,2(9^a\pm1),6(3^b\pm1)\) are practical. The last two are the center shifted by \(\pm6\).

## Why it works

PROVED. Put \(R=97B_0,\ L=B_0\,97^j,\ H=178A_0,\ V=4000HR\). Then \(L^2=BR\). Choose the largest \(i\) with \(A\le B/(HVL)\), giving \(A>B/(89HVL)\). Vary
\[
 m=1+H(u+Lv),\quad 0\le u<L,\quad V\le v<2V,\qquad q=1+Hz.
\]
Thus \(B/89<Am\le2B\). Require \(mq=C\bmod L^2\), where \(C=(1+B)(2A)^{-1}\bmod L^2\). The extra factor \(R\) forces \(r\equiv1\bmod R\).

CHECKED by hand. For \(m_0=1+Hu\) a unit modulo \(L\), solve for the least nonnegative \(z_v\) modulo \(L^2\). Multiplying \(m_0+HLv\) by \(m_0^{-1}-HLv m_0^{-2}\) leaves 1 modulo \(L^2\). Consequently \(z_v=z_0+Lsv\bmod L^2\), with \(s=-Cm_0^{-2}\bmod L\).

Choose integers \(s\in[L/V,2L/V]\) congruent to \(-C\bmod R\). For each, \(T=-C/s\bmod L\) equals 1 modulo \(R\). Raising to 97 gains one power of 97 in this congruence, so \(T^{D}=1\bmod L\) for \(D=L/R\). Take \(m_0=T^{(D+1)/2}\bmod L\) and recover \(u\) since \((H,L)=1\). Distinct steps give distinct \(u\).

Starting at \(v=V\), either \(z_V/L^2<2/V\) or the next \(V-1\) increments of size \(s/L\) cross 1. The first overshoot is in \([0,2/V)\), including exact hits. This yields at least \(L/(2VR)\) distinct candidates for large \(j\). If a prime \(p>A/10\) divides one, \(m/p<1780H^2V^2R\), a **fixed** bound. All integers up to \(2HVL\) of this form number \(o(L)\) by \(\pi(X)=o(X)\). Discard them without any equidistribution assumption.

Finally \(q<1+B/2000\le B/1000<Am/10\) for large \(j\), and \(0<r<4q\). The factors of \(A\) divide \(H\), those of \(B\) divide \(R\), and oddness follows from the equation and the parametrization.

## Limits

PROVED in the paper for these fixed bases. The savings rely on a positive density with constants fixed as \(L\) grows. A growing cofactor bound could exhaust the candidates. CHECKED the scale comparison uses \(B=L^2/R\), so \(m\) and \(A\) are both of order \(L\) even though their constants differ greatly. I did not compute a usable first \(j\), check disjointness from earlier families or formalize this asymptotic argument.

## Tried on

- **Yang–Mills, 2026-12-28. ARGUED · no use identified.** A positive-density arithmetic choice cannot guarantee an intersection with unspecified good meshes. Even two infinite sets may be disjoint, and this does not bound either pressure.
- **Practical quintuples. PROVED** for the stated offsets. The reusable test for other offsets is whether the fixed prime support allows a positive proportion of realizable steps with the required small overshoot. No further open conjecture is claimed here.
