bits 32
section .text
        align 4
        dd 0x1BADB002
        dd 0x03                  
        dd - (0x1BADB002 + 0x03) 

global start
extern k_main

start:
  cli
  mov esp, stack_space
  push ebx                
  call k_main
  hlt

section .bss
resb 8192
stack_space: