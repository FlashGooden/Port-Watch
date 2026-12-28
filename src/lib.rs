//! Library root for PortWatch, a planned macOS port and connection monitor.

#[cfg(test)]
mod tests {
    #[test]
    fn shared_fixture_loads_in_unit_tests() {
        let fixture = include_str!("../tests/fixtures/shared_port.txt");
        let mut records: Vec<_> = fixture.lines().collect();
        records.sort_unstable();

        assert_eq!(records, ["127.0.0.1:3000 pid=41", "[::1]:3000 pid=72"]);
    }
}
