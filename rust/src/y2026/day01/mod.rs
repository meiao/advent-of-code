use itertools::Itertools;

fn part1(input: Vec<&str>) -> u64 {
    input
        .iter()
        .counts()
        .into_iter()
        .sorted_by_key(|i| i.1)
        .map(|i| i.0.parse::<u64>().unwrap())
        .rev()
        .take(3)
        .product()
}

fn part2(input: Vec<&str>) -> u64 {
    input
        .iter()
        .counts()
        .into_iter()
        .sorted_by_key(|i| i.1)
        .map(|i| i.0.parse::<u64>().unwrap())
        .take(3)
        .product()
}

#[cfg(test)]
mod test;
