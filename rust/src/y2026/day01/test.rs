use super::*;

#[test]
fn test_2026_01_part_1() {
    let result = part1(INPUT.split("\n").collect());
    assert_eq!(result, 186276);
}

#[test]
fn test_2026_01_part_2() {
    let result = part2(INPUT.split("\n").collect());
    assert_eq!(result, 193050);
}

const INPUT: &str = r#"57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76"#;
