use super::*;

#[test]
fn test_2026_02_part_1() {
    assert_eq!(part1("roygbv"), 11);
    assert_eq!(part1("vbgyor"), 30);
    assert_eq!(part1("vvvvvv"), 35);
}

#[test]
fn test_2026_02_part_2() {
    assert_eq!(part2("roygbvroygbvroygbv"), 103);
}

