require 'set'

class LogAnalyzer

  def self.total_accesses
    total_acessos = Hash.new 0

    File.foreach('log.txt') do |linha|
      pagina = linha.split.first
      total_acessos[pagina] += 1
    end

    total_acessos.sort_by(&:last).reverse_each.to_h
  end

  def self.unique_visitors
    ips_acessos = Hash.new { |hash, key| hash[key] = Set.new }

    File.foreach('log.txt') do |linha|
      pagina, ip = linha.split
      ips_acessos[pagina] << ip
    end

    ips_acessos.transform_values(&:size)
  end
end
