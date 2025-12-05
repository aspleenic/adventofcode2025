require 'csv'

csv_file_path = 'input.csv'

# initialize a counter
count = 0
number = 50
clicks = 0

File.foreach(csv_file_path) do |line|
  entry = line.to_s.strip

  # skip empty lines
  next if entry.empty?

  # expect directions like "L12" or "R3"
  direction = entry[0]
  move = entry[1..-1].to_i

  case direction
  when 'L', 'l'
    # left move: subtract. if move > old value we wrapped one or more times
    old = number
    if move <= old
      number = old - move
      wraps = 0
    else
      wraps = (move - old + 99) / 100
      number = (old - move) % 100
    end
  when 'R', 'r'
    # right move: add. each 100 in the total means one wrap
    old = number
    total = old + move
    wraps = total / 100
    number = total % 100
  else
    # unexpected format — skip
    next
  end

  # increment clicks by number of wraps (times we crossed the 99<->0 boundary)
  clicks += wraps.to_i if defined?(wraps)

  # count the times 'number' becomes exactly 0
  count += 1 if number == 0
end

puts count
puts clicks

