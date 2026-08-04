const std = @import("std");

pub fn main() noreturn {
    while (true) {
        asm volatile ("nop");
    }
}