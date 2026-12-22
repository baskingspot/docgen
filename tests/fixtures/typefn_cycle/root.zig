//! Type function cycle fixture.
//!
//! Mirrors alloconda's root: aliases to type functions whose bodies reach a
//! container with a member type function that calls back into the same
//! container.

const module_mod = @import("module.zig");

/// A configured class.
pub const Class = module_mod.Class;

/// A configured base class.
pub const BaseClass = module_mod.BaseClass;

/// Another alias of the same type function.
pub const OtherClass = module_mod.Class;
