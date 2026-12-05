#! /usr/bin/env ruby
require 'minitest/autorun'
require './challenge'


class TestChallenge < Minitest::Test
  def exec_test_case(given, expected)
    result = simplifyRoute(given)
    if expected.nil?
      assert_nil result
    else
      assert_equal expected, result
    end
  end

  def test_example1
    exec_test_case(["N", "E", "W", "S", "W"], ["W"])
  end

  def test_example2
    exec_test_case(["N", "N", "S", "E", "W", "W"], ["N", "W"])
  end

  def test_example3
    exec_test_case(["N", "E", "W", "S"], [])
  end

  def test_example4
    exec_test_case(["N", "E", "S", "W"], ["N", "E", "S", "W"] )
  end
end
