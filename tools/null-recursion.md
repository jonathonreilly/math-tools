---
name: Two-variable characteristic recursion with automatic Gauss constraint
does: Determine the formal source-free Yang–Mills field from two characteristic profiles and corner data.
use_when: A one-variable expansion loses independent boundary data and a leftover constraint appears overdetermined.
kind: construction
field: Classical Yang–Mills theory
status: proved
checked: CHECKED the two indicial factors, first mixed degree and constraint propagation by hand.
source: https://arxiv.org/pdf/2612.37214v1 §V A–B, Eqs. (25)–(33), pp. 24–27
found: 2026-12-28
---

## Statement

PROVED as formal series. In flat $3+1$ spacetime let $u=\xi^-$, $v=\xi^+$ with metric $2\,du\,dv-dx_\perp^2$. Use $A^\pm=\pm\xi^\pm A$, $B_i=A^i$ for transverse $i=1,2$, $\nabla_i X=\partial^i X-ig[B_i,X]$ and $F^{ji}=\partial^j B_i-\partial^i B_j-ig[B_j,B_i]$. Supply smooth transverse matrix coefficients $A_{00},B_{i,00}$ and formal traces $B_i(u,0),B_i(0,v)$ agreeing at the corner. There are no interior currents. Set $Y=v\partial_v-u\partial_u$, $[X]_{pq}=[u^pv^q]X$, zero for negative indices. Add repeated transverse indices. At each total degree $n=p+q>0$ first take the axis data, then for $p,q>0$ compute
$$2pq[B_i]_{pq}=[\nabla_j F^{ji}+\nabla_i YA+2ig[A,YB_i]]_{p-1,q-1}+2ig[[A,\nabla_i A]]_{p-2,q-2}.$$
Here the last outer brackets mean coefficient extraction. Next, including on both axes, compute
$$n(n+2)[A]_{pq}=2[\nabla_j\nabla_j A]_{p-1,q-1}+[\nabla_j YB_j]_{pq}.$$
These uniquely determine a regular formal solution in this gauge.

## Why it works

CHECKED. Write $E=u\partial_u+v\partial_v$. The transverse factor $E^2-Y^2$ is $4pq$, while $E(E+2)$ gives $n(n+2)$. Thus $2[B_i]_{11}=[\nabla_jF^{ji}]_{00}$ and constant traces force diagonal powers only. For the residual $R^\nu=[D_\mu,F^{\mu\nu}]$, transverse equations give $R^i=0$ and rapidity gives $uR^+=vR^-$. Coprimality forces $R^+=vS,R^-=uS$. Antisymmetry gives $[D_\nu,R^\nu]=0$ and gauge cancellation leaves $(E+2)S=0$, hence $S=0$.

## Limits

No radius of convergence follows. Singular series can invalidate divisibility. Regional matching and the strong-field rapidity examples were not independently verified.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use for the Euclidean quantum gap. Removing commutators preserves the indicial factors and constraint propagation even for an abelian field.
