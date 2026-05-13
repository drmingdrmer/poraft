//! PO-Raft is a Raft-like multi-leader consensus protocol with partially
//! ordered vector terms.

#![deny(unsafe_code)]

/// The crate version declared in `Cargo.toml`.
pub const VERSION: &str = env!("CARGO_PKG_VERSION");

/// Returns the crate version declared in `Cargo.toml`.
pub fn version() -> &'static str {
    VERSION
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn exposes_package_version() {
        assert!(!version().is_empty());
    }
}
