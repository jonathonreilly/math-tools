---
name: Integral transport of a principal Lie algebra projector
does: Excludes a symmetric-cube normalizer by comparing the Smith exponents of an integral Frobenius with its weight string.
use_when: A generic invariant tensor is known but its compatibility with the lattice is missing.
kind: rigidity
field: Integral representation theory
status: proved
checked: CHECKED by Codex by hand for valuation descent, weight line lifting and the Smith contradiction. Lean 4.37.1 checked only noDenominator and weightList in work/Checks.lean. No verification of the global isogeny inputs.
source: https://doi.org/10.5281/zenodo.25643917 §4 pp. 9–12, Theorem 4.1, Lemma 4.4 and §4.3
found: 2026-12-28
---

## Statement

**PROVED** in the local argument. Let $k$ be algebraically closed of characteristic $p>\max(7,2e+1)$ for an integer $e\ge1$, $R=k[[u]]$, $F=k((u))$, $\varphi$ the Frobenius sending $u$ to $u^p$. Let $B\in M_4(R)$ have Smith valuations $0,0,e,e$. There is no trace-orthogonal projector $P$ on $M_4(F)$ onto a Lie algebra geometrically conjugate to the image of $\mathfrak{sl}_2$ on binary cubics with $P D=D\varphi(P)$, $D=\mathrm{Ad}(B)$. The paper obtains this Frobenius setup from **CITED** semistable comparison theory.

## Why it works

**CHECKED.** Both $D$ and $D^{-1}$ have entries of valuation at least $-e$. The minimum entry valuation $b$ of $P$ satisfies $pb\ge b-2e$. Discreteness forces $b\ge0$. The image over $R$ is therefore a saturated Lie summand with perfect trace pairing. For $q(X)=\mathrm{tr}(X^2)/20$, the characteristic polynomials on the four-space and the summand are $(t^2-q)(t^2-9q)$ and $t(t^2-4q)$ by the generic model. Perfection and polarization give a unit $q$, rescaled to one by Hensel lifting. Denote the element by $H$.

Distinct weights give integral rank-one summands. Opposite generators $X,Y$ of weights $2,-2$ have unit pairing, hence can be scaled to $[X,Y]=H$. From a weight-three generator $v$ the vectors $Y^jv$, $0\le j\le3$, generate by $XY^jv=j(4-j)Y^{j-1}v$. In this integral basis the transformed $B$ normalizes the constant model. Diagonalizing the image of the standard Cartan and scaling its two root lines shows every automorphism is inner by a $\mathrm{GL}_2$ matrix. The centralizer is scalar by the weight lines and lowering operator. Hence $B$ in the new source and target bases is $c\,\mathrm{Sym}^3(g)$. The Smith list is a translate of $3a,2a+b',a+2b',3b'$ for the two exponents $a,b'$ of $g$. This arithmetic progression cannot be $0,0,e,e$.

## Limits

**CHECKED.** The integral basis step cannot be dropped. If $p-1\le2e$ the inequality alone allows a denominator. The global uniformity claim separately invokes a chain through weak Bombieri–Lang in §2.1, which is **CITED** here only.

## Tried on

- Serre uniformity in higher dimensions (2026-12-28). **ARGUED, open.** Try a multiplicity-free weight string of a proposed exceptional subgroup. First check whether the required Hodge exponents already occur on its cocharacters.
- Yang–Mills (2026-12-28). **ARGUED.** No discrete Frobenius valuation mechanism is evident.
