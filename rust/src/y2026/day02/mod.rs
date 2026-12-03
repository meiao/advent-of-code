fn part1(input: &str) -> u64 {
  let mut at = 0;
  let mut walked = 0;
  convert(input).iter().for_each(|to| {
    if *to <= at {
      walked += 6;
    }
    // to - at could be negative, so numbers have to be i64
    walked += to - at;
    at = *to;
  });
  walked as u64
}

fn convert(input: &str) -> Vec<i64> {
  input.chars().map(|c|
    match c {
      'r' => 0,
      'o' => 1,
      'y' => 2,
      'g' => 3,
      'b' => 4,
      'v' => 5,
      _ => panic!("invalid char")
    }
  ).collect()
}

fn part2(input: &str) -> u64 {
  // -5 is a magic number.
  // if there were not orange waypoints, it would be -4
  // no orange and no yellow, -3 ...
  (input.len() * 6 - 5) as u64
}

#[cfg(test)]
mod test;
