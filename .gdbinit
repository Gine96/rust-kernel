# GDB configuration for ARM64 kernel debugging

# Set architecture
set architecture aarch64

# Connect to QEMU GDB server (default port 1234)
# Uncomment the next line if you want auto-connect:
target remote :1234

# Load the kernel binary with symbols
file target/aarch64-unknown-none/debug/rust-kernel

# Set up layout (options: src, asm, split, regs)
layout split
focus cmd

# Show disassembly with Intel-style syntax is not applicable, AArch64 style
#set disassembly-flavor default

# Enable pretty printing
set print pretty on
set print object on
set print static-members on
set print vtbl on
set print demangle on
set demangle-style gnu-v3

# Stop on panic
break rust_begin_unwind

# Optionally break at kernel entry
# break _start

# Disable confirmation prompts
set confirm off

# Show upcoming instructions
set disassemble-next-line on

# History settings
set history save on
set history filename ~/.gdb_history
set history size 10000

# Enable verbose errors
set verbose on

# Don't page output
set pagination off

# Print commands
echo .gdbinit loaded successfully!\n
echo Target: aarch64-unknown-none\n
echo Layout: split view\n
echo \n
echo Commands:\n
echo   target remote :1234  - Connect to QEMU\n
echo   c                     - Continue\n
echo   si                    - Step instruction\n
echo   info registers        - Show all registers\n
echo   layout asm            - Assembly view\n
echo   layout regs           - Assembly + registers view\n
echo \n
