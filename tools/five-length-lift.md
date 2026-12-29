---
name: Five-point recovery of a lattice frame
does: From a finite length list under bounded nonresonance recover an integral placement and all block-sign orbit counts.
use_when: Short vector lengths encode bounded integer matrices by one trace pairing.
kind: rigidity
field: Inverse spectral geometry
status: proved
checked: Codex checked the prime-square argument, matrix bounds and grid interpolation by hand. The explicit example was not rerun.
source: https://doi.org/10.5281/zenodo.25654755 Main PDF Appendix A pp. 32–34, Theorem A.1 and Lemma A.2
found: 2026-12-26
---

## Statement

PROVED. With any coordinate block partition in dimension $n$, let $r\ge1$ be integral and $r\mathbb Z^n\subseteq L\subseteq\mathbb Z^n$. Let $G$ be block diagonal with $CI\le G\le2CI$ for $C>0$. Choose a prime $p>\max(r^2,4r\sqrt n)$ and set $R=4r^2p^2$. Require $\operatorname{tr}(GA)\ne0$ for each nonzero symmetric integral block diagonal $A$ with entries bounded in modulus by $4pR$.

Every Euclidean rank-$n$ lattice with the same squared-length multiset through $CR$ inclusive can be placed between the same two lattices with metric $G$, with the same counts on every independent block-sign orbit. Thus it has the whole spectrum. Isometries between placements are exactly the block signs carrying one to the other.

## Why it works

CHECKED. Each short length labels a unique block part $F(x)$ of $xx^T$ since entries are bounded by $R$. For integer $0\le a<p/4$, $\ell\in\mathbb Z$, $\delta\in\{0,1\}$, suppose $a^2+\ell t+\delta r^2 t^2$ is a square at $0,\pm1,\pm p$. Choose roots at $\pm p$ as $a+pj,a+pk$. Then
$$p(j^2+k^2-2\delta r^2)=-2a(j+k).$$
For $\delta=0$ both roots have magnitude $\le\sqrt2 a$, so $\ell=0$. For $\delta=1,a>0$, $|j|,|k|<2r$, forcing $j+k=0$ by primality and $4r<p$. Thus $\ell=\pm2ra$. At $a=0$, $p\mid\ell$ and $|\ell|\le r^2<p$.

Choose competitor vectors of the lengths of $re_i$. Test their pair combinations with the five coefficients above. Scalar quadratic interpolation lifts to the matrices because residual entries are at most $(3+3p)R\le4pR$. Diagonal entries force the two coordinate magnitudes. Triple sums make within-block signs consistent by rank one. Place the recovered frame at $re_i$.

Reduce a coset representative $v$ to $|v_i|\le r/2$. Sample $v+rz$ for $z=\pm pe_i$ and all ternary $z$ of support at most two. Their squared lengths are at most $2Cr^2(p+\sqrt n/2)^2\le CR$. Lift the quadratic identities again. At zero the diagonal roots are $\le r\sqrt{n/2}<p/4$. Thus the diagonal polynomials are $(b_i+rz_i)^2$ with signed integer $b_i$. An off-diagonal entry squared equals the product of its two diagonals. Varying other coordinates singly removes their linear terms. A $3\times3$ grid suffices by degree two in each variable. The $r^2 z_i z_j$ term fixes the sign. Compare at zero and unit shifts to obtain $G(v-b)=0$. Periodicity of signed indicator sums now extends orbit counts from reduced representatives to all vectors.

## Limits

Exact lengths with multiplicities and a finite but possibly very expensive nonresonance test are essential. The method recovers sign orbits, not unique points. An isometry must send each frame vector to its own signed copy, with a single sign per block since within-block cross entries are nonzero.

## Tried on

- Hearing the shape of a flat torus (2026-12-26) — PROVED finite recovery under the given arithmetic hypothesis. A small integral trace relation defeats the lifting step.
- Yang–Mills (2026-12-26) — ARGUED, no use seen. A few heat traces do not isolate exact individual levels, and the spectrum has no supplied quadratic lattice parametrization.
