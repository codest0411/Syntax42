ENTRY(_start)

MEMORY
{
  ROM (rx)  : ORIGIN = 0x08000000, LENGTH = 256K
  RAM (rwx) : ORIGIN = 0x20000000, LENGTH = 64K
}

_syntax42_answer = 6 * 7;
_syntax42_fact6  = 1 * 2 * 3 * 4 * 5 * 6;
_syntax42_fib6   = 8;
_syntax42_gcd    = 6;
_syntax42_bin42  = 0x2A;
_syntax42_is_even = ((_syntax42_answer % 2) == 0) ? 1 : 0;

ASSERT(_syntax42_answer == 42, "Answer must equal 42");
ASSERT(_syntax42_is_even == 1, "42 must be even");

SECTIONS
{
  .text :
  {
    KEEP(*(.isr_vector))
    *(.text*)
    . = ALIGN(4);
    PROVIDE(_etext = .);
  } > ROM

  .rodata :
  {
    *(.rodata*)
    . = ALIGN(4);
  } > ROM

  .data :
  {
    PROVIDE(_sdata = .);
    *(.data*)
    . = ALIGN(4);
    PROVIDE(_edata = .);
  } > RAM AT > ROM

  .bss (NOLOAD) :
  {
    PROVIDE(_sbss = .);
    *(.bss*)
    *(COMMON)
    . = ALIGN(8);
    PROVIDE(_ebss = .);
  } > RAM
}
