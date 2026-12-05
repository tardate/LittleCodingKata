#!/usr/bin/env ruby

def simplifyRoute(directions)
  result = directions.join('')
  loop do
    previous = result
    result = previous.gsub(/NS|SN|EW|WE/, '')
    break if result == previous
  end
  result.split('')
end

if __FILE__ == $PROGRAM_NAME
  (warn "Usage: ruby #{$0} <csv-directions>"; exit) unless ARGV.length == 1
  directions = ARGV[0].split(',').map(&:strip)
  result = simplifyRoute(directions)
  warn "directions: #{directions.inspect}"
  warn 'Result:'
  puts result.inspect
end
