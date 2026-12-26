---
name: Divisibility from a lifted commutator
does: Turn a flat transport identity at one modulus into a growing divisor for an integral K-theory pairing.
use_when: Two commuting holonomies fail to commute one level higher while short left words lift consistently.
kind: algebraic
field: Coarse topology
status: proved
checked: Codex checked the order of multiplication, sign, binomial valuation and dimension loss.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Failure-of-rational-injectivity-for-maximal-coarse-assembly-October-5-2026/paper.pdf §2.1 and §3.3–3.5, congruence calculation through Mayer–Vietoris
found: 2026-12-26
---

## Statement

PROVED (local form of §3). Let K be a finite ordered simplicial complex of dimension at most $D\ge1$, $m=2^j>D$. Let $a,b$ be integral 1-cocycles. Set $U=I+mE_{12}, V=I+mE_{23}, g(a,b)=V^bU^a$. Suppose vertex labels $q_x\in\mathrm{SL}_3(\mathbb Z/m^2)$ lift modulo $m^3$. Suppose for every ordered edge
$$
 q_y=w_{xy}q_xg(a_{xy},b_{xy})\pmod{m^2},
$$
where the w's have lifts satisfying $w_{02}=w_{12}w_{01}\bmod m^3$ on ordered triangles. Then $[a\smile b]\in mH^2(K;\mathbb Z)$. A complex line bundle L with this Chern class has an m-th tensor root and for every $e\in K^1(K)$
$$
 ([L]-1)e\in 2^{j-\lfloor\log_2D\rfloor} K^1(K).
$$

## Why it works

CHECKED. Define the right error $n_{xy}$ by appending it to the lifted right hand side to get $\tilde q_y$. Errors $1+m^2H$ add their H's modulo m and commute with g. Multiplying two g's in order inserts $I+m^2 a_{01}b_{12}E_{13}$ beyond the direct g. Thus $c=H_{13}$ satisfies $c_{02}-c_{01}-c_{12}=a_{01}b_{12}\bmod m$. No error crosses a q. Coefficient exactness gives integral divisibility even with torsion. CITED. Line bundle classification and the projective space relation give $L=M^{\otimes m}$ and $z^{D+1}=0$ for $z=[M]-1$. Expand $(1+z)^m-1$. Since $h\binom mh=m\binom{m-1}{h-1}$, the worst loss for $h\le D$ is $\lfloor\log_2D\rfloor$ bits.

## Limits

PROVED. In the torus application take coordinate seam cocycles at fixed Rips radius r. Side $>4r$ makes the small displacements unambiguous. Injectivity of reduction on the integral word ball of radius $2r$ makes the left triangle identity lift. A product collar extending past $2r$ lets the overlap project to K. If two end cycles pairing to 1 became equal after multiplying by n, Mayer–Vietoris would realize n as a pairing on this overlap. Choose j after r and n so the divisor exceeds $2^{v_2(|n|)}$ for $n\ne0$. I did not reconstruct the torus K-homology generator. Without consistent left lifts a second defect enters the equation.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · Failed as a direct centre-flux test. The SU(2) centre has exponent two, so increasing j cannot yield this growing divisor from its elements. Divisibility alone supplies no Boltzmann weight.
