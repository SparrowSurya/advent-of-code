use std::{f32::consts::E, fs};


#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
struct Point {
    x: i32,
    y: i32,
}

impl Point {
    fn inside(&self, poly: &Vec<Point>) -> bool {
        let mut inside = false;

        for i in 0..poly.len() {
            let p1 = poly[i];
            if &p1 == self {
                continue;
            }

            let p2 = poly[(i+1) % poly.len()];
            if (p1.y > self.y) != (p2.y > self.y) {
                let x_intersect = p1.x + (self.y - p1.y) * (p2.x - p1.x) / (p2.y - p1.y);
                if x_intersect > self.x {
                    inside = !inside;
                }
            }
        }

        return inside;
    }
}

fn main() {
    let contents = fs::read_to_string("input.txt").expect("Failed to open file");
    let points = contents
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

    let min_row = points.iter().reduce(|acc, e| {
        if e.y < acc.y {
            return e;
        }
        return acc;
    }).unwrap().y as usize;
    let max_row = points.iter().reduce(|acc, e| {
        if e.y > acc.y {
            return e;
        }
        return acc;
    }).unwrap().y as usize;
    let min_col = points.iter().reduce(|acc, e| {
        if e.x < acc.x {
            return e;
        }
        return acc;
    }).unwrap().x as usize;
    let max_col = points.iter().reduce(|acc, e| {
        if e.x > acc.x {
            return e;
        }
        return acc;
    }).unwrap().x as usize;

    let cols = (max_col - min_col + 1) as usize;
    let rows = (max_row - min_row + 1) as usize;

    let mut grid: Vec<Vec<char>> = Vec::new();
    for _ in 0..rows {
        grid.push(vec!['.'; cols]);
    }

    for i in 1..points.len() {
        let p1 = points[i-1];
        let p2 = points[i];

        grid[min_row + p.y as usize][min_col + p.x as usize] = '#';
    }

    for i in 0..points.len() {
        for j in (i+1)..points.len() {
            if i == j {
                continue;
            }

            let p1 = points[i];
            let p2 = points[j];

            let dx = (p1.x - p2.x + 1).abs() as usize;
            let dy = (p1.y - p2.y + 1).abs() as usize;

            let p3 = Point { x: p1.x, y: p2.y };
            let p4 = Point { x: p2.x, y: p1.y };

            if !p3.inside(&points) && !p4.inside(&points) && (dx != 0 || dy != 0) {
                continue;
            }

            let area = dx*dy;
            if area > ans {
                ans = area;
            }
        }
    }

    println!("Answer: {}", ans);
}
