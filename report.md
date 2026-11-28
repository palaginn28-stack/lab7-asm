# Лабораторная работа №7
## Команды безусловного и условного переходов в Nasm. Программирование ветвлений.

Цель работы: Изучение команд условного и безусловного переходов. Приобретение навыков написания программ с использованием переходов. Знакомство с назначением и структурой файла листинга.

---

### 1. Реализация переходов в NASM (lab7-1.asm)
Задание: Изменить текст программы так, чтобы вывод был: Сообщение № 3, Сообщение № 2, Сообщение № 1.

Код программы:
```assembly
%include 'in_out.asm'
SECTION .data
  msg1: DB 'Сообщение № 1',0
  msg2: DB 'Сообщение № 2',0
  msg3: DB 'Сообщение № 3',0
SECTION .text
  GLOBAL _start
_start:
  jmp _label3
_label3:
  mov eax, msg3
  call sprintLF
  jmp _label2
_label2:
  mov eax, msg2
  call sprintLF
  jmp _label1
_label1:
  mov eax, msg1
  call sprintLF
_end:
  call quit
