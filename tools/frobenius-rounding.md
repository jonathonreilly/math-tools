---
name: Exact contact at all residue points by rounding to a Frobenius degree
does: Pays one degree budget for a high contact order at every point of a prime field and identifies the least saturating scale in the Frobenius family.
use_when: An interpolation estimate pays independently at every residue even though all targets are fixed by the same endomorphism.
kind: multiscale
field: Arithmetic geometry
status: proved
checked: Codex checked the finite and infinite charts, the rounding range and a converse for degree equal to contact. Digit lifting and the spectral measure are cited.
source: https://math.uwaterloo.ca/~mrubinst/alpoge_41_statements/forty-one-theorems.pdf §5.1, equation (5.1), p. 8. The source attributes this computation to comments on the development.
found: 2026-12-22
---

## Statement

PROVED in the finite model. Let $p$ be prime, $t\ge1,w\ge0$, and take a polynomial graph $T\mapsto(1,T^q)$ on the projective line over $\mathbb F_p$, $q=p^j$ for integer $j\ge0$. At each finite $a\in\mathbb F_p$ credit the contact with the line $(1,a)$ capped at $t$, and at infinity the contact with $(0,1)$ capped at $w$. Subtract the degree of the graph map to the target line. The resulting score is
$$p\min(t,q)+\min(w,q)-q\le pt.$$
Equality holds exactly for $t\le q\le w$. Thus the least $w$ giving equality in this family is $q(t)=p^{\lceil\log_p t\rceil}$, with $q(pt)=p q(t)$.

## Why it works

CHECKED. The finite chart uses $T^q-a=(T-a)^q$. In the coordinate $S=1/T$ the graph becomes $(S^q,1)$, giving the same order at infinity. Both losses $p(t-q)_+$ and $(q-w)_+$ must vanish. The multiplicative interval $(\ell,p\ell]$ has mass $\log p$ for $dt/t$, independent of the starting point.

CHECKED converse for polynomial graphs of degree at most the required integer contact $r\ge1$. Contact $r$ at zero forces $f=cT^r$. At one it forces $c=1$. Write $r=p^e m$ with $p\nmid m$. The order of $T^r-1$ at one is $p^e$ since $T^m-1$ has a simple root there. Therefore $r=p^e$.

## Limits

The converse assumes the degree cap. Other degrees, rational maps and arbitrary weighted filtrations need a separate optimization. Over an extension field the targets must still be fixed by the chosen Frobenius. CITED the full construction embeds digit filtrations with a norm requirement. The finite calculation alone gives no height inequality over number fields.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use identified. The continuous group and characteristic-zero action lack the simultaneous Frobenius contact.
- Arithmetic differential inequalities (2026-12-22) — ARGUED look for many local interpolation tasks over a single residue field before paying independent degrees. Varying residue targets can spoil the saving.
