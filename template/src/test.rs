#![cfg(test)]

use super::{Checkin, CheckinClient};
use soroban_sdk::Env;

#[test]
fn counts_up() {
    let env = Env::default();
    let id = env.register(Checkin, ());
    let client = CheckinClient::new(&env, &id);

    assert_eq!(client.get(), 0);
    assert_eq!(client.increment(), 1);
    assert_eq!(client.increment(), 2);
    assert_eq!(client.get(), 2);
}
