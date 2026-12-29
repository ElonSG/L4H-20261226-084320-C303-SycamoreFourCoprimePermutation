use std::io;

fn gcd(mut x: usize, mut y: usize) -> usize {
    while y != 0 {
        (x, y) = (y, x % y);
    }
    x
}

fn prime_factors(mut value: usize) -> Vec<usize> {
    let mut factors = Vec::new();
    let mut divisor = 2;
    while divisor <= value / divisor {
        if value % divisor == 0 {
            factors.push(divisor);
            while value % divisor == 0 {
                value /= divisor;
            }
        }
        divisor += 1;
    }
    if value > 1 {
        factors.push(value);
    }
    factors
}

fn main() -> io::Result<()> {
    let table = std::fs::read_to_string("table.txt")?;
    let mut entries: Vec<usize> = Vec::new();
    let mut seen = Vec::new();
    let mut first_window = None;
    let mut first_isolate = None;

    for line in table
        .lines()
        .filter(|line| !line.is_empty() && !line.starts_with('#'))
    {
        let mut fields = line.split_whitespace();
        let position: usize = fields.next().unwrap().parse().unwrap();
        let expected: usize = fields.next().unwrap().parse().unwrap();
        let n = entries.len();
        assert_eq!(position, n + 1);
        assert!(fields.next().is_none());

        let value = (1..)
            .find(|&candidate| {
                !seen.get(candidate).copied().unwrap_or(false)
                    && (n.saturating_sub(3)..n)
                        .all(|i| (gcd(entries[i], candidate) == 1) == (i % 4 == 0 || n % 4 == 0))
            })
            .unwrap();
        assert_eq!(value, expected);
        if value >= seen.len() {
            seen.resize(value + 1, false);
        }
        seen[value] = true;
        entries.push(value);

        if first_isolate.is_none() && n % 4 == 0 && prime_factors(value).len() > 1 {
            first_isolate = Some((position, value, prime_factors(value)));
        }
        if n >= 3 {
            let window = &entries[n - 3..=n];
            let factors: Vec<_> = window.iter().copied().map(prime_factors).collect();
            if first_window.is_none() && factors.iter().all(|factors| factors.len() != 1) {
                first_window = Some((position - 3, position, window.to_vec(), factors));
            }
        }
    }

    assert_eq!(entries.len(), 10000);
    println!("table entries replayed = {}", entries.len());
    println!("first isolate with two distinct prime factors = {first_isolate:?}");
    println!("first window with no prime power = {first_window:?}");
    Ok(())
}
