import Init

/- Index 0,1,2,3 denotes 1,i,j,k. The product has index a xor b.
   The right factor is uniform too, so it can be sampled already inverted.
   Extra independent signs on the basis quaternions make their law uniform
   on the eight-element quaternion group. Products of two entries do
   not depend on the extra signs. -/
namespace Frame

def sgn (a b : Nat) : Int :=
  if a == 0 || b == 0 || (a == 1 && b == 2) ||
     (a == 2 && b == 3) || (a == 3 && b == 1) then 1 else -1

def entry (a b i j : Nat) : Int :=
  if ((a ^^^ j) ^^^ b) == i then sgn a j * sgn (a ^^^ j) b else 0

def sum4 (f : Nat → Int) : Int := f 0 + f 1 + f 2 + f 3

def gram (i j k l : Nat) : Int :=
  sum4 fun a => sum4 fun b => entry a b i j * entry a b k l

def expected (i j k l : Nat) : Int :=
  if i == k && j == l then 4 else 0

set_option maxHeartbeats 3000000 in
theorem orthogonal :
    ∀ i j k l : Fin 4, gram i j k l = expected i j k l := by
  decide +kernel

#print axioms orthogonal

end Frame
