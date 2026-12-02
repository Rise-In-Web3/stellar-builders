#![no_std]
//! Your period check-in contract.
//!
//! Start from this counter, then make it yours: the period's brief on Rise In
//! says what to build this time (for example a cap, an owner, or an event).

use soroban_sdk::{contract, contractimpl, symbol_short, Env, Symbol};

const COUNT: Symbol = symbol_short!("COUNT");

#[contract]
pub struct Checkin;

#[contractimpl]
impl Checkin {
    /// Adds one to the counter and returns the new value.
    pub fn increment(env: Env) -> u32 {
        let count: u32 = env.storage().instance().get(&COUNT).unwrap_or(0) + 1;
        env.storage().instance().set(&COUNT, &count);
        env.storage().instance().extend_ttl(100, 100);
        count
    }

    /// The current value.
    pub fn get(env: Env) -> u32 {
        env.storage().instance().get(&COUNT).unwrap_or(0)
    }
}

#[cfg(test)]
mod test;
