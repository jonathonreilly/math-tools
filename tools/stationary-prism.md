---
name: A positive prism stationary on a sieve
does: Build a strict directed cylinder fixing every old cell from a single appended vertex.
use_when: A usual alternating prism would introduce negative coefficients or fail to glue to an arbitrary target.
kind: construction
field: Strict higher categories
status: proved
checked: Codex checked the normalized differential, degeneracies and an obstruction to dropping constancy.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Thomason-Model-Structures-in-Every-Strict-Higher-Dimension-September-25-2026/paper.pdf §3, relative prism and gluing, §5, greatest new element
found: 2026-12-26
---

## Statement

PROVED. Let A be a downward closed full subposet of a small poset E. Suppose monotone endomorphisms $f\le g$ coincide on A and g is constant off A. For $1\le n\le\infty$ put $U(E)=c_n N E$, where N is the ordinary nerve and $c_n$ the left adjoint of the Street nerve of strict globular n-categories. There is a strict right Gray cylinder $U(E)\otimes[1]\to U(E)$ (in strict omega categories) from $U(f)$ to $U(g)$, restricting on $U(A)\otimes[1]$ to their common restriction composed with projection. For a normalized p-simplex w and the interval edge u use
$$
 h(w)=[fw_0,\ldots,fw_p,gw_p]\quad\text{on } w\otimes u.
$$
Repetitions vanish. Endpoints use f and g.

## Why it works

CHECKED. Old vertices form a prefix. All images lie in the f-chain with at most one extra top element. In $dh-hd$ only the last faces need attention. For $p>0$, the difference between the f-prefix through $p-1$ topped by $gw_p$ and the same one topped by $gw_{p-1}$ is $g(w)$. If the penultimate vertex is old the second term is degenerate. Otherwise both tops coincide and $g(w)=0$. Thus $dh-hd=(-1)^p(g-f)$, with degree zero the usual edge boundary. A repeated input repeats in the f-list and an old simplex repeats at the top. This gives naturality under degeneracies and strict stationarity. CITED. Steiner's comparison turns these positive simplex maps into Gray maps. The paper passes to finite n by reflection.

PROVED. If the new part has greatest x and the inclusion has a right adjoint retraction r, fix A and send all new elements to x for g and to $r(x)$ for k. Any old predecessor of a new point lies below $r(x)$. The two prisms for $\mathrm{id}\le g\ge k$ therefore glue to the constant cylinder on any target attached along A. The k-end factors through that target.

## Limits

CHECKED. With A empty on $0<1<2$, take f constant 0 and $g=\mathrm{id}$. On the edge $[1,2]$, $h=0$ but $h d=[0,2]-[0,1]$, inconsistent with the required identity. The constant upper map matters. I did not reprove the tensor comparison or reflection.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · No use identified. Stationarity of a directed homotopy gives no estimate of the change of a positive measure.
