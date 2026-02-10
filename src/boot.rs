#[unsafe(no_mangle)]
#[unsafe(link_section = ".text.boot")]
// The naked attribute tells the compiler not to generate any prologue or epilogue code for this function,
// which solves an error because stack pointer is used before being initialized.
#[unsafe(naked)]
extern "C" fn _start() -> ! {
    core::arch::naked_asm!(
        "ldr x30, =__stack_top",
        "mov sp, x30",
        "mrs x30, cpacr_el1",
        "orr x30, x30, #(0b11 << 20)", // Enable access to CP10 and CP11 (NEON and VFP), see info here: https://developer.arm.com/documentation/ddi0403/d/System-Level-Architecture/System-Address-Map/System-Control-Space--SCS-/Coprocessor-Access-Control-Register--CPACR
        "msr cpacr_el1, x30",
        "bl {main}",
        "b .",
        main = sym crate::main
    );
}
