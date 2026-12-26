---
name: Forcing a free aligned bit by frustrated shells
does: Force equality of two interior spins while preserving both possible signs under every exterior.
use_when: A ferromagnetic patch pins relative signs but an arbitrary boundary can also pin the common sign.
kind: construction
field: Ground-state spin systems
status: proved
checked: Replacement and doubling inequalities by hand (Codex)
source: https://hexagonmath.org/2612.08048v1 §3, Proposition 6 and Lemmas 7–9, pp. 6–9
found: 2026-12-26
---

## Statement

PROVED for constructed boxes. CHECKED sufficient pattern. Use a finite Ising graph, energy $-\sum J_{uv}s_us_v$, and nested vertex sets $C_0\subset\cdots\subset C_K$, $K\ge2$. All internal bonds of $C_K$ have common modulus $a>0$. At each $j<K$ cover all edges leaving $C_j$ by squares in $C_{j+1}$ each with one inner, two crossing and one outer edge. Squares are edge-disjoint across and within levels. Give exactly one crossing per square negative sign, all remaining internal bonds positive. For each outer edge give a positive path joining its ends within $C_{j+1}$ using no internal edge of $C_j$, disjoint in edges from all squares and other paths. Suppose the last level has fewer than $2^{K-2}$ squares. Fix any exterior. Every minimizer aligns the endpoints of each internal $C_0$ edge outside the squares, and replacing $C_0$ by either constant preserves minimality.

## Why it works

CHECKED. Let $E_j$ count broken internal bonds less the number of earlier squares, $w_j,t_j$ count broken inner and outer edges of level $j$, $w_K=0$. Put $F_j=E_j-w_j$. Frustration pays one per square and each broken outer edge costs another on its detour. Thus $F_0\ge0$, $F_{j+1}\ge F_j+t_j$. Filling $C_j$ uniformly saves $E_j$ internal breaks. The better sign has at most one crossing break per square on average, versus at least $N_j-w_j-t_j$ in total before filling, where $N_j$ counts squares. Minimality forces $F_j\le t_j$. Hence $2^{K-2}F_1\le t_{K-1}<2^{K-2}$. Integrality forces $F_1=F_0=t_0=0$. At level zero the crossing cost is then the same for both signs and neither raises the energy.

## Limits

Requires the exact signed pattern. I did not recheck its placement in every corner of a finite box. Continuous disorder generally destroys equal energies.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. Integrality and exact equal magnitudes drive the result. Test a continuous perturbation of a crossing bond, which can split the bit. The mechanism warns against confusing alignment with uniqueness.
