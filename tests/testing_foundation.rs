mod support;

#[test]
fn shared_fixture_loads_in_integration_tests() {
    let mut records: Vec<_> = support::SHARED_PORT.lines().collect();
    records.sort_unstable();

    assert_eq!(records, ["127.0.0.1:3000 pid=41", "[::1]:3000 pid=72"]);
}
