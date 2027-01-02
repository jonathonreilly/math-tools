---
name: A secondary nilpotent operator for a two-variable complex
does: Classify a narrow graded remainder and null-homotope the product of its two variables after arbitrary tensoring.
use_when: The complex becomes contractible on each coordinate localization but a simultaneous splitting may fail.
kind: algebraic
field: Bigraded homological algebra
status: proved
checked: Codex checked independence of primitives, the filtered comparison and the parity homotopy on a Jordan chain.
source: [Heegaard Floer homology under torus pinches and knot exterior replacements](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.62/torus-pinches.pdf) · §5 grading conventions, §7 Theorem 7.1 and proof of Theorem 1.3 pp. 14–15
found: 2026-12-29
---

## Statement

PROVED. Over $R=\mathbf F_2[u,v]$ take a finite free minimal bigraded differential module $E$, degrees $(-2,0),(0,-2),(-1,-1)$ for $u,v,d$ respectively. Minimal means all differential entries lie in $(u,v)$. Generator degrees $(i,j)$ satisfy $|(i-j)/2|\le1$. Assume contractibility after inverting either variable separately. Then $L=H(E)$ is finite dimensional in Alexander degree zero and carries an intrinsic nilpotent $N$ of bidegree $(-1,-1)$. For a homogeneous basis indexed by $i$, a model up to bigraded homotopy has
$$d x_i=0,\quad d y_i=u x_i,\quad d z_i=v x_i,\quad
d t_i=v y_i+u z_i+\sum_j N_{ji}x_j.$$
Both $x_i,t_i$ have the basis degree and $y_i,z_i$ have shifts $(-1,1),(1,-1)$. Multiplication by $uv$ is null homotopic even after tensoring over $R$ with any differential module.

## Why it works

CHECKED. The localizations imply finite length. For a highest positive Alexander class $x$, $vx=dy$ would require every term of $y$ above the generator window to contain $v$. Cancelling $v$ contradicts nontriviality. Argue at the bottom with $u$. Now $uL=vL=0$. Choose primitives for $ux,vx$. The class $[vy+uz]$ is unchanged by adding cycles to the primitives and by changing the cycle representative, since two copies of $uv$ cancel. This is $N[x]$. Degree forces nilpotence. The last equation therefore lifts to a chain map into $E$. Filter by a flag lowered by $N$. The associated graded is Koszul and every surviving generator lifts to a cycle. The cone contracts by dimension shifting as in Lemma 5.2.

PROVED cancellation. With exterior contractions $a,b$ and exterior multiplications $e_1,e_2$ the differential is $ua+vb+Nab$. Its commutators with $e_1,e_2$ give $u+Nb,v+Na$. Thus $uv$ is homotopic to $N^2ab$. On each Jordan chain let $W$ act by index parity. Since $NW+WN=N$, the commutator with $NW$ is $N^2ab$. The homotopies tensor with the identity.

## Limits

The argument uses characteristic two and the generator window. The model itself can have cancellable constant entries. I did not check all knot-theoretic identifications or the genus-one counts.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no use seen. The parity commutator is in characteristic two and has no direct interpretation as a positive real trace estimate.
