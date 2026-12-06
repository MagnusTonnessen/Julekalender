def shortest_period(barcode)
  1.upto(barcode.length).find do |period|
    colors = Array.new(period)

    barcode.each_char.with_index.all? do |color, index|
      next true if color == '?'

      slot = index % period
      colors[slot] ||= color
      colors[slot] == color
    end
  end
end

input = ARGV.fetch(0) { File.join(__dir__, 'Day4.txt') }
barcodes = File.readlines(input, chomp: true)
puts barcodes.sum { |barcode| shortest_period(barcode) }
puts shortest_period(barcodes.join)
