%include 'in_out.asm'
section .data
  msgX db 'Введите x: ',0h
  msgA db 'Введите a: ',0h
  msgR db 'f(x) = ',0h
section .bss
  x resb 10
  a resb 10
  res resb 10
section .text
  global _start
_start:
  ; --- ввод x
  mov eax,msgX
  call sprint
  mov ecx,x
  mov edx,10
  call sread
  mov eax,x
  call atoi
  mov [x],eax
  ; --- ввод a
  mov eax,msgA
  call sprint
  mov ecx,a
  mov edx,10
  call sread
  mov eax,a
  call atoi
  mov [a],eax
  ; --- проверка условия: a < 3
  mov ecx,[a]
  cmp ecx, 3
  jl less_than_3    ; если a < 3, переход на метку
  ; ветка a >= 3: f(x) = x + 1
  mov eax,[x]
  add eax, 1
  jmp out
less_than_3:
  ; ветка a < 3: f(x) = 3a
  mov eax,[a]
  mov ebx, 3
  mul ebx           ; eax = a * 3
out:
  mov [res],eax
  mov eax,msgR
  call sprint
  mov eax,[res]
  call iprintLF
  call quit
