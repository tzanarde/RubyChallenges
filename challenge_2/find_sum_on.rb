# Dado um array de números inteiros e um número alvo (target), determine 
# se existem dois números no array cuja soma seja igual ao alvo.
# Versão O(n)
# ----------------------------------------------------------------------

# TEST DATA
array = [1, 7, 11, 15]
target = 19
# ---------

# CODE HERE
# items_tested = {}
# sum_found = false
# sum_found = array.any? do |item|
#   if items_tested[target - item]
#     true
#   else
#     items_tested[item] = true
#     false
#   end
# end

# OU

items_tested = Set.new
sum_found = false
sum_found = array.any? do |item|
  if items_tested.include?(target - item)
    true
  else
    items_tested.add(item)
    false
  end
end

# ---------

# OUTPUT
puts sum_found
# ------