---
name: Orbit density against a row lattice
does: Cancel all but one elementary divisor in a small determinant probability after a shared random change of coordinates.
use_when: A congruence obstruction is invariant under determinant-one changes of basis but singular residue matrices inflate the density of lifts.
kind: counting
field: Geometry of numbers
status: proved
checked: Codex · Checked stabilizers, row index, the primitive-normal moment and the cancellation of the largest divisor.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-improvement-in-the-Heilbronn-triangle-lower-bound-September-25-2026/main.pdf §§2, 4, 6–7, fixed determinant and weighted lifting
found: 2026-12-27
---

## Statement

PROVED · Let $h=B^k$ for prime $B$, integer $k\ge1$, and let $C\in M_3(\mathbb Z/h)$ have a unit entry. Write its Smith diagonal as $(1,D,E)$ with $D=B^b,E=B^e,0\le b\le e\le k$, counting a zero pivot as $h$. Let $\Lambda$ be the integral preimage of the row span, $I=DE$. Choose $G$ uniformly in $\mathrm{SL}_3(\mathbb Z/h)$. Set the reduction of an integral matrix $A$ equal to $GC$. Independently prescribe its three column residues modulo $q$ with any joint law of density $W$ against uniform triples, $(h,q)=1$. Lift uniformly to columns in $[0,N)^2\times[N,2N)$ with $hq\mid N$.

If for some $t$ the sum of $W$ over the desired determinant-$t$ lifts with all rows in $\Lambda$ is at most $LN^6/I^2$, their probability is at most
$$
\frac{64}{21}\frac{LhD}{N^3}.
$$
In an interval of length less than $h$ only one determinant can occur, so the same bound applies with a uniform $L$. For $t\ne0$ and $W\le C_0$ on the target, $L\ll C_0\log^2(2N)$ suffices. For $t=0$ and pairwise distinct projected columns §7 supplies $L\ll\log(2N)$ for the [shifted cap](shifted-cap.md) with $H=h^2$, $h^{100}<q\le2h^{100}$ prime, $N=(hq)^{10}$ and sufficiently large $h$.

## Why it works

CHECKED · The lattice has index $I$ and contains $E\mathbb Z^3$. A general linear stabilizer of the diagonal fixes column one and has at most $D^3E^3$ possibilities. Its determinant image includes units equal to one modulo $h/E$, a fraction at least $E/h$ even for $E=h$. Thus the special-linear orbit has size at least $(21/64)h^8/(D^3E^2)$ by counting invertible matrices modulo $B$. Every allowed lift has probability $Wh^9/(N^9|\mathrm{orbit}|)$. Multiplication cancels $E^2$ entirely and leaves $D$.

PROVED · For nonzero determinant, write rows in successive shortest vectors of $\Lambda$ clearing a bounded index. The resulting three column radii $R_1\ge R_2\ge R_3\ge1$ have product $O(N^3/I)$. A primitive normal $y$ to columns two and three imposes one affine plane on column one. If the second plane minimum is $\le R_3$, the sum costs $\sum |y|^{-3}$. Otherwise bin both minima at $U,Z$. A shortest primitive vector has $O(U^3)$ choices and its orthogonal plane allows $O(UZ^2)$ normals. Column three now has only $O(R_3/U)$ choices. The other two cost $O(R_1^2 R_2^2/(UZ)^2)$. This gives the required squared-product count after dyadic summation.

For determinant zero use primitive right null vectors $x$. The row plane has covolume $I|x|/g(x)$ where $x\cdot\Lambda=g(x)\mathbb Z$. For $R\ge h$,
$$
\sum_{R\le|x|<2R}^{\rm primitive}g(x)^3\ll R^3\sum_{j=0}^e B^{2j-\max(j-b,0)}\ll R^3 I.
$$
Indeed $B^j\mid g$ means $Cx=0$ modulo $B^j$, a fraction $B^{-j-\max(j-b,0)}$ of classes. The cap excludes short normals except at equal residues. There an extra index-$q$ row constraint costs $q^{-3}$, unless $x$ reduces to a multiple of the coordinate difference. In that case a nonzero third coordinate divisible by $q$ permits a $q^{-2}$ saving from counting normals, and rank at most one costs another $O(q^{-2})$ by summing lines in the reduced plane.

## Limits

The density estimate at zero needs its own proof. A singular congruence class cannot simply be discarded. The remaining $D$ must have a bounded moment **conditional on collisions**. See [norm digits](norm-digits.md) and the [separate lower digits calculation](../work/separated-digits.md).

## Tried on

- Higher-dimensional Heilbronn bounds (2026-12-27) — ARGUED, open. Compute the residual product of small divisors and its conditional moments before extending the obstruction.
- Yang–Mills (2026-12-27) — ARGUED, no direct use. Haar invariance alone gives no analogue of the integral index which compensates the orbit density.
