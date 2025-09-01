section .data ; アセンブラへの明示: 以降がデータである
    nums db 60, 15, 50, 85, 62, 80, 67, 2, 52, 14
    len equ ($ - nums) ; numsの長さを計算する（現在アドレス - numsの開始アドレス = 間にあるバイト数）
    index dq 0

section .text ; アセンブラへの明示: 以降がコードである

global _start ; リンカが読めるように_startラベルをグローバル化

_start:
.sort_loop:
    mov rbx, [index]
    cmp rbx, len-1
    je .end

    add rbx, nums
    call sort
    cmp al, 0x01

    je .reset
        sub rbx, nums
        inc rbx
        jmp .continue
    
    .reset:
        xor rbx, rbx
        jmp .continue

    .continue:
        mov [index], rbx
        jmp .sort_loop
    
.end:
    ; sys_exit
    mov rax, 60
    mov rdi, 0
    syscall

sort:
    mov cl, [rbx]
    cmp cl, [rbx+1]
    jg .swap
        mov al, 0x00
        jmp .done
    .swap:
        mov dl, [rbx+1]
        mov [rbx], dl
        mov [rbx+1], cl
        mov al, 0x01
    .done:
        ret