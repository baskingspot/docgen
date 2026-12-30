//! Type function call alias fixture.

const detect_mod = @import("detect.zig");

pub fn Local(comptime n: usize) type {
    return struct {
        /// Length.
        len: usize,
    };
}

pub const LocalAlias = Local(1);
pub const detect = @import("detect.zig");
pub const Detector = detect_mod.Detector;
pub const Called = detect_mod.DetectorWith(2);
pub const docs = @import("docs.zig");
/// An alias across a module boundary.
pub const Public = @import("docs.zig").Alias;
pub const Inherited = @import("docs.zig").Factory();
