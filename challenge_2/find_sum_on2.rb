# Dado um array de números inteiros e um número alvo (target), determine 
# se existem dois números no array cuja soma seja igual ao alvo.
# Versão O(n²)
# ----------------------------------------------------------------------

# TEST DATA
array = [2, 7, 11, 15]
target = 9
# ---------

# CODE HERE

sum = false
array.each_with_index do |item_a, index_a|
  array.each_with_index do |item_b, index_b|
    sum = true if (item_a + item_b) == target && index_a != index_b
    break if sum
  end
  break if sum
end

# ---------

# OUTPUT
puts sum
# ------