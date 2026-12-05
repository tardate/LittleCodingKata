# #xxx simplifyRoute

Using ruby to simplify a hiking route: cassidoo's interview question of the week (2026-11-30).

## Notes

The [interview question of the week (2026-11-30)](https://cassidoo.co/newsletter/2026-11-30/):

> A hiking route is a list of "N", "S", "E", and "W" steps. Whenever two adjacent steps go in opposite directions, they cancel each other out. Repeatedly cancel such pairs until none remain, then return the simplified route in order.
>
> Examples:
>
> ```ts
> simplifyRoute(["N", "E", "W", "S", "W"])
> > ["W"] // E/W cancel, then N/S cancel
>
> simplifyRoute(["N", "N", "S", "E", "W", "W"])
> > ["N", "W"]
>
> simplifyRoute(["N", "E", "W", "S"])
> > []
>
> simplifyRoute(["N", "E", "S", "W"])
> > ["N", "E", "S", "W"]
> ```

### Thinking about the Problem

We need to eliminate redundant movements such as `"E", "W"`.
One could approach this as an array manipulating problem,
but it perhaps may be easier to handle it as a string substitution

### Initial Solution

Here's a first go:

* convert the array to a string
* substitute redundant movements
* repeat until no further substitutions found

```ruby
def simplifyRoute(directions)
  result = directions.join('')
  loop do
    previous = result
    result = previous.gsub(/NS|SN|EW|WE/, '')
    break if result == previous
  end
  result.split('')
end
```

It's working with the given examples:

```sh
$ ./challenge.rb
Usage: ruby ./challenge.rb <csv-directions>
$ ./challenge.rb "N, E, W, S, W"
directions: ["N", "E", "W", "S", "W"]
Result:
["W"]
$ ./challenge.rb "N, N, S, E, W, W"
directions: ["N", "N", "S", "E", "W", "W"]
Result:
["N", "W"]
$ ./challenge.rb "N, E, W, S"
directions: ["N", "E", "W", "S"]
Result:
[]
$ ./challenge.rb "N, E, S, W"
directions: ["N", "E", "S", "W"]
Result:
["N", "E", "S", "W"]
```

### Simplifying the Code

The code is a bit cumbersome. We can eliminate manually tracking previous/next values by
switching from
[String#gsub](https://ruby-doc.org/core-3.1.1/String.html#method-i-gsub)
to
[String#gsub!](https://ruby-doc.org/core-3.1.1/String.html#method-i-gsub-21),
since it tells us whether replacements were made:

```ruby
def simplifyRoute(directions)
  result = directions.join('')
  loop { break unless result.gsub!(/NS|SN|EW|WE/, '') }
  result.split('')
end
```

### A Better Approach?

This approach is pretty good for simple cases. But for extended directions prone to significant simplification, the performance will suffer from the looping and repeated string modification.

So is there a one-pass approach that is still able to deal with repeated cancellation?

### Tests

I've setup some validation in [test_challenge.rb](./test_challenge.rb):

```sh
$ ./test_challenge.rb
Run options: --seed 13084

# Running:

....

Finished in 0.000266s, 15037.5940 runs/s, 15037.5940 assertions/s.

4 runs, 4 assertions, 0 failures, 0 errors, 0 skips
```

### Final Code

Final code is in [challenge.rb](./challenge.rb):

```ruby
```

## Credits and References

* [cassidoo's interview question of the week (2026-11-30)](https://cassidoo.co/newsletter/2026-11-30/)
* [Ruby: String#gsub](https://ruby-doc.org/core-3.1.1/String.html#method-i-gsub)
* [Ruby: String#gsub!](https://ruby-doc.org/core-3.1.1/String.html#method-i-gsub-21)
