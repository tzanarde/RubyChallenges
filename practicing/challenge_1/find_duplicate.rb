# Dado um array de números, determine se há algum número repetido.
# Exemplo: [1, 2, 3, 1] → true; [1, 2, 3, 4] → false
# Versão O(n)
# ----------------------------------------------------------------

array = [1, 2, 3, 4]

items_found = Set.new

dup = array.any? do |item|
  if items_found.include?(item)
    true
  else
    items_found.add(item)
    false
  end
end

puts dup