.thumb
.cpu cortex-m4
.section .vectors

.word 0x20000000 + 196608
.word start + 1

.section .text

start: