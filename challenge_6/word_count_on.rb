# Dado um texto (string), conte quantas vezes cada palavra aparece.
# Versão O(n)
# ----------------------------------------------------------------------

# TEST DATA
text = 'o grande texto de exemplo do desafio que tem o texto grande e o desafio maior ainda ainda'
# ---------

# CODE HERE
hash = Hash.new(0)
text.split(' ').each { |word| hash[word] += 1 }
# ---------

# OUTPUT
puts hash
# ------