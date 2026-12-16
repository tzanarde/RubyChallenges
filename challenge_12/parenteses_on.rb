# Dada uma string que contém parênteses, determine se eles estão corretamente balanceados.
# Isto é, cada ( deve ter um ) correspondente, e na ordem correta.
# Versão O(n)
# ----------------------------------------------------------------------

# TEST DATA
text = '(())()(())()'
# ---------

# CODE HERE
balanced = false
count = 0

text.each_char do |char|
  if %w[( )].include?(char)
    if char == '('
      count += 1
    else
      count -= 1
    end
    break if count.negative?
  end
end

balanced = count.zero?
# ---------

# OUTPUT
puts balanced
# ------

