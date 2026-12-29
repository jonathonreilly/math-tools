---
name: Splitting an exterior sheet while forcing divisible interior degrees
does: Construct one connected étale cover with a section on a fixed exterior and a prime factor in every disk-component degree.
use_when: Local characters must remain nontrivial inside several prescribed disks without any monodromy on a chosen exterior sheet.
kind: construction
field: Nonarchimedean curves
status: proved
checked: CHECKED by Codex for graph Betti numbers, the retraction cut and the nonnormal stabilizer quotient.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Etale-covers-with-a-prescribed-exterior-sheet-September-24-2026/main.pdf §1, simultaneous covering theorem, §§2–4, cycles, graph characters and quotient
found: 2026-12-26
---

## Statement

**PROVED.** Let $k/\mathbb Q_p$ be finite, $\Omega=\widehat{\bar k}$, and $X/\bar k$ a smooth proper connected curve of genus at least two. In its Berkovich analytification over $\Omega$ take disjoint open parameter disks $|t_i|<R_i$ about finitely many distinct algebraic points, $t_i$ rational local parameters. Choose $r_i\in|\Omega^\times|$ with $0<r_i<R_i$ and let $V_i=\{|t_i|<r_i\}$ inside the charts. Assume the complement $U$ of the $V_i$ contains an $\Omega$-point. There is a connected smooth proper $Y/\bar k$ finite étale surjective over $X$ such that one component over $U$ is isomorphic to $U$ and every component over each $V_i$ has degree divisible by $p$.

## Why it works

**CITED** positive-genus resolution and skeletal theory give two positive-genus vertices joined by a path over each disk after common Galois refinement. **PROVED** prescribe a nontrivial cyclic character of prime order $\ell\ne p$ on each endpoint normalization. The normalization sequence lifts them simultaneously. **CHECKED** above a path of $m$ edges there are $m\ell$ edges but at most $(m-1)\ell+2$ vertices. Thus the first Betti number is at least $\ell-1$. A further degree-$d$ étale model cover of a cycle with $s$ edges has $ds$ edges and at most $ds$ vertices, so a cycle survives.

Cut one edge at an irrational valuation. Side disks attach only at rational positions, so even the retracted exterior misses the cut. Cyclically reglue $p$ copies there. The circle permutes the sheets transitively and the exterior sees trivial sheets. Algebraize and take a common Galois refinement of these characters and all conjugates (CITED analytic GAGA and descent).

**CHECKED.** In the resulting group $G$, let $P$ be the normal elementary abelian $p$-kernel over the intermediate Galois cover. An exterior component stabilizer $H$ intersects $P$ trivially. Every interior stabilizer $B$ meets $P$ nontrivially by conjugacy. In the quotient by $H$, a component has degree $[B:B\cap H]$. This equals one for $B=H$. Inside, $B\cap H$ injects into $B/(B\cap P)$, so the degree is divisible by $|B\cap P|$.

## Limits

The chosen quotient need not be Galois. A cut merely disjoint from the exterior might still meet its retraction. The resolution theorem, lifting of models and algebraization were not verified.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A finite graph cover also works for abelian data and supplies no relative Wilson weight of the new sheets.
- Grothendieck section conjecture over number fields (2026-12-26) — ARGUED, untested. Test descent of the exterior component stabilizer to the desired field first.
