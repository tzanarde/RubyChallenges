require 'rspec'
require_relative 'log_analyzer' # Substitua pelo nome correto do seu arquivo Ruby

describe 'LogAnalyzer' do
  let(:log_file) { 'log.txt' }

  before do
    File.open(log_file, 'w') do |file|
      file.puts("/home 192.168.0.1")
      file.puts("/about 192.168.0.2")
      file.puts("/home 192.168.0.1")
      file.puts("/contact 192.168.0.3")
      file.puts("/home 192.168.0.4")
      file.puts("/contact 192.168.0.3")
      file.puts("/blog 192.168.0.5")
      file.puts("/blog 192.168.0.6")
      file.puts("/blog 192.168.0.5")
      file.puts("/home 192.168.0.1")
      file.puts("/about 192.168.0.7")
      file.puts("/contact 192.168.0.3")
    end
  end

  # after do
  #   File.delete(log_file) if File.exist?(log_file)
  # end

  it 'conta o total de acessos por página corretamente' do
    expected_counts = {
      '/home' => 4,
      '/contact' => 3,
      '/blog' => 3,
      '/about' => 2
    }
    expect(LogAnalyzer.total_accesses).to eq(expected_counts)
  end

  it 'conta o número de visitantes únicos por página corretamente' do
    expected_unique_visitors = {
      '/home' => 2,
      '/contact' => 1,
      '/blog' => 2,
      '/about' => 2
    }
    expect(LogAnalyzer.unique_visitors).to eq(expected_unique_visitors)
  end
end
