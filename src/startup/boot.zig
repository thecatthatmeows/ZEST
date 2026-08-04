extern var __bss_start: u8;
extern var __bss_end: u8;

var stack_buffer: [4*1024]u8 align(16) = undefined;

fn setup_stack() void {
    const stack_top = @intFromPtr(&stack_buffer) + stack_buffer.len;
    asm volatile (
        "mov sp, %[top]"
        :
        : [top] "r" (stack_top)
        : .{ .sp = true, .memory = true }
    );
}

fn clear_bss() void {
    const start = @intFromPtr(&__bss_start);
    const end = @intFromPtr(&__bss_end);
    const size = end - start;
    const bss_ptr = @as([*]u8, @ptrFromInt(start));
    @memset(bss_ptr[0..size], 0);
}

export fn _start() noreturn {
    setup_stack();
    clear_bss();
    @import("../root.zig").main();
    unreachable;
}