---
name: From one positive algebraic radius to a whole interval
does: Spread a lower bound for a radial coefficient using rotations in rational general position and bounded residues.
use_when: Only a difference inequality is available and the radial function has no regularity.
kind: rigidity
field: Ergodic theory
status: proved
checked: Codex checked the finite-basis construction, integer denominator and residue costs.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-Euclidean-plane-is-not-five-colorable-September-23-2026/paper.pdf §3, radial identities, general-position rotations and bounded residues
found: 2026-12-26
---

## Statement

PROVED extraction step. Let $F$ be the real algebraic numbers, $K$ the algebraic complex units of modulus one, and $m:F_{\ge0}\to[0,1]$ with $m(0)=1$ and $m(|a-b|)\ge m(a)m(b)$. Suppose $r>0$ in $F$ has $m(r)>0$ and along **every** Følner sequence in the discrete group $K$ the averages of $m(2r|\Re u|)$ tend to $m(r)^2$. Then for some $\delta,c>0$, $m(s)\ge c$ for every algebraic $0<s<\delta$.

## Why it works

PROVED. Put $w=-\log m$ and take $e^{-H}<m(r)^2$. Finitely many rotations $q_1,\ldots,q_J$ ensure that for each $v$ some $q_jv$ gives cost at most $H$ at the displayed radius. Otherwise translate each Følner set to avoid all good elements. Take a real number field $N_0$ containing the coordinates of these rotations, $N=N_0(i)$ and $d=[N:\mathbb Q]$. Choose more than $J(d-1)$ units in $N$ with any $d$ a rational basis. Indeed $(1+it)/(1-it)$ for $t\in N_0$ avoids any finite union of proper rational subspaces. A linear functional vanishing identically on the parametrization would kill $1,ia,a^2$ by expanding at $t=ha$ in rational $h$. Squares span $N_0$. In rational coordinates avoid the finite product of nonzero numerator polynomials.

Pigeonhole gives for each $v\in K$ a good basis of multipliers $k=q_js$. Finitely many bases give common $D\ge1,M$ with $D=\sum a_k k$, $a_k$ integers and $\sum |a_k|\le M$. Compactness gives $\max_k|\Re(kv)|\ge c_0>0$ uniformly, since each basis spans both $1,i$.

## Limits

CHECKED. The lengths $p_k=2r|\Re(kv)|$ cost at most $H$. Put $p=\max p_k$. Work modulo $p$ in $[0,p)$. A negative input costs at most $2H$ via $p-p_k$. For $a+b<p$ write $a+b=p-((p-a)-b)$, and for $a+b>p$ use $a-(p-b)$. Each signed addition therefore costs at most $4H$ extra. For $0<s<2rc_0$ algebraic take $\Re v=s/(2rD)$. Then $s<p$ is an integer combination of the $p_k$ with length at most $M$, so $c=e^{-4MH}$ works. One fixed averaging sequence alone does not license the translate argument.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen for Wilson pressure. The requisite rotation identities for spectral coefficients are absent on a cubic lattice. Even positivity on a low-frequency interval would need a separate interpretation in terms of a mass threshold.
