//! API documentation for Zig packages, as JSON, with an HTML renderer.
//!
//! Read a Zig source tree into a public document model, then render it as
//! HTML or JSON.

pub const extract = @import("generate.zig").extract;
pub const generate = @import("generate.zig").generate;
pub const Options = @import("generate.zig").Options;
pub const renderHtml = @import("generate.zig").renderHtml;
pub const Result = @import("generate.zig").Result;
pub const model = @import("model.zig");
pub const Diagnostic = model.Diagnostic;
pub const Document = model.Document;
pub const ExtractOptions = model.ExtractOptions;
pub const Format = model.Format;
pub const GeneratorInfo = model.GeneratorInfo;
pub const Kind = model.Kind;
pub const Package = model.Package;
pub const Severity = model.Severity;
pub const Symbol = model.Symbol;
pub const writeJson = model.writeJson;

test {
    _ = model;
    _ = @import("generate.zig");
}
