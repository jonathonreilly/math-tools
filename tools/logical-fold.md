---
name: Cutting a periodic band at an empty gap
does: Compute the eventual minimum weight of a charged periodic word by a finite search on the line.
use_when: A bounded-range linear rule commutes with folding and the charge is additive.
kind: local-to-global
field: Quantum error correction
status: proved
checked: CHECKED by Codex by bounding the support span and counting empty gaps.
source: https://arxiv.org/pdf/2612.40885v1 §§IV–V, Proposition 2 and Theorem 3, pp. 11–14, Appendix D p. 22
found: 2026-12-26
---

## Statement

PROVED. Let $\Gamma$ be symmetric with zero diagonal on $\mathbb Z$, over $\mathbb F_q$, periodic under simultaneous shift by $p\ge1$, and zero at separations greater than $R\ge1$. Fix nonzero $\mu\in\mathbb F_q^p$. For finitely supported rows $a$ set $w(a)=|\mathrm{supp}(a)\cup\mathrm{supp}(a\Gamma)|$, $\chi(a)=\sum_i a_i\mu_{i\bmod p}$. Minimize $w$ under $\chi\ne0$, obtaining $h$. For $n=pN>2R$ fold the columns of each row modulo $n$ by summation, retaining one period of $n$ rows. On this ring the same minimum equals $h$ once $n\ge4R^2+2R+1$. Search only inputs of span at most $4R^2$ (last index minus first), with first index modulo $p$.

If one also allows outputs $a\Gamma_n+c$ with arbitrary $a$ and $c$ a nonzero multiple of $\mu$ repeated $N$ times, their union weights cannot lower this minimum when $N|\mathrm{supp}(\mu)|>(2R+1)(h-1)$.

## Why it works

CHECKED. One charged site costs at most $2R+1$. A minimizer cannot split at distance $>2R$ since weights then add and some component is charged. Thus the input span is at most $2R(h-1)$ and padding by $R$ on both sides fits the claimed interval. Folding preserves the charge and weight there. A lighter ring word must have $2R$ consecutive input zeros, else $n\le2R|\mathrm{supp}(a)|<2Rh$. Cut with $R$ zeros on each side to lift it. Finally $c$ is supported inside the union of the output support and the $R$-neighborhood of the input, of size at most $(2R+1)w$ for union weight $w$.

## Limits

An uncharged minimum may be smaller. Periodic charge, a hard bandwidth and exact zero sites matter. I checked the support argument independently of the paper’s quantum-code dictionary.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, limited diagnostic. A winding polymer on a torus cannot leave an empty transverse strip of the required width. This gives only a support cost. Kill a weight estimate immediately if it also predicts weak U(1) suppression from range alone. No control of the entropy of such polymers follows.
