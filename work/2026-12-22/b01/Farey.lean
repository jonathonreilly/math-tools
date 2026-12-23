import Init

/- A fresh proof of the fraction obstruction in 2612.33466, Lemma 8.
   Everything is over naturals. Write the determinant as an addition. -/
namespace Batch

theorem between {a b c d s y : Nat} (det : b*c = a*d+1)
    (lo : a*s < b*y) (hi : d*y < c*s) : b+d ≤ s := by
  have hl := Nat.mul_le_mul_left d (Nat.succ_le_of_lt lo)
  have hr := Nat.mul_le_mul_left b (Nat.succ_le_of_lt hi)
  have hd := congrArg (fun x => x*s) det
  grind

theorem farey {a b c d D s S y : Nat} (pb : 0 < b) (ps : 0 < s)
    (limit : s ≤ S) (det : b*c = a*d+1) (gap : S < b+d)
    (bot : a*a ≤ D*(b*b)) (top : (D+1)*(d*d) < c*c) :
    D*(s*s) + 1 ≠ y*y := by
  intro eq
  have lo : a*s < b*y := by
    have h1 := Nat.mul_le_mul_right (s*s) bot
    have h2 := congrArg (fun x => b*b*x) eq
    have h3 := Nat.mul_pos pb pb
    apply Nat.lt_of_not_le
    intro h
    have h4 := Nat.mul_self_le_mul_self h
    grind
  have hi : d*y < c*s := by
    have ss := Nat.mul_pos ps ps
    have t := Nat.mul_lt_mul_of_pos_right top ss
    have t' := Nat.mul_le_mul_left (d*d) (Nat.succ_le_of_lt ss)
    have h2 := congrArg (fun x => d*d*x) eq
    apply Nat.lt_of_not_le
    intro h
    have h4 := Nat.mul_self_le_mul_self h
    grind
  have := between det lo hi
  omega

#print axioms between
#print axioms farey
end Batch
