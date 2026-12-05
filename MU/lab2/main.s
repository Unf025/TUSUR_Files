.thumb
.cpu cortex-m4
.section .vectors

.word 0x20000000 + 196608
.word start + 1

.section .text
.equ GPIO_LED, 0x40021800
.equ LED_RED, 14
.equ LED_GREEN, 13
.equ GPIO_LED_DIR, GPIO_LED
.equ GPIO_LED_OUT, GPIO_LED + 0x14
.equ RCC_LED, 0x40023800
.equ RCC_BUS_LED_EN, RCC_LED + 0x30
.equ RCC_LED_EN, 6


start:
LDR R0, =RCC_BUS_LED_EN
LDR R1, [R0]
LDR R2, =(1<<RCC_LED_EN)
ORR R1, R2
STR R1, [R0]

LDR R0, =GPIO_LED_DIR
LDR R1, [R0]
LDR R2, =(1<<(LED_GREEN*2))|(1<<(LED_RED*2))
ORR R1, R2
STR R1, [R0]

LDR R0, =GPIO_LED_OUT
LDR R1, [R0]
LDR R2, =(1<<LED_GREEN)|(1<<LED_RED)
ORR R1, R2
STR R1, [R0]
