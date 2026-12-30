/// A called type.
pub fn Factory() type {
    return struct {
        /// A value.
        pub const value: u8 = 1;
    };
}

/// An alias in the defining module.
pub const Alias = Factory();
