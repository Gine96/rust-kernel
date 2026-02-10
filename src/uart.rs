use core::ptr::{read_volatile, write_volatile};

const UART0_BASE: usize = 0x0900_0000;
const UART_DR: usize = UART0_BASE;          // Data Register
const UART_FR: usize = UART0_BASE + 0x18;   // Flag Register

pub fn putchar(c: u8) {
    unsafe {
        // Wait while transmit FIFO is full (bit 5)
        while (read_volatile(UART_FR as *const u32) & (1 << 5)) != 0 {}
        // Write character to data register
        write_volatile(UART_DR as *mut u32, c as u32);
    }
}

pub fn puts(s: &str) {
    for byte in s.bytes() {
        putchar(byte);
    }
}
