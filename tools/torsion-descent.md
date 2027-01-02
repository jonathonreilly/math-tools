---
name: Decreasing torsion exponents in a nonflat tower
does: Bound the stage from which all relations of a fixed finite matrix are generated.
use_when: Polynomial transition maps are nonflat but cokernel torsion is supported at two distinguished elements.
kind: local-to-global
field: Commutative algebra
status: proved
checked: CHECKED by hand the coefficient recursion, localization tests and sharp module example.
source: https://arxiv.org/pdf/2612.36799v1 §3 pp. 6–8 Lemma 3.2 and Proposition 3.4
found: 2026-12-29
---

## Statement

PROVED. In a commutative ring $D$ take $x,z,u$, a module $M$ and $H_{x,u}(M)$ the elements killed by some positive powers of both $x$ and $u$. For indeterminates $U,V$ put $f=u^2+z^2V$, $g=xU-f$, $M'=M[U,V]/gM[U,V]$. If $H_{x,u}(M)=0$ then $g$ acts injectively before quotienting. For all integers $e\ge0$,
$$x^e H_{x,u}(M)=0\ \Longrightarrow\
x^{\max(e-1,0)}H_{x,U}(M')=0.$$

Start $B_0=k[x,z,u_0]$ over a field. Adjoin $u_{i+1},v_{i+1}$ successively subject to $xu_{i+1}=u_i^2+z^2v_{i+1}$. For a finite matrix over $B_m$ with any finite list of extra polynomial variables, take $M$ its cokernel and $u=u_m$. The relations over the union are generated at stage $m+e$ for any such annihilating exponent $e$.

## Why it works

CHECKED. Invert $x$ and use the leading $U$ coefficient. Invert $u$ and use lowest terms first in $U$ then $V$. Thus coefficients killed by $g$ are in the common torsion. If $U^bp=g(\sum_{j<b}q_jU^j+U^bh)$ with $b\ge1$, comparison gives $fq_0=0$, $fq_j=xq_{j-1}$ and $[p]=[xq_{b-1}]$. Hence $f^bq_{b-1}=0$. Inverting $u$ kills $q_{b-1}$. If a power of $x$ kills $[p]$, inverting $x$ and setting $U=f/x$ kills $q_{b-1}$ too. The explicit factor $x$ earns one step.

PROVED. Noetherianity at the starting stage gives finite $e$. Once torsion vanishes, lift a new relation $Fa=gb$. Cokernel injectivity gives $b=Fc$, so $a-gc$ is an old polynomial relation coefficient by coefficient. The tower embeds after inverting $x$ since the reverse tower is monic quadratic at each stage.

## Limits

CHECKED. For $D=k[x,z,u]$, $M=D/(z,u,x^e)$, $e\ge2$, the new module is $k[x,U,V]/(x^e,xU)$ and the class of $x$ needs the full $e-1$. No uniform stage for all matrices is asserted. The factoriality argument was not audited.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no direct use. Matrix-dependent termination has no cutoff-uniform norm control.
