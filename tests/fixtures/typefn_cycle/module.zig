//! Class-like type functions.

/// A configured class.
pub fn Class(comptime name: []const u8, comptime base: u32) type {
    return DefineClassRef(false, name, base);
}

/// A configured base class.
pub fn BaseClass(comptime name: []const u8, comptime base: u32) type {
    return DefineClassRef(true, name, base);
}

fn DefineClassRef(
    comptime is_basetype: bool,
    comptime name: []const u8,
    comptime base: u32,
) type {
    const defined = defineClass(is_basetype, name, base);
    return ClassImpl(void, defined);
}

fn defineClass(comptime is_basetype: bool, comptime name: []const u8, comptime base: u32) u32 {
    _ = is_basetype;
    return base + @as(u32, @intCast(name.len));
}

fn ClassImpl(comptime Payload: type, comptime base: u32) type {
    return struct {
        value: u32,

        /// A nested helper type.
        pub const Ref = struct {
            /// Identifier.
            id: u32,
        };

        /// Return a new class wrapper with inline payload storage.
        pub fn withPayload(comptime Next: type) type {
            _ = Next;
            return ClassImpl(Next, base);
        }

        /// Create an instance.
        pub fn new() u32 {
            return base;
        }
    };
}
