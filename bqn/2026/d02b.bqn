farm ← "roygbv" # Repeating

example1 ← "rybryb"
example2 ← "vrvbvg"
example3 ← "groovyyoyo"

input ← ⊑•FLines "d02.input"

# Making a distance map from one letter to another
MakeMap ← 1⊸+ |⟜(¯1⊸+∘-˜⌜˜∘↕)∘≠
map ← MakeMap farm

# Consecutive index pairs of the program
Dist ← 2⊸↕ 0⊸∾∘(farm⊸⊐)

# Read each pair ⟨from,to⟩ into the map and sum
Solution ← +´ ⊑⟜map˘∘Dist

# Colours by distance from red
ord ← (⍒ 0⊏map) ⊏ farm
ByRed ← (ord⊸⊐) ⍋⊸⊏ ⊢

•Show Solution∘ByRed¨ example1‿example2‿example3
•Show Solution ByRed input
