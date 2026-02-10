ENTRY(_start)
SECTIONS {
    . = 0x40100000;
    
    .text : {
        KEEP(*(.text.boot))
        *(.text .text.*)
    }
    
    .rodata : {
        *(.rodata .rodata.*)
    }
    
    .data : {
        *(.data .data.*)
    }
    
    .bss : {
        __bss_start = .;
        *(.bss .bss.* COMMON)
        __bss_end = .;
    }
    
    . = ALIGN(8);
    . += 0x1000;  /* 4KB stack */
    __stack_top = .;
}