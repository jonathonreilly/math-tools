import Std
open Std Lean.Grind

-- c + i s is the direction-2 link on a positive row; the other row uses its
-- conjugate. Real and imaginary parts of its squared phase minus 1 follow.
theorem root_square {R : Type} [CommRing R] (c s : R) (hu : c*c+s*s=1) :
    (c*c-s*s-1)*(c*c-s*s-1) + (2*c*s)*(2*c*s) = 4*s*s := by
  have hi : c*c-s*s-1 = -(2*s*s) := by grind
  rw [hi]
  calc
    _ = 4*s*s*(c*c+s*s) := by grind
    _ = 4*s*s := by rw [hu]; grind

-- (2 sin(2θ) / a²)² is the squared commutator coefficient.
-- (4 sin² θ / a²) is the positive eigenvalue on the constant root.
theorem loss_square {R : Type} [CommRing R] (c s a b k : R)
    (hb : a*a*b = 4*c*s) (hk : a*a*k = 4*s*s) :
    (a*a*b)*(a*a*b) = (4*c*c)*(a*a*k) := by
  rw [hb, hk]
  grind

-- With n = D² ≥ 1 and c=n/sqrt(n²+1), 4c² ≥ 2 after clearing denominators.
theorem lower_factor (D : Nat) (hd : D ≥ 1) :
    4*(D*D)*(D*D) ≥ 2*((D*D)*(D*D)+1) := by
  have hd2 : 1 ≤ D*D := Nat.mul_pos hd hd
  have hd4 : 1 ≤ (D*D)*(D*D) := Nat.mul_pos hd2 hd2
  rw [Nat.mul_assoc 4]
  omega

#print axioms root_square
#print axioms loss_square
#print axioms lower_factor
