.global sum

.text
sum:
    movl    %edi, %eax          # first argument
    addl    %esi, %eax          # second argument
    ret
