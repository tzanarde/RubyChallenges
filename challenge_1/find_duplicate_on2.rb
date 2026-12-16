# Dado um array de números, determine se há algum número repetido.
# Exemplo: [1, 2, 3, 1] → true; [1, 2, 3, 4] → false
# Versão O(n²)
# ----------------------------------------------------------------

# TEST DATA
array = [1, 2, 3, 4]
# ---------

# CODE HERE

dup = false
array.each_with_index do |item, item_index|
  array.each_with_index do |comparing_item, comparing_item_index|
    dup = true if item == comparing_item && item_index != comparing_item_index
    break if dup
  end
  break if dup
end

# ---------

# OUTPUT
puts dup
# ------