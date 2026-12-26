---
name: Reading divisibility through a nilpotent polynomial factor
does: Recovers divisibility of a constant coefficient from a truncated product with a nonunit.
use_when: A transfer or Euler-class identity holds only modulo both an integer and a power of the variable.
kind: algebraic
field: Commutative algebra
status: proved
checked: Codex · Checked the annihilator power, degree threshold and the sharpness family.
source: https://hexagonmath.org/2612.07756v1 §7 Lemma 7.4, p. 58 and Proposition 7.5
found: 2026-12-26
---

## Statement

**PROVED.** For integers $b,e\ge1$, $s,h\ge0$, let $A_b=(1-(1-u)^b)/u$ in $\mathbb Z[u]$. Suppose $P\in\mathbb Z[u]$ and $A_b^sP\equiv0\bmod(e,u^{h+1})$. If for every prime $\ell\mid e$
\[
 h\ge v_\ell(e)s(\ell^{v_\ell(b)}-1),
\]
then $e\mid P(0)$.

## Why it works

**CHECKED.** Fix $\ell^v\parallel e$. Frobenius modulo $\ell$ puts the first unit coefficient of $A_b^s$ at $\nu=s(\ell^{v_\ell(b)}-1)$. Split $A_b^s=u^\nu U+R$ with $\ell\mid R$ coefficientwise, $U(0)$ a unit mod $\ell$. In the truncated ring modulo $\ell^v$, commute the factors repeatedly on $P$ to get $(u^\nu U)^vP=(-R)^vP=0$. Read degree $v\nu$. This proof applies to any polynomial multiplier with that first unit degree.

## Limits

No cancellation of $u$ is legal. For $b=\ell$, $s=1$, put $a=(-1)^{\ell+1}u^{\ell-1}$ and $R=A_\ell-a$. Then $P=\sum_{i=0}^{v-1}a^{v-1-i}(-R)^i$ has $P(0)=(-\ell)^{v-1}$ while the product vanishes modulo $(\ell^v,u^{v(\ell-1)})$. Losing one degree can matter.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** A truncated real pressure expansion has no integral congruence of the indicated type.
