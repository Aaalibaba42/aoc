lines ← •ParseFloat¨ •FLines "d01.input"

GroupByOccurances ← ⊐⊸⊔
SortByLen ← (⍒≠¨)⊸⊏
TakeThree ← ¯3⊸↑
NumOfEach ← ⊑¨
MultReduce ← ×´

Solution ← MultReduce∘NumOfEach∘TakeThree∘SortByLen∘GroupByOccurances
•Show Solution lines
