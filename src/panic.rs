use core::panic::PanicInfo;

use crate::print;

/// This function is called on panic.
#[panic_handler]
fn panic(_info: &PanicInfo) -> ! {
    print!("Kernel panic: {}\n", _info);
    unsafe {
        core::arch::asm!("wfi", options(noreturn));
    }
}
