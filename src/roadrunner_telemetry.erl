

-doc "Only here to see the coverage check fail.".
-spec not_tested(integer()) -> integer().
not_tested(Number) ->
    Twice = Number * 2,
    Twice + 1.
