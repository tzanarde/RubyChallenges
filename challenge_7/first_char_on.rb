# Dado um texto, encontre o primeiro caractere que não se repete no texto.
# Se todos se repetirem, retorne nil.
# Versão O(n)
# ----------------------------------------------------------------------

# TEST DATA
text = 'aabccd'
# ---------

# CODE HERE
hash = Hash.new(0)
text.each_char { |char| hash[char] += 1 }
# ---------

# OUTPUT
puts hash.key(1)
# ------