#![no_std]
#![no_main]

mod boot;
mod panic;
mod uart;
pub mod print;

fn main() {
    println!("Hello, Rust kernel!");
    panic!("This is a panic message from the kernel.");
}