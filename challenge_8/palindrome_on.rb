# Dada uma string, determine se ela é um palíndromo, ou seja, se pode 
# ser lida da mesma forma de trás pra frente.
# Versão O(n)
# ----------------------------------------------------------------------

# TEST DATA
text = 'árará'
# ---------

# CODE HERE
chars = text.downcase.gsub(/[^[:alpha:]]/, '').chars
left = 0
right = chars.size - 1
palindrome = true

while left < right do 
  if chars[left] != chars[right]
    palindrome = false
    break
  end
  left += 1
  right -= 1
end
# ---------

# OUTPUT
puts palindrome
# ------