//! File-struct fixture.

const widget_file = @import("nested/widget.zig");
const widget_alias = widget_file.Widget;

pub const Widget = widget_file.Widget;
pub const Alias = widget_alias;
pub const Duplicate = widget_file.Widget;

pub const Container = struct {
    pub const Nested = widget_file.Widget;
};
