#! /usr/bin/env ruby
require './challenge'
require 'benchmark/ips'

def benchmark
  n = 100
  short_journey = ['N', 'S', 'E', 'W'].shuffle
  long_journey = (['N', 'S', 'E', 'W'] * n).shuffle

  Benchmark.ips do |x|
    x.report('gsub-based - short_journey') do
      simplifyRouteV1(short_journey.dup)
    end
    x.report('single-pass - short_journey') do
      simplifyRoute(short_journey.dup)
    end
    x.report('gsub-based - long_journey') do
      simplifyRouteV1(long_journey.dup)
    end
    x.report('single-pass - long_journey') do
      simplifyRoute(long_journey.dup)
    end

    x.compare!
  end
end

if __FILE__ == $PROGRAM_NAME
  benchmark
end
