farm ← "roygbv" # Repeating

example1 ← "roygbv"
example2 ← "vbgyor"
example3 ← "vvvvvv"

input ← ⊑•FLines "d02.input"

# Making a distance map from one letter to another
MakeMap ← 1⊸+ |⟜(¯1⊸+∘-˜⌜˜∘↕)∘≠
map ← MakeMap farm

# Consecutive index pairs of the program
Dist ← 2⊸↕ 0⊸∾∘(farm⊸⊐)

# Read each pair ⟨from,to⟩ into the map and sum
Solution ← +´ ⊑⟜map˘∘Dist

•Show Solution¨ example1‿example2‿example3 # 11 30 35
•Show Solution input
