#! /usr/bin/env ruby
require 'minitest/autorun'
require './challenge'


class TestChallengeV1 < Minitest::Test
  def test_example1
    assert_equal ["W"], simplifyRouteV1(["N", "E", "W", "S", "W"])
  end

  def test_example2
    assert_equal ["N", "W"], simplifyRouteV1(["N", "N", "S", "E", "W", "W"])
  end

  def test_example3
    assert_equal [], simplifyRouteV1(["N", "E", "W", "S"])
  end

  def test_example4
    assert_equal ["N", "E", "S", "W"], simplifyRouteV1(["N", "E", "S", "W"])
  end
end


class TestChallenge < Minitest::Test
  def test_example1
    assert_equal ["W"], simplifyRoute(["N", "E", "W", "S", "W"])
  end

  def test_example2
    assert_equal ["N", "W"], simplifyRoute(["N", "N", "S", "E", "W", "W"])
  end

  def test_example3
    assert_equal [], simplifyRoute(["N", "E", "W", "S"])
  end

  def test_example4
    assert_equal ["N", "E", "S", "W"], simplifyRoute(["N", "E", "S", "W"])
  end
end
