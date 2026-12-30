//! Widget module docs.

/// A widget.
pub const Widget = @This();

/// Nested options.
pub const Options = struct {
    /// Initial value.
    value: u32,
};

/// Stored value.
value: u32,

/// Make a widget.
pub fn init(value: u32) Widget {
    return .{ .value = value };
}
