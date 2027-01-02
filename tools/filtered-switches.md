---
name: Degree control for filtered elimination with switches
does: Keeps low-order errors dependent on few Boolean choices after solving coupled linear equations.
use_when: A residual right inverse is affine in many switches but an unrestricted inverse could have full degree.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: CHECKED by the reader by expanding the correction and tracking supports before digit extraction.
source: https://github.com/elliotglazer/cubic-rational-solubility/blob/3dbb8cdfbc3a904d3e6630cfb79b9e2b65cc8150/output/pdf/cubic-solubility-working-2026-12-22.pdf §§7.2–7.4, (7.4) and Lemma 7.2 pp. 41–43
found: 2026-12-26
---

## Statement

PROVED (algebraic core). Use modules over a commutative ring with descending filtrations $F^0$ through $F^{n+1}=0$. For bits $a$, let $L=L_0+E$ be linear maps from $V$ to $W$ with a filtration-preserving affine-in-bits right inverse $H$ for $L_0$ (constant and linear coefficients preserve filtration). Suppose $E$ is a sum of terms of positive cost $\ell$, each raising filtration by $\ell$ or more and depending on at most $\ell$ bits. If $X_0$ and $HLX_0$ have squarefree degree at most $2j+c$ modulo $F^{j+1}V$ for $0\le j\le n$, $c\ge0$, then
\[
X=X_0-\sum_{r=0}^n(-HE)^rHLX_0
\]
has $LX=0$ and obeys the same bounds.

## Why it works

CHECKED. $L_0(1+HE)=L$, so applying $L$ to the correction returns $LX_0$. Each factor of cost $\ell$ followed by $H$ adds at most $\ell+1\le2\ell$ labels. Modulo $F^{j+1}$ a product of cost $s$ only sees its input through $j-s$. This proves the bound including equality only at unit costs for factors spending the full allowance. Count degree by additive mixed differences before converting to digits, since carries need not be linear.

## Limits

The hypotheses already require the initial residual correction to have low degree. In the draft independent local blocks make the leading inverse affine, and extra cancellations improve the bound for special lifts. I did not verify those arithmetic constructions or the proposed global theorem.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested. In a truncated block expansion mark independent seam changes with bits. First compute whether the zeroth-order solve couples two distant bits. If so the affine hypothesis fails. A finite-order count gives no uniform remainder.
