use std::fs;


#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
struct Point {
    x: i32,
    y: i32,
}

fn main() {
    let contents = fs::read_to_string("input.txt").expect("Failed to open file");
    let coords = contents
        .split('\n')
        .map(|line| {
            line
                .to_string()
                .split(",")
                .map(|s| s.to_string().parse::<i32>().unwrap())
                .collect::<Vec<i32>>()
        })
        .map(|v| Point{ x: v[0], y: v[1] })
        .collect::<Vec<Point>>();

    let mut ans: usize = 0;

    for i in 0..coords.len() {
        for j in (i+1)..coords.len() {
            if i == j {
                continue;
            }

            let p1 = coords[i];
            let p2 = coords[j];

            let dx = (p1.x - p2.x + 1).abs() as usize;
            let dy = (p1.y - p2.y + 1).abs() as usize;
            let area = dx*dy;

            if area > ans {
                ans = area;
            }
        }
    }

    println!("Answer: {}", ans);
}
