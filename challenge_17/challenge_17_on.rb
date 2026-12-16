# Dada uma frase, inverta as letras de cada palavra, mas mantenha a ordem das palavras.
# Exemplo: "ruby é lindo" → "ybur é odnil"
# Versão O(n)
# ----------------------------------------------------------------------

text = 'ruby é lindo'

puts text.split.map(&:reverse).join(' ')
