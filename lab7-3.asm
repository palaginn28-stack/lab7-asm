%include 'in_out.asm'
section .data
  msg db 'Наименьшее число: ',0h
  a dd 52
  b dd 33
  c dd 40
section .bss
  min resb 10
section .text
  global _start
_start:
  mov ecx,[a]
  mov [min],ecx
  cmp ecx,[b]
  jl check_c
  mov ecx,[b]
  mov [min],ecx
check_c:
  mov ecx,[min]
  cmp ecx,[c]
  jl fin
  mov ecx,[c]
  mov [min],ecx
fin:
  mov eax,msg
  call sprint
  mov eax,[min]
  call iprintLF
  call quit
