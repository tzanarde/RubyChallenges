# Dado um array de números, determine se há algum número repetido.
# Exemplo: [1, 2, 3, 1] → true; [1, 2, 3, 4] → false
# Versão O(n)
# ----------------------------------------------------------------

# TEST DATA
array = [1, 2, 3, 1]
# ---------

# CODE HERE
# items_found = {}
# dup = array.any? do |item|
#   if items_found[item]
#     true
#   else
#     items_found[item] = true
#     false
#   end
# end

# OU

items_found = Set.new
dup = array.any? do |item|
  if items_found.include?(item)
    true
  else
    items_found.add(item)
    false
  end
end

# ---------

# OUTPUT
puts dup
# ------