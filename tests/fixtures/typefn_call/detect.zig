pub const Detector = DetectorWith(1);

pub fn DetectorWith(comptime n: usize) type {
    return Define(n);
}

fn Define(comptime n: usize) type {
    return struct {
        /// Length.
        len: usize,

        /// Make one.
        pub fn init() usize {
            return n;
        }
    };
}

pub fn A() type {
    return B();
}

pub fn B() type {
    return A();
}

pub const Cycle = A();
