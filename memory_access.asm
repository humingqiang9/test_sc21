section .data
    ; Dados para armazenar na memória
    buffer db "Dados armazenados na memoria!", 0
    buffer_len equ $ - buffer - 1
    mode db "w", 0  ; modo de escrita do arquivo

section .bss
    ; Área de memória não inicializada
    temp_buffer resb 256
    filename resb 20

section .text
    global _start

_start:
    ; Gerar nome aleatório para o arquivo
    ; Usando o tempo do sistema como base para pseudo-aleatoriedade
    call generate_random_filename

    ; Abrir/criar arquivo com nome aleatório
    mov rax, 2          ; sys_open
    mov rdi, filename   ; nome do arquivo
    mov rsi, 0542o      ; flags: O_CREAT | O_WRONLY | O_TRUNC
    mov rdx, 0644o      ; permissões: rw-r--r--
    syscall

    ; Verificar erro na abertura do arquivo
    cmp rax, 0
    jl error_exit

    ; Salvar o descritor do arquivo em rbx
    mov rbx, rax

    ; Escrever dados do buffer no arquivo
    mov rax, 1          ; sys_write
    mov rdi, rbx        ; descritor do arquivo
    mov rsi, buffer     ; dados a serem escritos
    mov rdx, buffer_len ; tamanho dos dados
    syscall

    ; Fechar o arquivo
    mov rax, 3          ; sys_close
    mov rdi, rbx        ; descritor do arquivo
    syscall

    ; Sair do programa com sucesso
    mov rax, 60         ; sys_exit
    mov rdi, 0          ; código de saída
    syscall

error_exit:
    ; Sair com erro
    mov rax, 60         ; sys_exit
    mov rdi, 1          ; código de erro
    syscall

generate_random_filename:
    ; Gerar nome de arquivo aleatório usando informações do sistema
    ; Vamos usar a chamada getrandom para obter bytes aleatórios
    push rbx
    push rcx
    push rdx

    ; Criar buffer para armazenar bytes aleatórios
    ; Vamos usar a chamada getrandom para obter 8 bytes aleatórios
    mov rax, 318        ; sys_getrandom
    mov rdi, temp_buffer ; buffer para armazenar bytes aleatórios
    mov rsi, 8          ; número de bytes a obter
    mov rdx, 0          ; flags
    syscall

    ; Converter os bytes em caracteres alfanuméricos válidos para nomes de arquivos
    mov rsi, temp_buffer ; buffer com bytes aleatórios
    mov rdi, filename   ; buffer para nome do arquivo
    mov rcx, 8          ; número de bytes para processar
    xor rbx, rbx        ; índice para percorrer o buffer

convert_loop:
    mov al, [rsi + rbx] ; pegar byte
    movzx rax, al       ; extender para 64 bits mantendo valor zero
    
    ; Converter para caracteres alfanuméricos seguros para nomes de arquivos
    ; Usaremos módulo 36 para obter 0-35, depois converter para 0-9,A-Z
    mov rdx, 0
    mov r8, 36          ; 36 possíveis caracteres (0-9, A-Z)
    div r8              ; rax / 36, resto fica em rdx
    mov rax, rdx        ; usar o resto
    
    ; Converter para caractere
    cmp rax, 9
    jg letter_part_conv
    add rax, '0'        ; converter para caractere numérico
    jmp store_char_conv
    
letter_part_conv:
    sub rax, 10
    add rax, 'A'        ; converter para caractere alfabético (A-Z)
    
store_char_conv:
    mov [rdi], al       ; armazenar caractere
    inc rdi
    inc rbx             ; próximo byte
    dec rcx             ; decrementar contador
    jnz convert_loop

    ; Adicionar extensão .txt
    mov [rdi], byte '.'
    inc rdi
    mov [rdi], byte 't'
    inc rdi
    mov [rdi], byte 'x'
    inc rdi
    mov [rdi], byte 't'
    inc rdi
    mov [rdi], byte 0   ; terminador nulo

    pop rdx
    pop rcx
    pop rbx
    ret