---
name: Frobenius truncation on a translation cover
does: Extend arbitrary fibre data with bounded orbit degrees and descend a dimension bound to the base.
use_when: Noncommuting directions are additive unipotents with tunable Frobenius parametrizations.
kind: construction
field: Finite fields and Tanner codes
status: proved
checked: Codex checked the translated truncation by polynomial division and the dimension loss by nilpotent blocks.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000203-tanner-codes-constant-rate/tanner-codes-constant-rate.pdf (§3, pp. 4–6, Theorem 3.2, Lemma 3.3 and Proposition 3.4)
found: 2026-12-22
---

## Statement

**PROVED.** Write \(q=\prod_{i=1}^s h_i\) a prime power with \(s\ge2,\ h_i>1\) integers. Put \(r_i=\prod_{j>i}h_j\). For square matrices of the same size over \(\mathbb F_q\) with \(N_i^2=0\), set \(u_i(t)=I+t^{r_i}N_i\). Let the generated group act on the right of a finite nonempty set \(\Omega\). Define
\[
 b_{ij}=\begin{cases}2r_i/r_j&j>i,\\2qr_i/r_j&j<i,\end{cases}
 \qquad o_i=\sum_{j\ne i}b_{ij}.
\]
For integers \(1\le l_i\le q\), functions \(f:\Omega\to\mathbb F_q\) of degree at most \(l_i+o_i-1\) in \(t\) along every \(\omega u_i(t)\) span a space of dimension at least \(|\Omega|\prod_i(l_i/q)\).

## Why it works

**PROVED.** Lift the motion to \((g,a)\mapsto(g u_i(t),a+te_i)\) on the group times \(\mathbb F_q^s\). Put \(B(x)=\prod_{i=1}^s u_i(x_i-x_i^q)\) in increasing order and \(W=\cdots B(x^{q^2})B(x^q)B(x)\). Recenter with \(u_i(x_i^q)B(x)u_i(-x_i)\). Its remaining factors conjugate the other directions and have exponents \(m_i\le\sum_{j\ne i}b_{ij}m_j\). Telescoping leaves a final \(u_i(x_i)\), adding \(r_i\) to this budget. Now translation is legitimate coefficientwise in the other variables and \(W(x+te_i)=u_i(t)W(x)\).

For polynomial data \(\phi(g)\) of degree \(D\) on matrix entries, truncate \(\phi(gW(x))\) below \(P\) in each variable for a power \(P\) of \(q\) exceeding \(Dr_1\), then evaluate at \(-a\). Arbitrary data are polynomial by finite interpolation.

**CHECKED.** Start a line at \(a_i=0\). After truncating and evaluating the other variables the polynomial \(\psi(y)\) has degree below \(P(o_i+1)\). Along the translated line reduction is modulo \((y-t)^P=y^P-t\), followed by evaluation at zero. Exactly \(\sum_k\psi_{kP}t^k\) remains. Sum over group fibres to pass to any orbit, then interpolate on a box with sides \(l_i\). For descent each commuting basis translation \(\sigma\) over the prime field has \((\sigma-1)^p=0\), so at least \(1/p\) of the dimension survives per generator. This costs at most \(q^s\) overall. I did not check the separate expansion and distance argument.

## Limits

The direction twists matter. For two equal factors the overhead is \(2\sqrt q\) on both sides. An overhead reaching \(q-1\) can leave that direction unconstrained. Arbitrary substitutions into the original infinite product are unjustified.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED.** No direct use. The descent depends on positive characteristic and the degree compression uses Frobenius. Real or complex Wilson transfer operators lack both.
