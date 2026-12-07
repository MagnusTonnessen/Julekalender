def coordinates:
  split(",") | map(ltrimstr("+") | tonumber);

def equation:
  (rtrimstr("\r") | split(" ")) as [$name, $is, $kind, $first, $second, $third]
  | if $kind == "at" then
      {terms: {($name): 1}, value: ($first | coordinates)}
    elif $kind == "between" then
      {terms: (reduce [$first, $third][] as $endpoint ({($name): 2}; .[$endpoint] |= (. // 0) - 1)), value: [0, 0]}
    else
      {terms: ({($name): 1} | .[$second] |= (. // 0) - 1), value: ($kind | coordinates)}
    end
  | .terms |= with_entries(select(.value != 0));

def leading_term: .terms | keys[0];

def eliminate($pivots):
  until(leading_term as $name | $name == null or $pivots[$name] == null;
    leading_term as $name
    | .terms[$name] as $factor
    | $pivots[$name] as $pivot
    | .terms |= (reduce ($pivot.terms | to_entries[]) as $term (.;
        .[$term.key] |= (. // 0) - $factor * $term.value
      ) | with_entries(select(.value != 0)))
    | .value = [.value[0] - $factor * $pivot.value[0], .value[1] - $factor * $pivot.value[1]]
  );

def solve:
  reduce (inputs | equation) as $row ({};
    . as $pivots
    | ($row | eliminate($pivots)) as $remaining
    | ($remaining | leading_term) as $name
    | if $name != null then
        $remaining.terms[$name] as $factor
        | .[$name] = ($remaining | .terms[] /= $factor | .value[] /= $factor)
      elif $remaining.value != [0, 0] then
        error("Inconsistent location instructions")
      end
  )
  | to_entries | sort_by(.key) | reverse
  | reduce .[] as {$key, $value} ({};
      . as $known
      | ($value.terms | del(.[$key]) | to_entries) as $dependencies
      | if all($dependencies[]; $known[.key] != null) then
          .[$key] = (reduce $dependencies[] as $term ($value.value;
            $known[$term.key] as [$x, $y]
            | [.[0] - $term.value * $x, .[1] - $term.value * $y]
          ))
        end
    );

solve
| (.SHOVEL // error("Coordinates of SHOVEL could not be determined")),
  (.X // error("Coordinates of X could not be determined"))
| join(",")
